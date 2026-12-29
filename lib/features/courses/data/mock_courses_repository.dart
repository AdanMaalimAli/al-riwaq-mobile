import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/courses/data/courses_repository.dart';

class MockCoursesRepository extends MockRepository
    implements CoursesRepository {
  const new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<CoursePage>> listCourses({
    bool? active,
    String? cursor,
    int limit = 20,
  }) => run(() {
    final all =
        _visible.where((c) => active == null || c.active == active).toList()
          ..sort((a, b) => a.title.compareTo(b.title));
    final page = paginate(all, cursor: cursor, limit: limit);
    return CoursePage(
      items: [for (final c in page.items) _course(c)],
      nextCursor: page.nextCursor,
    );
  });

  @override
  Future<Result<CourseDetail>> getCourse(String courseId) =>
      run(() => _find(courseId));

  @override
  Future<Result<CourseDetail>> createCourse(
    CourseCreate body, {
    required String idempotencyKey,
  }) => run(() {
    _checkOwner();
    if (db.idempotencyKeys[idempotencyKey] case final id?) return _find(id);
    _checkLimit();
    final now = db.clock();
    final course = CourseDetail(
      id: db.newId('course'),
      markazId: db.activeMarkazId,
      title: _title(body.title),
      category: body.category,
      level: body.level,
      description: body.description,
      coverUrl: null,
      capacity: body.capacity,
      active: true,
      createdAt: now,
      updatedAt: now,
      lessons: const [],
    );
    db.idempotencyKeys[idempotencyKey] = course.id;
    db.saveCourse(course);
    return course;
  });

  @override
  Future<Result<CourseDetail>> updateCourse(
    String courseId,
    CourseUpdate body, {
    Set<CourseField> clear = const {},
  }) => run(() {
    _checkOwner();
    final before = _find(courseId);
    if (body.active == true && !before.active) _checkLimit();
    T? value<T>(CourseField field, T? sent, T? old) =>
        clear.contains(field) ? null : sent ?? old;
    final course = before.copyWith(
      title: body.title == null ? before.title : _title(body.title!),
      category: body.category ?? before.category,
      level: value(CourseField.level, body.level, before.level),
      description: value(
        CourseField.description,
        body.description,
        before.description,
      ),
      capacity: value(CourseField.capacity, body.capacity, before.capacity),
      active: body.active ?? before.active,
      updatedAt: db.clock(),
    );
    db.saveCourse(course);
    return course;
  });

  /// Every course for an owner; for a tutor those of their classes.
  Iterable<CourseDetail> get _visible {
    if (db.isOwner) return db.courseDetails.values;
    final own = {for (final g in db.classGroupsOf(MockDb.tutorId)) g.courseId};
    return db.courseDetails.values.where((c) => own.contains(c.id));
  }

  CourseDetail _find(String id) =>
      _visible.where((c) => c.id == id).firstOrNull ??
      (throw const NotFoundFailure());

  void _checkOwner() {
    if (!db.isOwner) throw const ForbiddenFailure();
  }

  /// Before one more becomes active.
  void _checkLimit() {
    final active = db.courseDetails.values.where((c) => c.active).length;
    if (active >= MockDb.maxCourses) {
      throw const ServerFailure(code: 'PLAN_LIMIT_REACHED', statusCode: 409);
    }
  }

  static String _title(String text) {
    final title = text.trim();
    if (title.isEmpty || title.length > 100) {
      throw validationFailure('title must be 1 to 100 characters');
    }
    return title;
  }

  static Course _course(CourseDetail c) => Course(
    id: c.id,
    markazId: c.markazId,
    title: c.title,
    category: c.category,
    level: c.level,
    description: c.description,
    coverUrl: c.coverUrl,
    capacity: c.capacity,
    active: c.active,
    createdAt: c.createdAt,
    updatedAt: c.updatedAt,
  );
}
