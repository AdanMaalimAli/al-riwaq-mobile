import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/assessments/data/mock_assessments_repository.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';

/// The mock, where saving can be made to fail: [offline] fails it with
/// [NetworkFailure], [failure] with anything else.
class ControlledAssessments extends MockAssessmentsRepository {
  new(super.db) : super(latency: Duration.zero);

  bool offline = false;
  Failure? failure;

  /// Saves that reached the mock.
  final creates = <AssessmentCreate>[];
  final patches = <Map<String, dynamic>>[];

  Failure? get _failure => offline ? const NetworkFailure() : failure;

  @override
  Future<Result<Assessment>> createAssessment(
    AssessmentCreate body, {
    String? idempotencyKey,
  }) async {
    if (_failure case final f?) return Err(f);
    creates.add(body);
    return await super.createAssessment(body, idempotencyKey: idempotencyKey);
  }

  @override
  Future<Result<Assessment>> updateAssessment(
    String assessmentId,
    AssessmentUpdate body, {
    Set<AssessmentField> clear = const {},
  }) async {
    if (_failure case final f?) return Err(f);
    patches.add(AssessmentPatch(body, clear: clear).toJson());
    return await super.updateAssessment(assessmentId, body, clear: clear);
  }
}
