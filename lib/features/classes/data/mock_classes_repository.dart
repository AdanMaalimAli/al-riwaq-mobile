import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/classes/data/classes_repository.dart';

class MockClassesRepository extends MockRepository
    implements ClassesRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<ClassGroupPage>> listClasses({
    bool mine = false,
    bool? active,
    String? cursor,
    int limit = 20,
  }) => run(() {
    // The caller is a TUTOR: always only their own classes, whatever `mine`.
    final all =
        db
            .classGroupsOf(MockDb.tutorId)
            .where((g) => active == null || g.active == active)
            .toList()
          // As shown: by course, then group ("Hifz Juz 30 · Group A" …).
          ..sort((a, b) {
            final byCourse = a.course.title.compareTo(b.course.title);
            return byCourse != 0 ? byCourse : a.name.compareTo(b.name);
          });
    final page = paginate(all, cursor: cursor, limit: limit);
    return ClassGroupPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<ClassGroupDetail>> getClass(String classGroupId) => run(() {
    final g = db.classGroups[classGroupId];
    if (g == null || g.tutorId != MockDb.tutorId) {
      throw const NotFoundFailure();
    }
    return ClassGroupDetail(
      id: g.id,
      markazId: g.markazId,
      courseId: g.courseId,
      tutorId: g.tutorId,
      name: g.name,
      capacity: g.capacity,
      active: g.active,
      createdAt: g.createdAt,
      updatedAt: g.updatedAt,
      course: g.course,
      tutor: g.tutor,
      studentCount: g.studentCount,
      scheduleRules: db.scheduleRules
          .where((r) => r.classGroupId == g.id && r.active)
          .toList(),
      enrollments: db.enrollmentsOf(g.id),
    );
  });
}
