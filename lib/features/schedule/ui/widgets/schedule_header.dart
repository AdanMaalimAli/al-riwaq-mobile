import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Title and month, then Today, the week arrows and (owners only) +.
class ScheduleHeader extends StatelessWidget {
  const new({
    required this.month,
    required this.onPreviousWeek,
    required this.onNextWeek,
    required this.onToday,
    required this.onAdd,
    super.key,
  });

  final String month;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;

  /// Null hides Today (today is already shown).
  final VoidCallback? onToday;

  /// Null hides + (tutors can't create sessions).
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.scheduleTitle,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                month,
                key: const Key('schedule-month'),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        if (onToday != null)
          TextButton(
            key: const Key('schedule-today'),
            onPressed: onToday,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.emerald,
              minimumSize: const Size(44, 44),
            ),
            child: Text(l10n.scheduleToday),
          ),
        // In a mirrored (RTL) layout the chevrons flip and the Row reverses:
        // "previous" sits on the leading side and points that way.
        IconButton(
          key: const Key('schedule-previous-week'),
          tooltip: l10n.schedulePreviousWeek,
          onPressed: onPreviousWeek,
          icon: const Icon(Icons.chevron_left, color: AppColors.text),
        ),
        IconButton(
          key: const Key('schedule-next-week'),
          tooltip: l10n.scheduleNextWeek,
          onPressed: onNextWeek,
          icon: const Icon(Icons.chevron_right, color: AppColors.text),
        ),
        if (onAdd != null) ...[
          const SizedBox(width: 4),
          SizedBox.square(
            dimension: 44,
            child: IconButton.filled(
              key: const Key('schedule-add'),
              tooltip: l10n.scheduleAddClass,
              onPressed: onAdd,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.emerald,
                foregroundColor: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.add),
            ),
          ),
        ],
      ],
    );
  }
}
