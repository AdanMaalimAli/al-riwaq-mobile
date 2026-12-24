import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';

String assessmentTypeLabel(AppLocalizations l10n, AssessmentType type) =>
    switch (type) {
      AssessmentType.recitation => l10n.assessmentRecitation,
      AssessmentType.memorisation => l10n.assessmentMemorisation,
      AssessmentType.written => l10n.assessmentWritten,
      AssessmentType.oral => l10n.assessmentOral,
    };

String gradeLabel(AppLocalizations l10n, Grade grade) => switch (grade) {
  Grade.excellent => l10n.gradeExcellent,
  Grade.good => l10n.gradeGood,
  Grade.needsWork => l10n.gradeNeedsWork,
};

String criterionLabel(AppLocalizations l10n, String criterion) =>
    switch (criterion) {
      'tajweed' => l10n.criterionTajweed,
      'makharij' => l10n.criterionMakharij,
      'fluency' => l10n.criterionFluency,
      'accuracy' => l10n.criterionAccuracy,
      _ => bidiText(criterion),
    };
