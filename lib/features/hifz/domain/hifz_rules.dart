import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';

/// How many days back an entry can be dated, edited or deleted. The API
/// enforces the same limit.
const hifzWindowDays = 7;

/// Whether the viewer teaches a student Hifz, from the enrollments the API
/// returned (limited to the viewer's own classes; all of them for an owner).
bool teachesHifz(Iterable<StudentEnrollment> enrollments) =>
    enrollments.any((e) => e.classGroup.course.category == CourseCategory.hifz);

/// Newest day first, then the latest entry of the day.
int compareHifz(HifzRecord a, HifzRecord b) {
  final byDate = b.date.compareTo(a.date);
  if (byDate != 0) return byDate;
  final byTime = b.createdAt.compareTo(a.createdAt);
  return byTime != 0 ? byTime : b.id.compareTo(a.id);
}

/// A student's memorisation, worked out from their log. The API does this on
/// every write; here it backs the mock. Only NEW records count:
/// - surah and ayah: the end of the latest one
/// - percent: share of that ayah's juz covered by all of them
/// - juzCompleted: juz covered entirely
({int? surah, int? ayah, int percent, int juzCompleted}) hifzProgress(
  Iterable<HifzRecord> records,
) {
  final fresh = records.where((r) => r.type == HifzType.newPassage).toList()
    ..sort(compareHifz);
  if (fresh.isEmpty) {
    return (surah: null, ayah: null, percent: 0, juzCompleted: 0);
  }
  final ayat = {
    for (final r in fresh)
      for (var a = r.ayahFrom; a <= r.ayahTo; a++) (r.surah, a),
  };
  final covered = List.filled(30, 0);
  for (final (surah, ayah) in ayat) {
    covered[juzOf(surah, ayah) - 1]++;
  }
  final latest = fresh.first;
  final juz = juzOf(latest.surah, latest.ayahTo) - 1;
  final done = covered[juz] == juzAyahCounts[juz];
  return (
    surah: latest.surah,
    ayah: latest.ayahTo,
    // 100 only when nothing is missing.
    percent: done
        ? 100
        : (covered[juz] * 100 / juzAyahCounts[juz]).round().clamp(0, 99),
    juzCompleted: [
      for (var j = 0; j < 30; j++)
        if (covered[j] == juzAyahCounts[j]) j,
    ].length,
  );
}
