import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';

class MockAssessmentsRepository extends MockRepository
    implements AssessmentsRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<AssessmentPage>> listAssessments({
    String? studentId,
    String? courseId,
    String? sessionId,
    AssessmentType? type,
    String? cursor,
    int limit = 20,
  }) => run(() {
    final students = db.studentIdsOf(MockDb.tutorId);
    final all =
        db.assessments.values
            .where(
              (a) =>
                  students.contains(a.studentId) &&
                  (studentId == null || a.studentId == studentId) &&
                  (courseId == null || a.courseId == courseId) &&
                  (sessionId == null || a.sessionId == sessionId) &&
                  (type == null || a.type == type),
            )
            .toList()
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final page = paginate(all, cursor: cursor, limit: limit);
    return AssessmentPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<Assessment>> createAssessment(
    AssessmentCreate body, {
    String? idempotencyKey,
  }) => run(() {
    final repeat = idempotencyKey == null
        ? null
        : db.idempotencyKeys[idempotencyKey];
    if (repeat != null) return db.assessments[repeat]!;

    if (!db.studentIdsOf(MockDb.tutorId).contains(body.studentId)) {
      throw const NotFoundFailure();
    }
    _validate(
      surah: body.surah,
      ayahFrom: body.ayahFrom,
      ayahTo: body.ayahTo,
      scores: body.scores,
    );
    final id = db.newId('assessment');
    final now = db.clock();
    final created = db.assessments[id] = Assessment(
      id: id,
      markazId: MockDb.markazId,
      studentId: body.studentId,
      tutorId: MockDb.tutorId,
      courseId: body.courseId,
      sessionId: body.sessionId,
      type: body.type,
      title: body.title,
      surah: body.surah,
      ayahFrom: body.ayahFrom,
      ayahTo: body.ayahTo,
      grade: body.grade,
      notes: body.notes,
      sharedWithParent: body.sharedWithParent,
      createdAt: now,
      updatedAt: now,
      student: db.userSummary(body.studentId),
      tutor: db.userSummary(MockDb.tutorId),
      scores: _scores(id, body.scores ?? const []),
    );
    if (idempotencyKey != null) db.idempotencyKeys[idempotencyKey] = id;
    return created;
  });

  @override
  Future<Result<Assessment>> getAssessment(String assessmentId) =>
      run(() => _visible(assessmentId));

  @override
  Future<Result<Assessment>> updateAssessment(
    String assessmentId,
    AssessmentUpdate body,
  ) => run(() {
    final a = _visible(assessmentId);
    if (a.tutorId != MockDb.tutorId) {
      throw const ForbiddenFailure();
    }
    final surah = body.surah ?? a.surah;
    final ayahFrom = body.ayahFrom ?? a.ayahFrom;
    final ayahTo = body.ayahTo ?? a.ayahTo;
    _validate(
      surah: surah,
      ayahFrom: ayahFrom,
      ayahTo: ayahTo,
      scores: body.scores,
    );
    return db.assessments[a.id] = a.copyWith(
      courseId: body.courseId ?? a.courseId,
      sessionId: body.sessionId ?? a.sessionId,
      type: body.type ?? a.type,
      title: body.title ?? a.title,
      surah: surah,
      ayahFrom: ayahFrom,
      ayahTo: ayahTo,
      grade: body.grade ?? a.grade,
      notes: body.notes ?? a.notes,
      sharedWithParent: body.sharedWithParent ?? a.sharedWithParent,
      scores: body.scores == null ? a.scores : _scores(a.id, body.scores!),
      updatedAt: db.clock(),
    );
  });

  /// Assessments of students outside the tutor's classes are 404.
  Assessment _visible(String id) {
    final a = db.assessments[id];
    if (a == null || !db.studentIdsOf(MockDb.tutorId).contains(a.studentId)) {
      throw const NotFoundFailure();
    }
    return a;
  }

  void _validate({
    required int? surah,
    required int? ayahFrom,
    required int? ayahTo,
    required List<AssessmentScoreInput>? scores,
  }) {
    if (surah != null && (surah < 1 || surah > 114)) {
      throw validationFailure('surah must be 1–114');
    }
    if (ayahFrom != null && surah == null) {
      throw validationFailure('ayahFrom needs surah');
    }
    if (ayahTo != null && ayahFrom == null) {
      throw validationFailure('ayahTo needs ayahFrom');
    }
    if (ayahFrom != null && ayahTo != null && ayahTo < ayahFrom) {
      throw validationFailure('ayahTo must be ≥ ayahFrom');
    }
    for (final s in scores ?? const <AssessmentScoreInput>[]) {
      if (s.score < 1 || s.score > 5) {
        throw validationFailure('score must be 1–5');
      }
    }
    final criteria = scores?.map((s) => s.criterion).toList() ?? const [];
    if (criteria.toSet().length != criteria.length) {
      throw validationFailure('each criterion may appear once');
    }
  }

  List<AssessmentScore> _scores(
    String assessmentId,
    List<AssessmentScoreInput> input,
  ) => [
    for (final s in input)
      AssessmentScore(
        id: db.newId('score'),
        assessmentId: assessmentId,
        criterion: s.criterion,
        score: s.score,
      ),
  ];
}
