import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/features/schedule/providers/schedule_notifier.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Seven day buttons. Swipe towards the start of the layout direction for
/// the next week: left, or right when the layout is mirrored
/// (`mirrorLayoutForRtl`).
class WeekStrip extends StatelessWidget {
  const new({
    required this.days,
    required this.selectedDay,
    required this.today,
    required this.dateFormat,
    required this.onSelect,
    required this.onPreviousWeek,
    required this.onNextWeek,
    super.key,
  });

  final List<ScheduleDay> days;
  final DateTime selectedDay;
  final DateTime today;
  final MarkazDateFormat dateFormat;
  final ValueChanged<DateTime> onSelect;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;

  static const _minSwipeVelocity = 250.0;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return GestureDetector(
      key: const Key('schedule-week-strip'),
      onHorizontalDragEnd: (details) {
        final v = details.primaryVelocity ?? 0;
        if (v.abs() < _minSwipeVelocity) return;
        // Finger moving towards the start of the line = forward in time.
        final forward = rtl ? v > 0 : v < 0;
        forward ? onNextWeek() : onPreviousWeek();
      },
      child: Row(
        children: [
          for (final day in days)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: _DayButton(
                  day: day,
                  selected: day.date == selectedDay,
                  isToday: day.date == today,
                  dateFormat: dateFormat,
                  onTap: () => onSelect(day.date),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayButton extends StatelessWidget {
  const new({
    required this.day,
    required this.selected,
    required this.isToday,
    required this.dateFormat,
    required this.onTap,
  });

  final ScheduleDay day;
  final bool selected;
  final bool isToday;
  final MarkazDateFormat dateFormat;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final full = dateFormat.full(day.date);
    final numberColor = selected
        ? Colors.white
        : isToday
        ? AppColors.goldDark
        : AppColors.text;
    return Semantics(
      button: true,
      selected: selected,
      label: day.hasClasses ? l10n.scheduleDayHasClasses(full) : full,
      excludeSemantics: true,
      child: ChoiceSurface(
        color: selected ? AppColors.emerald : AppColors.surface,
        border: selected
            ? AppColors.emerald
            : isToday
            ? AppColors.gold
            : AppColors.border,
        child: InkWell(
          key: Key('schedule-day-${_iso(day.date)}'),
          onTap: () {
            HapticFeedback.selectionClick().ignore();
            onTap();
          },
          child: ConstrainedBox(
            // At least 66; taller if the font needs it (Arabic falls back
            // to a taller font than Inter).
            constraints: const BoxConstraints(minHeight: 66),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Arabic short weekday names are whole words: shrink them
                // rather than cut them.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Text(
                      dateFormat.weekday(day.date),
                      maxLines: 1,
                      style: TextStyle(
                        color: selected
                            ? AppColors.goldLight
                            : AppColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  dateFormat.dayNumber(day.date),
                  style: TextStyle(
                    color: numberColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox.square(
                  key: day.hasClasses
                      ? Key('schedule-dot-${_iso(day.date)}')
                      : null,
                  dimension: 5,
                  child: day.hasClasses
                      ? DecoratedBox(
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.goldLight
                                : AppColors.gold,
                            shape: BoxShape.circle,
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _iso(DateTime date) => date.toIso8601String().substring(0, 10);
}
