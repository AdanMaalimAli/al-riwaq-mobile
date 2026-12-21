import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Three tiles: classes today, students, to assess.
class HomeStats extends StatelessWidget {
  const new({
    required this.classesToday,
    required this.students,
    required this.toAssess,
    super.key,
  });

  final int classesToday;
  final int students;
  final int toAssess;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    // Labels wrap (Arabic runs longer); every tile takes the tallest height.
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _StatTile(
              value: number.format(classesToday),
              label: l10n.homeStatClassesToday,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatTile(
              value: number.format(students),
              label: l10n.homeStatStudents,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _StatTile(
              value: number.format(toAssess),
              label: l10n.homeStatToAssess,
              valueColor: AppColors.goldDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const new({
    required this.value,
    required this.label,
    this.valueColor = AppColors.text,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
