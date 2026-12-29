import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';
import 'package:al_riwaq/features/home/providers/owner_home_notifier.dart';
import 'package:al_riwaq/features/students/providers/students_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// Every course of the Markaz by title, archived ones too.
class CoursesNotifier extends AsyncNotifier<List<Course>> {
  @override
  Future<List<Course>> build() async {
    final repo = ref.watch(coursesRepositoryProvider);
    final courses = await collectPages<Course>((cursor) async {
      final page = await repo.listCourses(cursor: cursor, limit: 100);
      return page.map((p) => (p.items, p.nextCursor));
    });
    return courses.getOrThrow();
  }

  /// Null when it worked, else the failure.
  Future<Failure?> create(CourseCreate body, {required String key}) async =>
      _saved(
        await ref
            .read(coursesRepositoryProvider)
            .createCourse(body, idempotencyKey: key),
      );

  /// As [create]; [clear] fields become empty.
  Future<Failure?> change(
    String courseId,
    CourseUpdate body, {
    Set<CourseField> clear = const {},
  }) async => _saved(
    await ref
        .read(coursesRepositoryProvider)
        .updateCourse(courseId, body, clear: clear),
  );

  Failure? _saved(Result<CourseDetail> result) {
    if (result case Err(:final failure)) return failure;
    if (!ref.mounted) return null;
    // Where course names and the number of courses show.
    ref
      ..invalidate(ownerHomeProvider)
      ..invalidate(studentCoursesProvider)
      ..invalidate(studentsProvider)
      ..invalidateSelf();
    return null;
  }
}

final AsyncNotifierProvider<CoursesNotifier, List<Course>> coursesProvider =
    AsyncNotifierProvider.autoDispose<CoursesNotifier, List<Course>>(
      CoursesNotifier.new,
    );

final FutureProviderFamily<CourseDetail, String> courseProvider = FutureProvider
    .autoDispose
    .family<CourseDetail, String>(
      (ref, id) async =>
          (await ref.watch(coursesRepositoryProvider).getCourse(id))
              .getOrThrow(),
    );
