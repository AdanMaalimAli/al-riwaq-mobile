import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/home/providers/home_notifier.dart';
import 'package:al_riwaq/features/schedule/providers/schedule_notifier.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/sessions/providers/session_detail_notifier.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';
import '../session_fakes.dart';

void main() {
  late MockDb db;
  late GatedSessions repo;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    repo = GatedSessions(db);
  });

  ProviderContainer containerAt(DateTime now) => ProviderContainer.test(
    overrides: mockOverrides(db, now: now, sessions: repo),
    retry: (_, _) => null,
  );

  /// Monday 16:20 Nairobi: Tajweed (16:30) can be started.
  final inWindow = DateTime.utc(2026, 12, 14, 13, 20);

  Future<SessionDetailState> load(ProviderContainer c, String id) {
    c.listen(sessionDetailProvider(id), (_, _) {});
    return c.read(sessionDetailProvider(id).future);
  }

  group('load', () {
    test('scheduled, before the start window', () async {
      final s = await load(containerAt(mondayNow), Sessions.mondayTajweed);

      expect(s.status, ClassStatus.scheduled);
      expect(s.canStart, isTrue);
      expect(s.canStartNow, isFalse);
      expect(s.startOpensAt, DateTime.utc(2026, 12, 14, 13, 15));
      expect(s.showTools, isTrue);
      expect(s.cover, isNull);
      expect(s.meetingUrl, isNull);
      expect(s.detail.lesson, isNotNull);
      expect(s.students, hasLength(6));
    });

    test('scheduled, in the start window', () async {
      final s = await load(containerAt(inWindow), Sessions.mondayTajweed);
      expect(s.canStartNow, isTrue);
    });

    test('done: attendance summary', () async {
      final s = await load(containerAt(mondayNow), Sessions.mondayHifzA);

      expect(s.status, ClassStatus.done);
      expect(s.canStart, isFalse);
      expect(s.attendance?.taken, isTrue);
      expect(s.attendance?.total, 4);
    });

    test('cancelled: no start, no tools', () async {
      final s = await load(containerAt(mondayNow), Sessions.fridayCancelled);

      expect(s.status, ClassStatus.cancelled);
      expect(s.canStart, isFalse);
      expect(s.showTools, isFalse);
    });

    test('the substitute covers for the class tutor', () async {
      final s = await load(containerAt(mondayNow), Sessions.thursdayCover);

      expect(s.cover?.viewer, CoverViewer.substitute);
      expect(s.cover?.classTutorName, 'Omar Farah');
      expect(s.readOnly, isFalse);
      expect(s.canStart, isTrue);
    });

    test('covered by someone else: read-only for the class tutor', () async {
      coverBy(db, Sessions.mondayTajweed);
      final s = await load(containerAt(inWindow), Sessions.mondayTajweed);

      expect(s.cover?.viewer, CoverViewer.classTutor);
      expect(s.cover?.substituteName, 'Omar Farah');
      expect(s.readOnly, isTrue);
      expect(s.canStart, isFalse);
      expect(s.canStartNow, isFalse);
      expect(s.showTools, isFalse);
    });

    test('an unknown session is an error', () async {
      final c = containerAt(mondayNow);
      await expectLater(load(c, 'nope'), throwsA(isA<NotFoundFailure>()));
    });
  });

  group('start and end', () {
    test('start shows LIVE at once, then keeps the server copy', () async {
      final c = containerAt(inWindow);
      await load(c, Sessions.mondayTajweed);
      final notifier = c.read(
        sessionDetailProvider(Sessions.mondayTajweed).notifier,
      );

      repo.hold();
      final call = notifier.start();
      final optimistic = c
          .read(sessionDetailProvider(Sessions.mondayTajweed))
          .requireValue;
      expect(optimistic.status, ClassStatus.live);
      expect(optimistic.pending, isTrue);
      expect(optimistic.canEnd, isFalse);
      expect(optimistic.meetingUrl, isNotNull);

      repo.release();
      expect(await call, isNull);
      final s = c
          .read(sessionDetailProvider(Sessions.mondayTajweed))
          .requireValue;
      expect(s.status, ClassStatus.live);
      expect(s.pending, isFalse);
      expect(s.canEnd, isTrue);
      expect(db.sessions[Sessions.mondayTajweed]!.status, ClassStatus.live);
      expect(
        c.read(sessionUpdatesProvider)[Sessions.mondayTajweed]?.status,
        ClassStatus.live,
      );
    });

    test('a refused start rolls back and returns the failure', () async {
      final c = containerAt(inWindow);
      await load(c, Sessions.mondayTajweed);
      repo.failure = const NetworkFailure();

      final failure = await c
          .read(sessionDetailProvider(Sessions.mondayTajweed).notifier)
          .start();

      expect(failure, isA<NetworkFailure>());
      final s = c
          .read(sessionDetailProvider(Sessions.mondayTajweed))
          .requireValue;
      expect(s.status, ClassStatus.scheduled);
      expect(s.pending, isFalse);
      expect(s.canStartNow, isTrue);
      expect(c.read(sessionUpdatesProvider), isEmpty);
    });

    test('start before the window does nothing', () async {
      final c = containerAt(mondayNow);
      await load(c, Sessions.mondayTajweed);
      await c
          .read(sessionDetailProvider(Sessions.mondayTajweed).notifier)
          .start();
      expect(
        db.sessions[Sessions.mondayTajweed]!.status,
        ClassStatus.scheduled,
      );
    });

    test('read-only: start does nothing', () async {
      coverBy(db, Sessions.mondayTajweed);
      final c = containerAt(inWindow);
      await load(c, Sessions.mondayTajweed);
      await c
          .read(sessionDetailProvider(Sessions.mondayTajweed).notifier)
          .start();
      expect(
        db.sessions[Sessions.mondayTajweed]!.status,
        ClassStatus.scheduled,
      );
    });

    test('end: DONE with the attendance summary', () async {
      final c = containerAt(inWindow);
      await load(c, Sessions.mondayTajweed);
      final notifier = c.read(
        sessionDetailProvider(Sessions.mondayTajweed).notifier,
      );
      await notifier.start();
      expect(await notifier.end(), isNull);

      final s = c
          .read(sessionDetailProvider(Sessions.mondayTajweed))
          .requireValue;
      expect(s.status, ClassStatus.done);
      expect(s.detail.endedAt, db.sessions[Sessions.mondayTajweed]!.endedAt);
      expect(s.attendance?.taken, isFalse);
      expect(s.attendance?.total, 6);
    });

    test('a refused end stays LIVE', () async {
      final c = containerAt(inWindow);
      await load(c, Sessions.mondayTajweed);
      final notifier = c.read(
        sessionDetailProvider(Sessions.mondayTajweed).notifier,
      );
      await notifier.start();
      repo.failure = const ServerFailure(code: 'INTERNAL', statusCode: 500);

      expect(await notifier.end(), isA<ServerFailure>());
      final s = c
          .read(sessionDetailProvider(Sessions.mondayTajweed))
          .requireValue;
      expect(s.status, ClassStatus.live);
      expect(s.canEnd, isTrue);
      expect(
        c.read(sessionUpdatesProvider)[Sessions.mondayTajweed]?.status,
        ClassStatus.live,
      );
    });
  });

  group('Home and Schedule', () {
    SessionTimeStatus? homeStatus(ProviderContainer c) => c
        .read(homeProvider)
        .requireValue
        .today
        .firstWhere((t) => t.session.id == Sessions.mondayTajweed)
        .status;

    SessionTimeStatus? scheduleStatus(ProviderContainer c) => c
        .read(scheduleProvider)
        .requireValue
        .selected
        .sessions
        .firstWhere((t) => t.session.id == Sessions.mondayTajweed)
        .status;

    test('show a start at once, and its rollback', () async {
      final c = containerAt(inWindow)
        ..listen(homeProvider, (_, _) {})
        ..listen(scheduleProvider, (_, _) {});
      await c.read(homeProvider.future);
      await c.read(scheduleProvider.future);
      await load(c, Sessions.mondayTajweed);
      expect(homeStatus(c), SessionTimeStatus.next);
      expect(scheduleStatus(c), SessionTimeStatus.next);

      repo
        ..hold()
        ..failure = const NetworkFailure();
      final call = c
          .read(sessionDetailProvider(Sessions.mondayTajweed).notifier)
          .start();
      expect(homeStatus(c), SessionTimeStatus.live);
      expect(scheduleStatus(c), SessionTimeStatus.live);
      expect(
        c.read(homeProvider).requireValue.next?.session.id,
        Sessions.mondayTajweed,
      );

      repo.release();
      await call;
      expect(homeStatus(c), SessionTimeStatus.next);
      expect(scheduleStatus(c), SessionTimeStatus.next);
    });

    test('keep the change after a refetch', () async {
      final c = containerAt(inWindow)..listen(homeProvider, (_, _) {});
      await load(c, Sessions.mondayTajweed);
      await c
          .read(sessionDetailProvider(Sessions.mondayTajweed).notifier)
          .start();

      await c.read(homeProvider.future);
      expect(homeStatus(c), SessionTimeStatus.live);
      c.invalidate(homeProvider);
      await c.read(homeProvider.future);
      expect(homeStatus(c), SessionTimeStatus.live);
    });
  });
}
