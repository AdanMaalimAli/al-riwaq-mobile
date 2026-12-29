import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

String courseCategoryLabel(AppLocalizations l10n, CourseCategory category) =>
    l10n.courseCategory(category.name);

IconData courseCategoryIcon(CourseCategory category) => switch (category) {
  CourseCategory.hifz => Icons.auto_stories_outlined,
  CourseCategory.tajweed => Icons.record_voice_over_outlined,
  CourseCategory.arabic => Icons.translate,
  CourseCategory.qaida => Icons.abc,
  CourseCategory.fiqh => Icons.balance_outlined,
  CourseCategory.aqidah => Icons.mosque_outlined,
  CourseCategory.seerah => Icons.history_edu_outlined,
  CourseCategory.other => Icons.menu_book_outlined,
};

/// [failureMessage], with the plan's limit on active courses explained.
String courseFailureMessage(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      ServerFailure(code: 'PLAN_LIMIT_REACHED') => l10n.coursePlanLimit,
      _ => failureMessage(l10n, failure),
    };
