import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/features/home/providers/owner_home_notifier.dart';
import 'package:al_riwaq/features/home/ui/widgets/home_frame.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// How the day is going across the whole Markaz.
class OwnerToday extends StatelessWidget {
  const new({required this.state, super.key});

  final OwnerHomeState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final date = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    ).day(state.date);
    final parts = [
      (l10n.sessionDone, state.done, AppColors.goldLight),
      (l10n.sessionLive, state.live, AppColors.gold),
      (l10n.sessionLater, state.later, Colors.white),
      if (state.notStarted > 0)
        (l10n.sessionNotStarted, state.notStarted, AppColors.dangerBg),
    ];
    return HomeHero(
      key: const Key('owner-today'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.join([l10n.ownerToday, date]),
            style: const TextStyle(
              color: AppColors.goldLight,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.scheduleClassCount(state.classesToday),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              height: 1.2,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.8,
            ),
          ),
          if (state.classesToday > 0) ...[
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (i, (label, count, color)) in parts.indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(
                    child: _Part(label: label, count: count, color: color),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Part extends StatelessWidget {
  const new({required this.label, required this.count, required this.color});

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 3,
          decoration: BoxDecoration(
            color: count == 0 ? AppColors.emerald : color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '$count',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.82),
            fontSize: 13,
          ),
        ),
      ],
    ),
  );
}
