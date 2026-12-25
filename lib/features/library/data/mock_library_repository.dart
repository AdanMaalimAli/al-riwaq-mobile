import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';

class MockLibraryRepository extends MockRepository
    implements LibraryRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<LibraryItemPage>> listItems({
    LibraryItemType? type,
    String? cursor,
    int limit = 20,
  }) => run(() {
    final all = [
      for (final i in db.library)
        if (type == null || i.type == type) i,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final page = paginate(all, cursor: cursor, limit: limit);
    return LibraryItemPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<LibraryItem>> getItem(String itemId) => run(
    () => db.library.firstWhere(
      (i) => i.id == itemId,
      orElse: () => throw const NotFoundFailure(),
    ),
  );
}
