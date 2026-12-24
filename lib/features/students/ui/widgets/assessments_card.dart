import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_updates.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// A card of assessments: title (or type and passage), date and grade chip.
/// Tapping one opens it, unless it is still waiting to be sent.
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (final (i, a) in assessments.indexed) ...[
            if (i > 0) const Divider(height: 1),
            InkWell(
              key: Key('assessment-${a.id}'),
              onTap: isPendingAssessment(a)
                  ? null
                  : () => context.push(AppRoutes.assessment(a.id)),
              child: _row(context, a, dates),
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(BuildContext context, Assessment a, MarkazDateFormat dates) {
    final l10n = context.l10n;
    final title = a.title?.trim() ?? '';
    final language = Localizations.localeOf(context).languageCode;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.isEmpty
                      ? l10n.join([
                          assessmentTypeLabel(l10n, a.type),
                          if (a.surah case final surah?)
                            bidiText(
                              [
                                surahName(surah, language),
                                if (a.ayahFrom case final from?)
                                  if (a.ayahTo case final to? when to != from)
                                    '$from–$to'
                                  else
                                    '$from',
                              ].join(' '),
                            ),
                        ])
                      : bidiText(title),
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isPendingAssessment(a)
                      ? l10n.attendanceSavedOffline
                      : dates.shortDate(markazDate(a.createdAt, timezone)),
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
