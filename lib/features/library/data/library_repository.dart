import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/library/data/mock_library_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /library`, `GET /library/:id`.
abstract interface class LibraryRepository {
  /// Newest first.
  Future<Result<LibraryItemPage>> listItems({
    LibraryItemType? type,
    String? cursor,
    int limit = 20,
  });

  Future<Result<LibraryItem>> getItem(String itemId);
}

final libraryRepositoryProvider = Provider<LibraryRepository>(
  (ref) => MockLibraryRepository(ref.watch(mockDbProvider)),
);
