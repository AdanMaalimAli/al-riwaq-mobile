import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/assessments/data/mock_assessments_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET/POST /assessments`, `GET/PATCH /assessments/:id`.
abstract interface class AssessmentsRepository {
  /// Newest first.
  Future<Result<AssessmentPage>> listAssessments({
    String? studentId,
    String? courseId,
    String? sessionId,
    AssessmentType? type,
    String? cursor,
    int limit = 20,
  });

  /// [idempotencyKey]: send the same key when retrying the same create, so
  /// a retry after a timeout doesn't record it twice.
  Future<Result<Assessment>> createAssessment(
    AssessmentCreate body, {
    String? idempotencyKey,
  });

  Future<Result<Assessment>> getAssessment(String assessmentId);

  /// Changes the non-null fields of [body]; `scores` replaces the whole set.
  Future<Result<Assessment>> updateAssessment(
    String assessmentId,
    AssessmentUpdate body,
  );
}

final assessmentsRepositoryProvider = Provider<AssessmentsRepository>(
  (ref) => MockAssessmentsRepository(ref.watch(mockDbProvider)),
);
