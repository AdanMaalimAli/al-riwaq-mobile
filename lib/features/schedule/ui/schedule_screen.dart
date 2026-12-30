import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/page_heading.dart';
import 'package:al_riwaq/features/schedule/providers/schedule_notifier.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/day_header.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/schedule_header.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/schedule_skeleton.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/session_card.dart';
import 'package:al_riwaq/features/schedule/ui/widgets/week_strip.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The tutor's week: day picker, then the selected day's sessions.
class ScheduleScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final schedule = ref.watch(scheduleProvider);
    return schedule.when(
      data: (state) => _ScheduleContent(state: state),
      loading: () => const ScheduleSkeleton(),
      error: (error, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: PageHeading(context.l10n.scheduleTitle),
          ),
          Expanded(
            child: ErrorRetryView(
              error: error,
              onRetry: () => ref.invalidate(scheduleProvider),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleContent extends ConsumerWidget {
  const new({required this.state});

  final ScheduleState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final notifier = ref.read(scheduleProvider.notifier);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final timeFormat = MarkazTimeFormat(
      timezone: state.timezone,
      locale: locale,
    );
    final dateFormat = MarkazDateFormat(locale);
    final day = state.selected;

    return RefreshIndicator(
      color: Theme.of(context).colorScheme.primary,
      onRefresh: notifier.refresh,
      child: ListView(
        key: const Key('schedule-content'),
        // Always scrollable so pull-to-refresh works on a short day.
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          ScheduleHeader(
            month: dateFormat.month(state.selectedDay),
            onPreviousWeek: notifier.previousWeek,
            onNextWeek: notifier.nextWeek,
            onToday: state.isTodaySelected ? null : notifier.goToToday,
            onAdd: state.canAddSession
                ? () => context.push(AppRoutes.newSession)
                : null,
          ),
          const SizedBox(height: 14),
          WeekStrip(
            days: state.days,
            selectedDay: state.selectedDay,
            today: state.today,
            dateFormat: dateFormat,
            onSelect: notifier.selectDay,
            onPreviousWeek: notifier.previousWeek,
            onNextWeek: notifier.nextWeek,
          ),
          const SizedBox(height: 20),
          DayHeader(
            day: day,
            isToday: state.isTodaySelected,
            dateFormat: dateFormat,
          ),
          const SizedBox(height: 12),
          if (day.sessions.isEmpty)
            EmptyState(
              icon: Icons.event_available_outlined,
              label: l10n.scheduleNoClasses,
            )
          else
            for (final (i, item) in day.sessions.indexed) ...[
              EaseIn(
                index: i,
                replay: state.selectedDay,
                child: SessionCard(
                  item: item,
                  timeFormat: timeFormat,
                  minutesUntilNext: state.minutesUntilNext,
                  onTap: () =>
                      context.push(AppRoutes.classDetail(item.session.id)),
                ),
              ),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}
