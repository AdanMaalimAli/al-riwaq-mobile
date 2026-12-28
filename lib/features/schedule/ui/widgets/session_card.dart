import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/sessions/domain/session_timeline.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// One session: time column, divider, class name and details, status.
/// Done and cancelled are grey (cancelled struck through too); next and live
/// get an emerald border.
class SessionCard extends StatelessWidget {
  const new({
    required this.item,
    required this.timeFormat,
    required this.minutesUntilNext,
    required this.onTap,
    super.key,
  });

  final TimedSession item;
  final MarkazTimeFormat timeFormat;

  /// Countdown shown on the next session.
  final int? minutesUntilNext;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = item.session;
    final muted =
        item.status == SessionTimeStatus.done ||
        item.status == SessionTimeStatus.cancelled;
    final highlighted =
        item.status == SessionTimeStatus.next ||
        item.status == SessionTimeStatus.live;
    final chip = switch (item.status) {
      SessionTimeStatus.next => StatusChip(
        key: const Key('schedule-next-pill'),
        label: _countdown(l10n, minutesUntilNext),
        style: StatusChipStyle.primary,
      ),
      SessionTimeStatus.live => StatusChip(
        label: l10n.sessionLive,
        style: StatusChipStyle.success,
      ),
      SessionTimeStatus.cancelled => StatusChip(
        label: l10n.sessionCancelled,
        style: StatusChipStyle.danger,
      ),
      SessionTimeStatus.notStarted => StatusChip(
        label: l10n.sessionNotStarted,
        style: StatusChipStyle.outlined,
      ),
      SessionTimeStatus.done || SessionTimeStatus.later => null,
    };
    final mainColor = muted ? AppColors.textSecondary : AppColors.text;
    final mode = switch (s.mode) {
      ClassMode.online => l10n.classModeOnline,
      ClassMode.inPerson => l10n.classModeInPerson,
    };

    return Pressable(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: highlighted
              ? const BorderSide(color: AppColors.emerald, width: 2)
              : const BorderSide(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('schedule-session-${s.id}'),
          onTap: onTap,
          child: Padding(
            // Same outer size with the 2px border as with the 1px one.
            padding: EdgeInsets.all(highlighted ? 13 : 14),
            child: Row(
              children: [
                SizedBox(
                  width: 52,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timeFormat.hourMinute(s.startsAt),
                        style: TextStyle(
                          color: mainColor,
                          fontSize: 15,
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
                Container(width: 1, height: 38, color: AppColors.border),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.classGroup.displayName,
                        style: TextStyle(
                          color: mainColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          decoration: item.status == SessionTimeStatus.cancelled
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.join([
                          mode,
                          l10n.durationMinutes(item.minutes),
                          l10n.studentCount(s.classGroup.studentCount),
                        ]),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (chip != null) ...[const SizedBox(width: 8), chip],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _countdown(AppLocalizations l10n, int? minutes) {
    // More than a day away (later this week): plain "Next".
    if (minutes == null || minutes >= 24 * 60) return l10n.sessionNext;
    if (minutes <= 0) return l10n.sessionNow;
    if (minutes < 60) return l10n.sessionInMinutes(minutes);
    return l10n.sessionInHours(minutes ~/ 60, minutes % 60);
  }
}
