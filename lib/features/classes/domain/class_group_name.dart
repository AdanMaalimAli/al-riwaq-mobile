import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/bidi.dart';

/// `ClassGroup.name` is only the group's short name ("Group A"), so the UI
/// always shows it with its course: "Tajweed Level 2 · Group A". Use these
/// getters for every class name on screen (cards, headers, Home). Arabic
/// names are isolated right to left (`bidiText`).
String classGroupDisplayName(CourseSummary course, String groupName) =>
    bidiText('${course.title} · $groupName');

extension ClassGroupSummaryName on ClassGroupSummary {
  String get displayName => classGroupDisplayName(course, name);
}

extension ClassGroupName on ClassGroup {
  String get displayName => classGroupDisplayName(course, name);
}

extension ClassGroupDetailName on ClassGroupDetail {
  String get displayName => classGroupDisplayName(course, name);
}
