import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/features/schedule/providers/schedule_notifier.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// "Today · Monday 14 Dec" and "3 classes · 2h 30m".
class DayHeader extends StatelessWidget {
  const new({
    required this.day,
    required this.isToday,
    required this.dateFormat,
    super.key,
  });

  final ScheduleDay day;
  final bool isToday;
  final MarkazDateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final date = dateFormat.day(day.date);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Expanded(
          child: Text(
            isToday ? l10n.scheduleTodayDate(date) : date,
            key: const Key('schedule-day-title'),
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (day.hasClasses)
          Text(
            l10n.join([
              l10n.scheduleClassCount(day.classCount),
              _duration(l10n, day.totalMinutes),
            ]),
            key: const Key('schedule-day-summary'),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
      ],
    );
  }

  static String _duration(AppLocalizations l10n, int minutes) {
    if (minutes < 60) return l10n.durationMinutes(minutes);
    final (h, m) = (minutes ~/ 60, minutes % 60);
    return m == 0 ? l10n.durationHours(h) : l10n.durationHoursMinutes(h, m);
  }
}
