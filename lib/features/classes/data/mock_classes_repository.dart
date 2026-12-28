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
    // A TUTOR gets only their own classes, whatever `mine`.
    final all =
        (mine || !db.isOwner
                ? db.classGroupsOf(MockDb.tutorId)
                : db.classGroups.values)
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
    if (g == null || (!db.isOwner && g.tutorId != MockDb.tutorId)) {
      throw const NotFoundFailure();
    }
    return db.classGroupDetail(g.id);
  });
}
