import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// A card of assessments: title (or type), date and grade chip.
class AssessmentsCard extends StatelessWidget {
  const new({required this.assessments, required this.timezone, super.key});

  final List<Assessment> assessments;
  final String timezone;

  @override
  Widget build(BuildContext context) {
    final dates = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Card(
      child: Column(
        children: [
          for (final (i, a) in assessments.indexed) ...[
            if (i > 0) const Divider(height: 1),
            _row(context, a, dates),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, Assessment a, MarkazDateFormat dates) {
    final l10n = context.l10n;
    final type = switch (a.type) {
      AssessmentType.recitation => l10n.assessmentRecitation,
      AssessmentType.memorisation => l10n.assessmentMemorisation,
      AssessmentType.written => l10n.assessmentWritten,
      AssessmentType.oral => l10n.assessmentOral,
    };
    final title = a.title?.trim() ?? '';
    return Padding(
      key: Key('assessment-${a.id}'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.isEmpty ? type : bidiText(title),
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  dates.shortDate(markazDate(a.createdAt, timezone)),
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (a.grade case final grade?) ...[
            const SizedBox(width: 12),
            switch (grade) {
              Grade.excellent => StatusChip(
                label: l10n.gradeExcellent,
                style: StatusChipStyle.success,
              ),
              Grade.good => StatusChip(
                label: l10n.gradeGood,
                style: StatusChipStyle.neutral,
              ),
              Grade.needsWork => StatusChip(
                label: l10n.gradeNeedsWork,
                style: StatusChipStyle.danger,
              ),
            },
          ],
        ],
      ),
    );
  }
}
