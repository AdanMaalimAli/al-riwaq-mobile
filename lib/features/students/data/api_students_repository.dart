import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';

class ApiStudentsRepository implements StudentsRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<StudentPage>> listStudents({
    String? q,
    String? courseId,
    String? classGroupId,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => StudentPage.fromJson(
      await _api.get(
        '/students',
        query: {
          'q': q,
          'courseId': courseId,
          'classGroupId': classGroupId,
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<StudentDetail>> getStudent(String studentId) => guard(
    () async => StudentDetail.fromJson(await _api.get('/students/$studentId')),
  );

  @override
  Future<Result<StudentProgressPage>> getStudentProgress(String studentId) =>
      guard(
        () async => StudentProgressPage.fromJson(
          await _api.get('/students/$studentId/progress'),
        ),
      );
}
