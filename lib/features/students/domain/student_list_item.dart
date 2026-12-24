import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';

/// "Yusuf Ali", from the parts the API has.
String personName(String? firstName, String? lastName) =>
    [firstName, lastName].whereType<String>().join(' ');

/// The juz a student is in, or null for a course without memorisation.
int? currentJuz(StudentProgress progress) => switch (progress.currentSurah) {
  final surah? => juzOf(surah, progress.currentAyah ?? 1),
  null => null,
};

/// One row of the Students list.
class StudentListItem {
  const new({
    required this.student,
    required this.classGroup,
    required this.progress,
  });

  /// A student can be in several classes; the row shows one: the class of
  /// the filtered [courseId], else the one with a memorisation position,
  /// else the first.
  factory from(Student student, {String? courseId}) {
    StudentProgress? progressIn(StudentEnrollment e) => student.progress
        .where((p) => p.courseId == e.classGroup.courseId)
        .firstOrNull;

    final candidates = courseId == null
        ? student.enrollments
        : student.enrollments.where((e) => e.classGroup.courseId == courseId);
    final shown =
        candidates
            .where((e) => progressIn(e)?.currentSurah != null)
            .firstOrNull ??
        candidates.firstOrNull;
    return StudentListItem(
      student: student,
      classGroup: shown?.classGroup,
      progress: shown == null ? null : progressIn(shown),
    );
  }

  final Student student;
  final ClassGroupSummary? classGroup;
  final StudentProgress? progress;
}
