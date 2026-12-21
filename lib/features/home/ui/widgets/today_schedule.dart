import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// "Today's schedule" with See all, then one row per session.
class TodaySchedule extends StatelessWidget {
  const new({
    required this.sessions,
    required this.attendance,
    required this.timeFormat,
    required this.onSeeAll,
    required this.onOpen,
    super.key,
  });

  final List<TimedSession> sessions;

  /// Counts by session id: a marked class shows "Attended 10 of 12".
  final Map<String, AttendanceSummary> attendance;
  final MarkazTimeFormat timeFormat;
  final VoidCallback onSeeAll;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.homeTodaySchedule,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.emerald,
                minimumSize: const Size(44, 44),
              ),
              child: Text(l10n.homeSeeAll),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (final (i, item) in sessions.indexed) ...[
                if (i > 0) const Divider(height: 1),
                _ScheduleRow(
                  item: item,
                  attendance: attendance[item.session.id],
                  timeFormat: timeFormat,
                  onTap: () => onOpen(item.session.id),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ScheduleRow extends StatelessWidget {
  const new({
    required this.item,
    required this.attendance,
    required this.timeFormat,
    required this.onTap,
  });

  final TimedSession item;
  final AttendanceSummary? attendance;
  final MarkazTimeFormat timeFormat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = item.session;
    final minutes = s.endsAt.difference(s.startsAt).inMinutes;
    final highlighted =
        item.status == SessionTimeStatus.next ||
        item.status == SessionTimeStatus.live;
    final (chipLabel, chipStyle) = switch (item.status) {
      SessionTimeStatus.done => (l10n.sessionDone, StatusChipStyle.neutral),
      SessionTimeStatus.next => (l10n.sessionNext, StatusChipStyle.primary),
      SessionTimeStatus.live => (l10n.sessionLive, StatusChipStyle.success),
      SessionTimeStatus.later => (l10n.sessionLater, StatusChipStyle.outlined),
      SessionTimeStatus.notStarted => (
        l10n.sessionNotStarted,
        StatusChipStyle.outlined,
      ),
      SessionTimeStatus.cancelled => (
        l10n.sessionCancelled,
        StatusChipStyle.danger,
      ),
    };

    return Material(
      color: highlighted ? AppColors.goldTint : AppColors.surface,
      child: InkWell(
        key: Key('home-session-${s.id}'),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 64),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 58,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timeFormat.hourMinute(s.startsAt),
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        timeFormat.period(s.startsAt),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.classGroup.displayName,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.join([
                          switch (attendance) {
                            final a? when a.taken =>
                              l10n.sessionAttendanceSummary(
                                a.attended,
                                a.total,
                              ),
                            _ => l10n.studentCount(s.classGroup.studentCount),
                          },
                          l10n.durationMinutes(minutes),
                        ]),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                StatusChip(label: chipLabel, style: chipStyle),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
