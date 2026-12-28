import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';

class ApiAssessmentsRepository implements AssessmentsRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<AssessmentPage>> listAssessments({
    String? studentId,
    String? courseId,
    String? sessionId,
    AssessmentType? type,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => AssessmentPage.fromJson(
      await _api.get(
        '/assessments',
        query: {
          'studentId': studentId,
          'courseId': courseId,
          'sessionId': sessionId,
          'type': type?.name.toUpperCase(),
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<Assessment>> createAssessment(
    AssessmentCreate body, {
    String? idempotencyKey,
  }) => guard(
    () async => Assessment.fromJson(
      await _api.post(
        '/assessments',
        body: body.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  @override
  Future<Result<Assessment>> getAssessment(String assessmentId) => guard(
    () async =>
        Assessment.fromJson(await _api.get('/assessments/$assessmentId')),
  );

  @override
  Future<Result<Assessment>> updateAssessment(
    String assessmentId,
    AssessmentUpdate body, {
    Set<AssessmentField> clear = const {},
  }) => guard(
    () async => Assessment.fromJson(
      await _api.patch(
        '/assessments/$assessmentId',
        body: AssessmentPatch(body, clear: clear).toJson(),
      ),
    ),
  );
}
