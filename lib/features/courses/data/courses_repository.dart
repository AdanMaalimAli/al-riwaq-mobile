import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/courses/data/mock_courses_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Fields of a course that can be emptied.
enum CourseField { level, description, capacity }

/// `GET/POST /courses`, `GET/PATCH /courses/:id`. Writing is for owners.
abstract interface class CoursesRepository {
  /// By title. [active] null: archived ones too.
  Future<Result<CoursePage>> listCourses({
    bool? active,
    String? cursor,
    int limit = 20,
  });

  Future<Result<CourseDetail>> getCourse(String courseId);

  /// [idempotencyKey]: send the same key when retrying the same create.
  Future<Result<CourseDetail>> createCourse(
    CourseCreate body, {
    required String idempotencyKey,
  });

  /// Changes the non-null fields of [body] and sets the [clear] ones to null.
  /// `active: false` archives the course.
  Future<Result<CourseDetail>> updateCourse(
    String courseId,
    CourseUpdate body, {
    Set<CourseField> clear = const {},
  });
}

final coursesRepositoryProvider = Provider<CoursesRepository>(
  (ref) => MockCoursesRepository(ref.watch(mockDbProvider)),
);
