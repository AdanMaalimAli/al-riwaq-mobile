import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockDb db;
  late MockSessionsRepository repo;

  // Mon 14 Dec 00:00 – Mon 21 Dec 00:00, Nairobi (UTC+3).
  final weekFrom = DateTime.utc(2026, 12, 13, 21);
  final weekTo = DateTime.utc(2026, 12, 20, 21);

  setUp(() {
    db = seededDb();
    repo = MockSessionsRepository(db, latency: Duration.zero);
  });

  Future<List<ClassSession>> week() async =>
      ok(await repo.listSessions(from: weekFrom, to: weekTo, limit: 50)).items;

  group('listSessions', () {
    test('seeds a week of 12 sessions, every day has a class', () async {
      final sessions = await week();

      expect(sessions, hasLength(12));
      final days = sessions
          .map((s) => markazTime(s.startsAt, MockDb.timezone).weekday)
          .toSet();
      expect(days, hasLength(7));
    });

    test('is ordered by start and in Markaz wall-clock times', () async {
      final sessions = await week();
      final starts = sessions.map((s) => s.startsAt).toList();
      expect(starts, [...starts]..sort());

      final mondayTajweed = sessions.firstWhere(
        (s) => s.id == 'session_class_tajweed_a_20261214',
      );
      final local = markazTime(mondayTajweed.startsAt, MockDb.timezone);
      expect((local.hour, local.minute), (16, 30));
      expect(mondayTajweed.startsAt, DateTime.utc(2026, 12, 14, 13, 30));
      expect(mondayTajweed.lesson?.title, isNotNull);
    });

    test('ended sessions are DONE, later ones SCHEDULED', () async {
      final sessions = await week();
      for (final s in sessions) {
        expect(
          s.status,
          s.endsAt.isAfter(seedNow) ? ClassStatus.scheduled : ClassStatus.done,
          reason: s.id,
        );
      }
      expect(sessions.where((s) => s.status == ClassStatus.done), hasLength(4));
    });

    test('filters by class group and status', () async {
      final tajweed = ok(
        await repo.listSessions(
          from: weekFrom,
          to: weekTo,
          classGroupId: 'class_tajweed_a',
        ),
      ).items;
      expect(tajweed, hasLength(3));

      final done = ok(
        await repo.listSessions(
          from: weekFrom,
          to: weekTo,
          status: [ClassStatus.done],
        ),
      ).items;
      expect(done.every((s) => s.status == ClassStatus.done), isTrue);
    });

    test('rejects an empty or too-long range', () async {
      expect(
        err(await repo.listSessions(from: weekTo, to: weekFrom)),
        isServerFailure('VALIDATION_FAILED'),
      );
      expect(
        err(
          await repo.listSessions(
            from: weekFrom,
            to: weekFrom.add(const Duration(days: 32)),
          ),
        ),
        isServerFailure('VALIDATION_FAILED'),
      );
    });
  });

  group('start and end', () {
    const wednesdayTajweed = 'session_class_tajweed_a_20261216';
    const mondayTajweed = 'session_class_tajweed_a_20261214';

    test('start: SCHEDULED → LIVE, stamps startedAt', () async {
      final s = ok(await repo.startSession(wednesdayTajweed));

      expect(s.status, ClassStatus.live);
      expect(s.startedAt, seedNow);
      final listed = (await week()).firstWhere((x) => x.id == s.id);
      expect(listed.status, ClassStatus.live);
    });

    test('start is idempotent', () async {
      final first = ok(await repo.startSession(wednesdayTajweed));
      final again = ok(await repo.startSession(wednesdayTajweed));
      expect(again, first);
    });

    test('end: LIVE → DONE, and is idempotent', () async {
      await repo.startSession(wednesdayTajweed);
      final ended = ok(await repo.endSession(wednesdayTajweed));
      expect(ended.status, ClassStatus.done);
      expect(ended.endedAt, seedNow);
      expect(ok(await repo.endSession(wednesdayTajweed)), ended);
    });

    test('invalid transitions are CONFLICT', () async {
      expect(
        err(await repo.endSession(wednesdayTajweed)),
        isServerFailure('CONFLICT'),
      );
      expect(
        err(await repo.startSession(mondayTajweed)),
        isServerFailure('CONFLICT'),
      );
    });

    test('unknown session is NotFound', () async {
      expect(err(await repo.startSession('nope')), isA<NotFoundFailure>());
      expect(err(await repo.endSession('nope')), isA<NotFoundFailure>());
    });
  });
}
