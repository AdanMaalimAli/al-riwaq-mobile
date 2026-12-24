import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'assessment_draft.freezed.dart';

/// Criteria offered on the form, in order (the API's keys).
const assessmentCriteria = ['tajweed', 'makharij', 'fluency', 'accuracy'];

/// What is wrong with an ayah field.
enum AyahError {
  /// Not between 1 and the surah's last ayah.
  outOfRange,

  /// An end without a start.
  needsFrom,

  /// The range ends before it starts.
  beforeFrom,
}

/// What is filled in on the assessment form.
@freezed
class AssessmentDraft({
  final String? studentId,
  final AssessmentType? type,
  final int? surah,
  final int? ayahFrom,
  final int? ayahTo,

  /// Criterion → 1–5. Kept when the type changes to one without criteria,
  /// so switching back restores them; [sentScores] is what counts.
  final Map<String, int> scores = const {},
  final Grade? grade,
  final String notes = '',
  final bool shared = false,
}) with _$AssessmentDraft {
  factory of(Assessment a) => AssessmentDraft(
    studentId: a.studentId,
    type: a.type,
    surah: a.surah,
    ayahFrom: a.ayahFrom,
    ayahTo: a.ayahTo,
    scores: {for (final s in a.scores) s.criterion: s.score},
    grade: a.grade,
    notes: a.notes ?? '',
    shared: a.sharedWithParent,
  );

  bool get hasCriteria =>
      type == AssessmentType.recitation || type == AssessmentType.memorisation;

  List<AssessmentScoreInput> get sentScores => [
    if (hasCriteria)
      for (final MapEntry(:key, :value) in scores.entries)
        AssessmentScoreInput(criterion: key, score: value),
  ];

  AyahError? get fromError => _outside(ayahFrom) ? AyahError.outOfRange : null;

  AyahError? get toError {
    if (ayahTo == null) return null;
    if (_outside(ayahTo)) return AyahError.outOfRange;
    final from = ayahFrom;
    if (from == null) return AyahError.needsFrom;
    return ayahTo! < from ? AyahError.beforeFrom : null;
  }

  bool _outside(int? ayah) {
    final s = surah;
    return s != null && ayah != null && (ayah < 1 || ayah > ayahCount(s));
  }

  /// Everything required is set and nothing is wrong.
  bool get isValid =>
      studentId != null &&
      type != null &&
      grade != null &&
      fromError == null &&
      toError == null;

  /// The `POST` body; only for a valid draft.
  AssessmentCreate toCreate({String? courseId, String? sessionId}) =>
      AssessmentCreate(
        studentId: studentId!,
        type: type!,
        courseId: courseId,
        sessionId: sessionId,
        surah: surah,
        ayahFrom: ayahFrom,
        ayahTo: ayahTo,
        grade: grade,
        notes: notes.trim().isEmpty ? null : notes.trim(),
        sharedWithParent: shared,
        scores: sentScores,
      );

  /// The `PATCH` body: what differs from [before].
  AssessmentPatch patchFrom(AssessmentDraft before) {
    final note = notes.trim();
    final sameScores =
        {for (final s in sentScores) (s.criterion, s.score)}.difference({
          for (final s in before.sentScores) (s.criterion, s.score),
        }).isEmpty &&
        sentScores.length == before.sentScores.length;
    T? changed<T>(T? now, T? then) => now == then ? null : now;
    return AssessmentPatch(
      AssessmentUpdate(
        type: changed(type, before.type),
        surah: changed(surah, before.surah),
        ayahFrom: changed(ayahFrom, before.ayahFrom),
        ayahTo: changed(ayahTo, before.ayahTo),
        grade: changed(grade, before.grade),
        notes: note.isEmpty ? null : changed(note, before.notes.trim()),
        sharedWithParent: changed(shared, before.shared),
        scores: sameScores ? null : sentScores,
      ),
      clear: {
        if (surah == null && before.surah != null) AssessmentField.surah,
        if (ayahFrom == null && before.ayahFrom != null)
          AssessmentField.ayahFrom,
        if (ayahTo == null && before.ayahTo != null) AssessmentField.ayahTo,
        if (note.isEmpty && before.notes.trim().isNotEmpty)
          AssessmentField.notes,
      },
    );
  }
}
