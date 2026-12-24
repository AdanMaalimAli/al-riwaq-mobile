import 'dart:convert';

import 'package:al_riwaq/core/api/api_models.dart';

/// Nullable fields a PATCH can empty; names are the JSON keys.
enum AssessmentField { title, surah, ayahFrom, ayahTo, notes }

/// A `PATCH /assessments/:id` body. [AssessmentUpdate] leaves null fields
/// out ("unchanged"), so the fields to set to null are listed in [clear].
class AssessmentPatch {
  const new(this.body, {this.clear = const {}});

  factory fromJson(Map<String, dynamic> json) => AssessmentPatch(
    AssessmentUpdate.fromJson(json),
    clear: {
      for (final f in AssessmentField.values)
        if (json.containsKey(f.name) && json[f.name] == null) f,
    },
  );

  final AssessmentUpdate body;
  final Set<AssessmentField> clear;

  bool get isEmpty => toJson().isEmpty;

  /// Plain JSON, with explicit nulls for [clear].
  Map<String, dynamic> toJson() => {
    ...jsonDecode(jsonEncode(body.toJson())) as Map<String, dynamic>,
    for (final f in clear) f.name: null,
  };

  /// This patch, then [later] on top.
  AssessmentPatch merge(AssessmentPatch later) =>
      AssessmentPatch.fromJson({...toJson(), ...later.toJson()});

  /// [a] as it is after this patch.
  Assessment applyTo(Assessment a, {required DateTime updatedAt}) {
    T? field<T>(AssessmentField f, T? changed, T? current) =>
        clear.contains(f) ? null : changed ?? current;
    return a.copyWith(
      courseId: body.courseId ?? a.courseId,
      sessionId: body.sessionId ?? a.sessionId,
      type: body.type ?? a.type,
      title: field(AssessmentField.title, body.title, a.title),
      surah: field(AssessmentField.surah, body.surah, a.surah),
      ayahFrom: field(AssessmentField.ayahFrom, body.ayahFrom, a.ayahFrom),
      ayahTo: field(AssessmentField.ayahTo, body.ayahTo, a.ayahTo),
      grade: body.grade ?? a.grade,
      notes: field(AssessmentField.notes, body.notes, a.notes),
      sharedWithParent: body.sharedWithParent ?? a.sharedWithParent,
      scores: switch (body.scores) {
        final scores? => localScores(a.id, scores),
        null => a.scores,
      },
      updatedAt: updatedAt,
    );
  }
}

/// Scores as they will look once saved, before the API gives them ids.
List<AssessmentScore> localScores(
  String assessmentId,
  List<AssessmentScoreInput> scores,
) => [
  for (final s in scores)
    AssessmentScore(
      id: '$assessmentId-${s.criterion}',
      assessmentId: assessmentId,
      criterion: s.criterion,
      score: s.score,
    ),
];
