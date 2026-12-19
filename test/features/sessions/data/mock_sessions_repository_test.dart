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
    test('seeds this week: 13 own sessions plus one substitution', () async {
      final sessions = await week();

      expect(sessions, hasLength(14));
      expect(sessions.every((s) => s.tutorId == MockDb.tutorId), isTrue);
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

    test('last and next week have 13 sessions each', () async {
      const week = Duration(days: 7);
      final last = ok(
        await repo.listSessions(
          from: weekFrom.subtract(week),
          to: weekFrom,
          limit: 50,
        ),
      ).items;
      final next = ok(
        await repo.listSessions(from: weekTo, to: weekTo.add(week), limit: 50),
      ).items;

      expect(last, hasLength(13));
      expect(last.every((s) => s.status == ClassStatus.done), isTrue);
      expect(next, hasLength(13));
      expect(next.every((s) => s.status == ClassStatus.scheduled), isTrue);
    });

    test("Ahmed covers Omar's Thursday class this week only", () async {
      final groupC = (await week())
          .where((s) => s.classGroupId == 'class_hifz_c')
          .toList();

      expect(groupC.map((s) => s.id), ['session_class_hifz_c_20261217']);
      // Omar still teaches Tuesday; it's in the data, not in Ahmed's list.
      expect(
        db.sessions['session_class_hifz_c_20261215']!.tutorId,
        MockDb.otherTutorId,
      );
      expect(db.classGroups['class_hifz_c']!.tutorId, MockDb.otherTutorId);
    });

    test("Friday's Tajweed is cancelled, with a reason", () async {
      final cancelled = (await week())
          .where((s) => s.status == ClassStatus.cancelled)
          .toList();

      expect(cancelled.map((s) => s.id), ['session_class_tajweed_a_20261218']);
      expect(cancelled.single.cancelReason, isNotNull);
      expect(cancelled.single.startedAt, isNull);
    });

    test('ended sessions are DONE, later ones SCHEDULED', () async {
      final sessions = (await week()).where(
        (s) => s.status != ClassStatus.cancelled,
      );
      for (final s in sessions) {
        expect(
          s.status,
          s.endsAt.isAfter(seedNow) ? ClassStatus.scheduled : ClassStatus.done,
          reason: s.id,
        );
      }
      expect(sessions.where((s) => s.status == ClassStatus.done), hasLength(5));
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

    test('the substitute can start and end', () async {
      const covered = 'session_class_hifz_c_20261217';
      expect(ok(await repo.startSession(covered)).status, ClassStatus.live);
      expect(ok(await repo.endSession(covered)).status, ClassStatus.done);
    });

    test("the class's tutor can't start a covered session: 403", () async {
      db.sessions[wednesdayTajweed] = db.sessions[wednesdayTajweed]!.copyWith(
        tutorId: MockDb.otherTutorId,
      );
      expect(
        err(await repo.startSession(wednesdayTajweed)),
        isA<ForbiddenFailure>(),
      );
    });

    test("another tutor's session is NotFound", () async {
      expect(
        err(await repo.startSession('session_class_hifz_c_20261215')),
        isA<NotFoundFailure>(),
      );
    });

    test('an owner can start any session', () async {
      db.membership = db.membership.copyWith(role: MemberRole.owner);
      const omars = 'session_class_hifz_c_20261222';
      expect(ok(await repo.startSession(omars)).status, ClassStatus.live);
    });
  });

  group('getSession', () {
    test('includes group, enrollments, tutor and lesson', () async {
      final d = ok(await repo.getSession('session_class_tajweed_a_20261214'));

      expect(d.classGroup.name, 'Group A');
      expect(d.classGroup.course.title, 'Tajweed Level 2');
      expect(d.classGroup.enrollments, hasLength(d.classGroup.studentCount));
      expect(d.tutor.id, MockDb.tutorId);
      expect(d.lesson?.title, isNotEmpty);
      expect(d.lesson?.libraryItem?.type, LibraryItemType.pdf);
      expect(d.canManage, isTrue);
    });

    test('a Hifz session has no lesson', () async {
      final d = ok(await repo.getSession('session_class_hifz_b_20261214'));
      expect(d.lesson, isNull);
    });

    test('the substitute sees the covered session and manages it', () async {
      final d = ok(await repo.getSession('session_class_hifz_c_20261217'));
      expect(d.tutorId, MockDb.tutorId);
      expect(d.classGroup.tutorId, MockDb.otherTutorId);
      expect(d.canManage, isTrue);
    });

    test("the class's tutor sees a covered session read-only", () async {
      const id = 'session_class_tajweed_a_20261216';
      db.sessions[id] = db.sessions[id]!.copyWith(tutorId: MockDb.otherTutorId);
      final d = ok(await repo.getSession(id));
      expect(d.tutor.id, MockDb.otherTutorId);
      expect(d.canManage, isFalse);
    });

    test("another tutor's session is NotFound, unless owner", () async {
      const omars = 'session_class_hifz_c_20261215';
      expect(err(await repo.getSession(omars)), isA<NotFoundFailure>());
      expect(err(await repo.getSession('nope')), isA<NotFoundFailure>());

      db.membership = db.membership.copyWith(role: MemberRole.owner);
      expect(ok(await repo.getSession(omars)).canManage, isTrue);
    });
  });
}
