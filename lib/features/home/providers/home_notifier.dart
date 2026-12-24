import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_updates.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everything the Home screen shows, already computed.
class HomeState {
  const new({
    required this.tutorFirstName,
    required this.tutorLastName,
    required this.tutorTitle,
    required this.timezone,
    required this.today,
    required this.next,
    required this.minutesUntilNext,
    required this.classesToday,
    required this.studentCount,
    required this.toAssessCount,
    required this.attendance,
  });

  final String? tutorFirstName;
  final String? tutorLastName;

  /// Shown before the first name; null shows the name alone.
  final UserTitle? tutorTitle;

  /// Markaz timezone; every time on Home is shown in it.
  final String timezone;

  /// Today's sessions (Markaz day), by start time.
  final List<TimedSession> today;

  /// The live session, else the next one still to start today.
  final TimedSession? next;

  /// Minutes until [next] starts; 0 if it should already have started;
  /// null if it is live or there is none.
  final int? minutesUntilNext;

  /// Today's sessions that are not cancelled.
  final int classesToday;

  /// Students in the tutor's classes.
  final int studentCount;

  /// Students in today's classes with no assessment in the last 7 days.
  final int toAssessCount;

  /// Attendance counts by session id, for today's classes that have started
  /// or were marked in this run.
  final Map<String, AttendanceSummary> attendance;

  bool get isEmpty => today.isEmpty;
}

/// Loads Home: the tutor, today's sessions in the Markaz timezone, the next
/// session and the stats.
class HomeNotifier extends AsyncNotifier<HomeState> {
  static const _defaultTimezone = 'Africa/Nairobi';
  static const _assessWindow = Duration(days: 7);

  /// Rebuilds the state from the fetched data and the current session
  /// updates; set once data is in.
  HomeState Function()? _compose;

  @override
  Future<HomeState> build() async {
    initTimeZones();
    // Watch every dependency before the first await, so swapping a
    // repository (mock → API) rebuilds Home.
    final now = ref.watch(clockProvider)().toUtc();
    final meRepo = ref.watch(meRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final studentsRepo = ref.watch(studentsRepositoryProvider);
    final assessmentsRepo = ref.watch(assessmentsRepositoryProvider);
    final attendanceRepo = ref.watch(attendanceRepositoryProvider);
    // A class started or ended, or attendance or an assessment saved,
    // elsewhere: recompute, no refetch.
    _compose = null;
    void recompose() {
      final compose = _compose;
      if (compose != null && state.hasValue) state = AsyncData(compose());
    }

    ref
      ..listen(sessionUpdatesProvider, (_, _) => recompose())
      ..listen(attendanceUpdatesProvider, (_, _) => recompose())
      ..listen(assessmentUpdatesProvider, (_, _) => recompose());

    final me = (await meRepo.getMe()).getOrThrow();
    final timezone = me.activeMarkaz?.timezone ?? _defaultTimezone;
    final local = markazTime(now, timezone);
    final dayStart = markazToUtc(timezone, local.year, local.month, local.day);
    final dayEnd = markazToUtc(
      timezone,
      local.year,
      local.month,
      local.day + 1,
    );

    // Start all three requests before awaiting any. Results never throw, so
    // there are no unawaited errors; getOrThrow() turns a failure into the
    // provider's AsyncError.
    final sessionsF = fetchAllSessions(
      sessionsRepo,
      from: dayStart,
      to: dayEnd,
    );
    final studentsF = _allStudents(studentsRepo);
    final assessedF = _recentlyAssessedStudentIds(assessmentsRepo, now);

    final fetched = (await sessionsF).getOrThrow();
    // Rosters need the sessions; they load while students and assessments
    // finish.
    final attendanceF = _startedAttendance(
      attendanceRepo,
      applySessionUpdates(fetched, ref.read(sessionUpdatesProvider)),
    );
    final students = (await studentsF).getOrThrow();
    final assessed = (await assessedF).getOrThrow();
    final attendance = await attendanceF;

    HomeState compose() => _state(
      me: me,
      timezone: timezone,
      now: now,
      sessions: applySessionUpdates(fetched, ref.read(sessionUpdatesProvider)),
      students: students,
      assessed: {
        ...assessed,
        for (final a in ref.read(assessmentUpdatesProvider).values)
          if (!a.createdAt.isBefore(now.subtract(_assessWindow))) a.studentId,
      },
      attendance: {...attendance, ...ref.read(attendanceUpdatesProvider)},
    );
    _compose = compose;
    return compose();
  }

  HomeState _state({
    required MeResponse me,
    required String timezone,
    required DateTime now,
    required List<ClassSession> sessions,
    required List<Student> students,
    required Set<String> assessed,
    required Map<String, AttendanceSummary> attendance,
  }) {
    final today = classifySessions(sessions, now);
    final next = today
        .where(
          (s) =>
              s.status == SessionTimeStatus.live ||
              s.status == SessionTimeStatus.next,
        )
        .firstOrNull;

    final todayGroups = {
      for (final s in sessions)
        if (s.status != ClassStatus.cancelled) s.classGroupId,
    };
    final toAssess = students
        .where(
          (st) =>
              st.enrollments.any((e) => todayGroups.contains(e.classGroupId)) &&
              !assessed.contains(st.id),
        )
        .length;

    return HomeState(
      tutorFirstName: me.user.firstName,
      tutorLastName: me.user.lastName,
      tutorTitle: me.user.title,
      timezone: timezone,
      today: today,
      next: next,
      minutesUntilNext: next?.status == SessionTimeStatus.next
          ? minutesUntil(next!.session.startsAt, now)
          : null,
      classesToday: sessions
          .where((s) => s.status != ClassStatus.cancelled)
          .length,
      studentCount: students.length,
      toAssessCount: toAssess,
      attendance: {for (final s in sessions) s.id: ?attendance[s.id]},
    );
  }

  /// Counts for today's classes that are live or done. Extra: a roster that
  /// fails to load leaves that row without counts.
  static Future<Map<String, AttendanceSummary>> _startedAttendance(
    AttendanceRepository repo,
    List<ClassSession> sessions,
  ) async {
    final started = [
      for (final s in sessions)
        if (s.status == ClassStatus.live || s.status == ClassStatus.done) s.id,
    ];
    final results = await [for (final id in started) repo.getAttendance(id)]
        .wait;
    return {
      for (final (i, r) in results.indexed)
        if (r case Ok(:final value))
          started[i]: AttendanceSummary.fromRoster(value.items),
    };
  }

  /// Pull-to-refresh: reloads and completes when done. A failure lands in
  /// the state (error view), so it is not rethrown here.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }

  static Future<Result<List<Student>>> _allStudents(StudentsRepository repo) =>
      collectPages(
        (cursor) async =>
            switch (await repo.listStudents(cursor: cursor, limit: 100)) {
              Ok(:final value) => Ok((value.items, value.nextCursor)),
              Err(:final failure) => Err(failure),
            },
      );

  /// Student ids with an assessment in the last 7 days. The list is newest
  /// first, so stop paging once a page reaches older assessments.
  static Future<Result<Set<String>>> _recentlyAssessedStudentIds(
    AssessmentsRepository repo,
    DateTime now,
  ) async {
    final cutoff = now.subtract(_assessWindow);
    final ids = <String>{};
    String? cursor;
    do {
      final result = await repo.listAssessments(cursor: cursor, limit: 100);
      switch (result) {
        case Err(:final failure):
          return Err(failure);
        case Ok(:final value):
          for (final a in value.items) {
            if (a.createdAt.isBefore(cutoff)) return Ok(ids);
            ids.add(a.studentId);
          }
          cursor = value.nextCursor;
      }
    } while (cursor != null);
    return Ok(ids);
  }

  /// Follows `nextCursor` until the last page.
}

final homeProvider = AsyncNotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
