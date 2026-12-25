import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/library/data/library_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

class LibraryState {
  const new({
    required this.items,
    required this.nextCursor,
    this.loadMoreFailed = false,
  });

  final List<LibraryItem> items;
  final String? nextCursor;
  final bool loadMoreFailed;
}

/// Library items of one type, or (null) all.
class LibraryNotifier extends AsyncNotifier<LibraryState> {
  new(this.type);

  final LibraryItemType? type;

  /// Counts builds, so a page that arrives after a refresh is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  @override
  Future<LibraryState> build() async {
    _generation++;
    _loadingMore = false;
    final repo = ref.watch(libraryRepositoryProvider);
    final page = (await repo.listItems(type: type)).getOrThrow();
    return LibraryState(items: page.items, nextCursor: page.nextCursor);
  }

  /// Appends the next page, if there is one and it isn't already loading.
  Future<void> loadMore() async {
    final current = state.value;
    if (current?.nextCursor == null || state.isLoading || _loadingMore) return;
    _loadingMore = true;
    final generation = _generation;
    final result = await ref
        .read(libraryRepositoryProvider)
        .listItems(type: type, cursor: current!.nextCursor);
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    state = AsyncData(switch (result) {
      Ok(value: final page) => LibraryState(
        items: [...current.items, ...page.items],
        nextCursor: page.nextCursor,
      ),
      Err() => LibraryState(
        items: current.items,
        nextCursor: current.nextCursor,
        loadMoreFailed: true,
      ),
    });
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final AsyncNotifierProviderFamily<
  LibraryNotifier,
  LibraryState,
  LibraryItemType?
>
libraryProvider = AsyncNotifierProvider.autoDispose
    .family<LibraryNotifier, LibraryState, LibraryItemType?>(
      LibraryNotifier.new,
    );

final FutureProviderFamily<LibraryItem, String> libraryItemProvider =
    FutureProvider.autoDispose.family<LibraryItem, String>((ref, id) async {
      final repo = ref.watch(libraryRepositoryProvider);
      return (await repo.getItem(id)).getOrThrow();
    });
