import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One day of the week strip, with its sessions.
class ScheduleDay {
  const new({required this.date, required this.sessions});

  /// Markaz calendar date (date-only UTC, see `markazDate`).
  final DateTime date;

  /// Sorted by start, cancelled ones included.
  final List<TimedSession> sessions;

  List<TimedSession> get _held =>
      sessions.where((s) => s.status != SessionTimeStatus.cancelled).toList();

  /// Classes that take place (cancelled ones don't count).
  int get classCount => _held.length;

  /// Teaching time in minutes, cancelled classes excluded.
  int get totalMinutes => _held.fold(0, (sum, s) => sum + s.minutes);

  /// Drives the dot under the day.
  bool get hasClasses => classCount > 0;
}

/// Everything the Schedule screen shows for one week, already computed.
class ScheduleState {
  const new({
    required this.timezone,
    required this.today,
    required this.days,
    required this.selectedDay,
    required this.minutesUntilNext,
    required this.canAddSession,
  });

  /// Markaz timezone; every time on Schedule is shown in it.
  final String timezone;

  /// Today's Markaz date.
  final DateTime today;

  /// The 7 days of the week, first day first.
  final List<ScheduleDay> days;

  /// The day whose sessions are listed; one of [days].
  final DateTime selectedDay;

  /// Countdown for the session with status `next`, if this week has one.
  final int? minutesUntilNext;

  /// Only owners create sessions; tutors never see the + button.
  final bool canAddSession;

  ScheduleDay get selected => days.firstWhere((d) => d.date == selectedDay);

  bool get isTodaySelected => selectedDay == today;

  ScheduleState withSelectedDay(DateTime day) => ScheduleState(
    timezone: timezone,
    today: today,
    days: days,
    selectedDay: day,
    minutesUntilNext: minutesUntilNext,
    canAddSession: canAddSession,
  );
}

/// Loads the tutor's sessions for the week of the selected day. Selecting a
/// day in the loaded week is instant; another week loads that week.
class ScheduleNotifier extends AsyncNotifier<ScheduleState> {
  /// Weeks start on Monday. Later this comes from the Markaz settings.
  static const int firstWeekday = DateTime.monday;
  static const _defaultTimezone = 'Africa/Nairobi';

  /// Survives rebuilds (refresh, retry): Riverpod keeps the notifier.
  DateTime? _selectedDay;

  /// Rebuilds the state from the fetched week and the current session
  /// updates; set once data is in.
  ScheduleState Function()? _compose;

  @override
  Future<ScheduleState> build() async {
    initTimeZones();
    // Watch every dependency before the first await.
    final now = ref.watch(clockProvider)().toUtc();
    final meRepo = ref.watch(meRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    // A class started or ended elsewhere: recompute, no refetch.
    _compose = null;
    ref.listen(sessionUpdatesProvider, (_, _) {
      final compose = _compose;
      if (compose != null && state.hasValue) state = AsyncData(compose());
    });

    final me = (await meRepo.getMe()).getOrThrow();
    final timezone = me.activeMarkaz?.timezone ?? _defaultTimezone;
    final today = markazDate(now, timezone);
    final selected = _selectedDay ??= today;
    final weekStart = startOfWeek(selected, firstWeekday);
    final from = markazDayStart(timezone, weekStart);
    final to = markazDayStart(timezone, addDays(weekStart, 7));

    final sessions = (await fetchAllSessions(
      sessionsRepo,
      from: from,
      to: to,
    )).getOrThrow();
    // The API already scopes a tutor to their own sessions; an owner gets
    // the whole Markaz, but this screen is their teaching schedule too.
    final mine = sessions.where((s) => s.tutorId == me.user.id).toList();

    // Only the current week can hold the real next session: in a future
    // week an earlier session (this week) comes first.
    final isCurrentWeek = !now.isBefore(from) && now.isBefore(to);

    ScheduleState compose() => _state(
      sessions: applySessionUpdates(mine, ref.read(sessionUpdatesProvider)),
      now: now,
      timezone: timezone,
      today: today,
      weekStart: weekStart,
      // The day picked since loading, if any.
      selected: _selectedDay ?? selected,
      isCurrentWeek: isCurrentWeek,
      canAddSession: me.role == MemberRole.owner,
    );
    _compose = compose;
    return compose();
  }

  ScheduleState _state({
    required List<ClassSession> sessions,
    required DateTime now,
    required String timezone,
    required DateTime today,
    required DateTime weekStart,
    required DateTime selected,
    required bool isCurrentWeek,
    required bool canAddSession,
  }) {
    final timed = classifySessions(sessions, now, allowNext: isCurrentWeek);
    final next = timed
        .where((s) => s.status == SessionTimeStatus.next)
        .firstOrNull;

    return ScheduleState(
      timezone: timezone,
      today: today,
      days: [
        for (var i = 0; i < 7; i++)
          ScheduleDay(
            date: addDays(weekStart, i),
            sessions: timed
                .where(
                  (s) =>
                      markazDate(s.session.startsAt, timezone) ==
                      addDays(weekStart, i),
                )
                .toList(),
          ),
      ],
      selectedDay: selected,
      minutesUntilNext: next == null
          ? null
          : minutesUntil(next.session.startsAt, now),
      canAddSession: canAddSession,
    );
  }

  /// Shows [day]. A day in another week loads that week.
  void selectDay(DateTime day) {
    _selectedDay = day;
    final current = state.value;
    if (!state.isLoading &&
        current != null &&
        current.days.any((d) => d.date == day)) {
      state = AsyncData(current.withSelectedDay(day));
      return;
    }
    // Skeleton, not the old week, while the new one loads.
    state = const AsyncLoading();
    ref.invalidateSelf();
  }

  void previousWeek() => _moveWeeks(-1);

  void nextWeek() => _moveWeeks(1);

  /// Back to today's date, in its week.
  void goToToday() {
    final today = state.value?.today;
    if (today != null) {
      selectDay(today);
    } else {
      _selectedDay = null; // build() picks today
      ref.invalidateSelf();
    }
  }

  void _moveWeeks(int weeks) {
    final from = state.value?.selectedDay ?? _selectedDay;
    if (from == null) return;
    selectDay(addDays(from, 7 * weeks));
  }

  /// Pull-to-refresh: reloads the same week and day. A failure lands in the
  /// state (error view), so it is not rethrown here.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final scheduleProvider = AsyncNotifierProvider<ScheduleNotifier, ScheduleState>(
  ScheduleNotifier.new,
);
