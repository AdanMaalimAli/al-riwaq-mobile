import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/classes/data/mock_classes_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /classes`, `GET /classes/:id`.
abstract interface class ClassesRepository {
  Future<Result<ClassGroupPage>> listClasses({
    bool mine = false,
    bool? active,
    String? cursor,
    int limit = 20,
  });

  Future<Result<ClassGroupDetail>> getClass(String classGroupId);
}

final classesRepositoryProvider = Provider<ClassesRepository>(
  (ref) => MockClassesRepository(ref.watch(mockDbProvider)),
);
