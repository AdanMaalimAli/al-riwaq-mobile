import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// How a session shows on Home today.
enum HomeSessionStatus {
  /// Ended (DONE).
  done,

  /// In progress (LIVE). Also the next-class card.
  live,

  /// The next session to teach. Also the next-class card.
  next,

  /// Scheduled later today.
  later,

  /// Its time has passed but it was never started.
  notStarted,

  /// CANCELLED.
  cancelled,
}

class HomeSession {
  const new({required this.session, required this.status});

  final ClassSession session;
  final HomeSessionStatus status;
}

/// Everything the Home screen shows, already computed.
class HomeState {
  const new({
    required this.tutorFirstName,
    required this.tutorLastName,
    required this.timezone,
    required this.today,
    required this.next,
    required this.minutesUntilNext,
    required this.classesToday,
    required this.studentCount,
    required this.toAssessCount,
    required this.unreadNotifications,
  });

  final String? tutorFirstName;
  final String? tutorLastName;

  /// Markaz timezone; every time on Home is shown in it.
  final String timezone;

  /// Today's sessions (Markaz day), by start time.
  final List<HomeSession> today;

  /// The live session, else the next one still to start today.
  final HomeSession? next;

  /// Minutes until [next] starts; 0 if it should already have started;
  /// null if it is live or there is none.
  final int? minutesUntilNext;

  /// Today's sessions that are not cancelled.
  final int classesToday;

  /// Students in the tutor's classes.
  final int studentCount;

  /// Students in today's classes with no assessment in the last 7 days.
  final int toAssessCount;

  final int unreadNotifications;

  bool get isEmpty => today.isEmpty;
}

/// Loads Home: the tutor, today's sessions in the Markaz timezone, the next
/// session and the stats.
class HomeNotifier extends AsyncNotifier<HomeState> {
  static const _defaultTimezone = 'Africa/Nairobi';
  static const _assessWindow = Duration(days: 7);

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
    final notificationsRepo = ref.watch(notificationsRepositoryProvider);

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

    // Start all four requests before awaiting any. Results never throw, so
    // there are no unawaited errors; getOrThrow() turns a failure into the
    // provider's AsyncError.
    final sessionsF = _todaySessions(sessionsRepo, dayStart, dayEnd);
    final studentsF = _allStudents(studentsRepo);
    final assessedF = _recentlyAssessedStudentIds(assessmentsRepo, now);
    final unreadF = notificationsRepo.getUnreadCount();

    final sessions = (await sessionsF).getOrThrow();
    final students = (await studentsF).getOrThrow();
    final assessed = (await assessedF).getOrThrow();
    final unread = (await unreadF).getOrThrow();

    final today = _classify(sessions, now);
    final next = today
        .where(
          (s) =>
              s.status == HomeSessionStatus.live ||
              s.status == HomeSessionStatus.next,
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
      timezone: timezone,
      today: today,
      next: next,
      minutesUntilNext: next?.status == HomeSessionStatus.next
          ? _minutesUntil(next!.session.startsAt, now)
          : null,
      classesToday: sessions
          .where((s) => s.status != ClassStatus.cancelled)
          .length,
      studentCount: students.length,
      toAssessCount: toAssess,
      unreadNotifications: unread,
    );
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

  static List<HomeSession> _classify(
    List<ClassSession> sessions,
    DateTime now,
  ) {
    final sorted = [...sessions]
      ..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    final live = sorted.where((s) => s.status == ClassStatus.live).firstOrNull;
    final nextScheduled = live != null
        ? null
        : sorted
              .where(
                (s) =>
                    s.status == ClassStatus.scheduled && s.endsAt.isAfter(now),
              )
              .firstOrNull;
    return [
      for (final s in sorted)
        HomeSession(
          session: s,
          status: switch (s.status) {
            ClassStatus.done => HomeSessionStatus.done,
            ClassStatus.cancelled => HomeSessionStatus.cancelled,
            ClassStatus.live => HomeSessionStatus.live,
            ClassStatus.scheduled when s.id == nextScheduled?.id =>
              HomeSessionStatus.next,
            ClassStatus.scheduled when !s.endsAt.isAfter(now) =>
              HomeSessionStatus.notStarted,
            ClassStatus.scheduled => HomeSessionStatus.later,
          },
        ),
    ];
  }

  static int _minutesUntil(DateTime start, DateTime now) {
    final seconds = start.difference(now).inSeconds;
    return seconds <= 0 ? 0 : (seconds / 60).ceil();
  }

  static Future<Result<List<ClassSession>>> _todaySessions(
    SessionsRepository repo,
    DateTime from,
    DateTime to,
  ) => _collect(
    (cursor) async => switch (await repo.listSessions(
      from: from,
      to: to,
      cursor: cursor,
      limit: 100,
    )) {
      Ok(:final value) => Ok((value.items, value.nextCursor)),
      Err(:final failure) => Err(failure),
    },
  );

  static Future<Result<List<Student>>> _allStudents(StudentsRepository repo) =>
      _collect(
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
  static Future<Result<List<T>>> _collect<T>(
    Future<Result<(List<T>, String?)>> Function(String? cursor) fetchPage,
  ) async {
    final all = <T>[];
    String? cursor;
    do {
      switch (await fetchPage(cursor)) {
        case Err(:final failure):
          return Err(failure);
        case Ok(value: (final items, final next)):
          all.addAll(items);
          cursor = next;
      }
    } while (cursor != null);
    return Ok(all);
  }
}

final homeProvider = AsyncNotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
