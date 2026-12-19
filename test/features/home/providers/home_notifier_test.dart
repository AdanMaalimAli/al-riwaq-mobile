import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/home/providers/home_notifier.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/students/data/mock_students_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/app_overrides.dart';

void main() {
  Future<HomeState> load(
    MockDb db, {
    DateTime? now,
    StudentsRepository? students,
  }) {
    final container = ProviderContainer.test(
      overrides: mockOverrides(db, now: now, students: students),
      retry: (_, _) => null,
    );
    return container.read(homeProvider.future);
  }

  String idOf(TimedSession s) => s.session.id;

  test(
    'Monday 16:05: Hifz A done, Tajweed next in 25 min, Hifz B later',
    () async {
      final state = await load(MockDb.seed(now: mondayNow));

      expect(state.today.map(idOf), [
        'session_class_hifz_a_20261214',
        'session_class_tajweed_a_20261214',
        'session_class_hifz_b_20261214',
      ]);
      expect(state.today.map((s) => s.status), [
        SessionTimeStatus.done,
        SessionTimeStatus.next,
        SessionTimeStatus.later,
      ]);
      expect(state.next?.session.id, 'session_class_tajweed_a_20261214');
      expect(state.minutesUntilNext, 25);
      expect(state.tutorFirstName, 'Ahmed');
      expect(state.tutorTitle, UserTitle.ustadh);
      expect(state.timezone, 'Africa/Nairobi');
    },
  );

  test('stats: classes today, students, to assess', () async {
    final state = await load(MockDb.seed(now: mondayNow));

    expect(state.classesToday, 3);
    expect(state.studentCount, 10);
    // All 10 students have a class on Monday; Yusuf, Maryam, Bilal,
    // Khadija and Hafsa were assessed in the last 7 days.
    expect(state.toAssessCount, 5);
  });

  test('a live class becomes the card, with no countdown', () async {
    final db = MockDb.seed(now: mondayNow);
    const id = 'session_class_tajweed_a_20261214';
    db.sessions[id] = db.sessions[id]!.copyWith(status: ClassStatus.live);

    final state = await load(db);

    expect(state.next?.session.id, id);
    expect(state.next?.status, SessionTimeStatus.live);
    expect(state.minutesUntilNext, isNull);
    expect(state.today.map((s) => s.status), [
      SessionTimeStatus.done,
      SessionTimeStatus.live,
      SessionTimeStatus.later,
    ]);
  });

  test(
    'classes whose time passed without starting are "not started"',
    () async {
      // Data as of 16:05, but it is now 19:00 and nothing was started.
      final state = await load(
        MockDb.seed(now: mondayNow),
        now: DateTime.utc(2026, 12, 14, 16),
      );

      expect(state.today.map((s) => s.status), [
        SessionTimeStatus.done,
        SessionTimeStatus.notStarted,
        SessionTimeStatus.notStarted,
      ]);
      expect(state.next, isNull);
    },
  );

  test('"today" is the Markaz day, not the UTC day', () async {
    // 23:59 Monday in Nairobi = 20:59 UTC: still Monday.
    final lateMonday = await load(
      MockDb.seed(now: mondayNow),
      now: DateTime.utc(2026, 12, 14, 20, 59),
    );
    expect(lateMonday.today.map(idOf), everyElement(endsWith('_20261214')));

    // 00:30 Tuesday in Nairobi = 21:30 UTC Monday: already Tuesday.
    final earlyTuesday = await load(
      MockDb.seed(now: mondayNow),
      now: DateTime.utc(2026, 12, 14, 21, 30),
    );
    expect(earlyTuesday.today.map(idOf), [
      'session_class_hifz_a_20261215',
      'session_class_hifz_b_20261215',
    ]);
  });

  test('a day without sessions is empty', () async {
    final state = await load(
      MockDb.seed(now: mondayNow),
      // Two weeks on: only last, this and next week are seeded.
      now: DateTime.utc(2026, 12, 28, 13),
    );

    expect(state.isEmpty, isTrue);
    expect(state.next, isNull);
    expect(state.classesToday, 0);
    expect(state.toAssessCount, 0);
  });

  test('a repository failure becomes the error state', () async {
    final db = MockDb.seed(now: mondayNow);
    final container = ProviderContainer.test(
      overrides: mockOverrides(db, sessions: _FailingSessions(db)),
      retry: (_, _) => null,
    );

    await expectLater(
      container.read(homeProvider.future),
      throwsA(isA<ServerFailure>()),
    );
    expect(container.read(homeProvider).error, isA<ServerFailure>());
  });

  test('follows nextCursor across pages', () async {
    final db = MockDb.seed(now: mondayNow);
    final state = await load(db, students: _TinyPages(db));

    expect(state.studentCount, 10);
  });
}

/// Every call fails with a 500.
class _FailingSessions extends MockSessionsRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  }) async => const Err(ServerFailure(code: 'INTERNAL', statusCode: 500));
}

/// Pages of 3 whatever limit is asked for.
class _TinyPages extends MockStudentsRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<StudentPage>> listStudents({
    String? q,
    String? courseId,
    String? classGroupId,
    String? cursor,
    int limit = 20,
  }) => super.listStudents(cursor: cursor, limit: 3);
}
