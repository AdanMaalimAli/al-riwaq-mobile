import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';

class ApiCoursesRepository implements CoursesRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<CoursePage>> listCourses({
    bool? active,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => CoursePage.fromJson(
      await _api.get(
        '/courses',
        query: {'active': active, 'cursor': cursor, 'limit': limit},
      ),
    ),
  );

  @override
  Future<Result<CourseDetail>> getCourse(String courseId) => guard(
    () async => CourseDetail.fromJson(await _api.get('/courses/$courseId')),
  );

  @override
  Future<Result<CourseDetail>> createCourse(
    CourseCreate body, {
    required String idempotencyKey,
  }) => guard(
    () async => CourseDetail.fromJson(
      await _api.post(
        '/courses',
        body: body.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  @override
  Future<Result<CourseDetail>> updateCourse(
    String courseId,
    CourseUpdate body, {
    Set<CourseField> clear = const {},
  }) => guard(
    () async => CourseDetail.fromJson(
      await _api.patch(
        '/courses/$courseId',
        body: {...body.toJson(), for (final field in clear) field.name: null},
      ),
    ),
  );
}
