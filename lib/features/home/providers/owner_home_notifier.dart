import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everything the owner's home shows, already computed.
class OwnerHomeState {
  new({
    required this.user,
    required this.markazName,
    required this.timezone,
    required this.date,
    required this.dashboard,
    required this.today,
    required this.tutorNames,
    required this.trialDaysLeft,
  });

  final User user;
  final String markazName;
  final String timezone;

  /// Today in the Markaz.
  final DateTime date;
  final MarkazDashboard dashboard;

  /// Every session in the Markaz today, by start time.
  final List<TimedSession> today;

  /// Tutors with a class, by user id.
  final Map<String, String> tutorNames;

  /// Days until the trial ends, 0 on its last day, negative after it; null
  /// when not on a trial.
  final int? trialDaysLeft;

  int _count(Set<SessionTimeStatus> statuses) =>
      today.where((s) => statuses.contains(s.status)).length;

  late final int done = _count({SessionTimeStatus.done});
  late final int live = _count({SessionTimeStatus.live});
  late final int later = _count({
    SessionTimeStatus.next,
    SessionTimeStatus.later,
  });
  late final int notStarted = _count({SessionTimeStatus.notStarted});

  /// Today's classes that are not cancelled.
  int get classesToday => done + live + later + notStarted;

  /// 0 to 100; null when nothing was marked in the last 30 days.
  int? get attendancePercent => dashboard.markedLast30Days == 0
      ? null
      : (dashboard.attendedLast30Days * 100 / dashboard.markedLast30Days)
            .round();
}

/// Loads the owner's home: the Markaz's numbers and all its classes today.
class OwnerHomeNotifier extends AsyncNotifier<OwnerHomeState> {
  OwnerHomeState Function()? _compose;

  @override
  Future<OwnerHomeState> build() async {
    final now = ref.watch(clockProvider)().toUtc();
    final meF = ref.watch(meProvider.future);
    final markazRepo = ref.watch(markazRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final classesRepo = ref.watch(classesRepositoryProvider);
    // A class started or ended elsewhere: recompute, no refetch.
    _compose = null;
    ref.listen(sessionUpdatesProvider, (_, _) {
      final compose = _compose;
      if (compose != null && state.hasValue) state = AsyncData(compose());
    });

    // Neither needs the timezone, so they load beside it.
    final dashboardF = markazRepo.getDashboard();
    final classesF = collectPages(
      (cursor) async =>
          switch (await classesRepo.listClasses(cursor: cursor, limit: 100)) {
            Ok(:final value) => Ok((value.items, value.nextCursor)),
            Err(:final failure) => Err<(List<ClassGroup>, String?)>(failure),
          },
    );
    final me = await meF;
    final timezone = me.activeMarkaz?.timezone ?? 'Africa/Nairobi';
    final date = markazDate(now, timezone);
    final fetched = (await fetchAllSessions(
      sessionsRepo,
      from: markazDayStart(timezone, date),
      to: markazDayStart(timezone, addDays(date, 1)),
    )).getOrThrow();
    final dashboard = (await dashboardF).getOrThrow();
    final classes = (await classesF).getOrThrow();
    final trialEnd = dashboard.subscription?.trialEndsAt;

    OwnerHomeState compose() => OwnerHomeState(
      user: me.user,
      markazName: me.activeMarkaz?.name ?? '',
      timezone: timezone,
      date: date,
      dashboard: dashboard,
      today: classifySessions(
        applySessionUpdates(fetched, ref.read(sessionUpdatesProvider)),
        now,
      ),
      tutorNames: {
        for (final ClassGroup(:tutor) in classes)
          tutor.id: [tutor.firstName, tutor.lastName].nonNulls.join(' '),
      },
      trialDaysLeft:
          dashboard.subscription?.status == SubscriptionStatus.trialing &&
              trialEnd != null
          ? markazDate(trialEnd, timezone).difference(date).inDays
          : null,
    );
    _compose = compose;
    return compose();
  }

  /// Pull-to-refresh; a failure lands in the state.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final ownerHomeProvider =
    AsyncNotifierProvider<OwnerHomeNotifier, OwnerHomeState>(
      OwnerHomeNotifier.new,
    );
