import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/filter_pill.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/features/library/providers/library_notifier.dart';
import 'package:al_riwaq/features/library/ui/widgets/library_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Documents and recordings of the Markaz, all or by type.
class LibraryScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  LibraryItemType? _type;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = libraryProvider(_type);
    final notifier = ref.read(provider.notifier);
    return Scaffold(
      appBar: DetailAppBar(title: l10n.moreLibrary),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
            child: Wrap(
              spacing: 8,
              children: [
                for (final (type, label) in [
                  (null, l10n.studentsFilterAll),
                  (LibraryItemType.pdf, l10n.libraryPdf),
                  (LibraryItemType.audio, l10n.libraryAudio),
                ])
                  FilterPill(
                    key: Key('library-filter-${type?.name ?? 'all'}'),
                    label: label,
                    selected: _type == type,
                    onTap: () => setState(() => _type = type),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncBody(
              value: ref.watch(provider),
              loadingLabel: l10n.libraryLoading,
              onRetry: () => ref.invalidate(provider),
              builder: (state) => PagedListView(
                itemCount: state.items.length,
                itemBuilder: (context, i) => _ItemCard(item: state.items[i]),
                empty: EmptyState(
                  icon: Icons.local_library_outlined,
                  label: l10n.libraryEmpty,
                ),
                onRefresh: notifier.refresh,
                hasMore: state.nextCursor != null,
                loadMoreFailed: state.loadMoreFailed,
                loadMoreFailedText: l10n.libraryLoadMoreFailed,
                onLoadMore: notifier.loadMore,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  const new({required this.item});

  final LibraryItem item;

  @override
  Widget build(BuildContext context) => Pressable(
    child: Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        key: Key('library-${item.id}'),
        leading: IconBadge(
          icon: libraryIcon(item.type),
          highlighted: item.type == LibraryItemType.audio,
          size: 40,
        ),
        title: Text(
          bidiText(item.title),
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(libraryDetails(context.l10n, item)),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppRoutes.libraryItem(item.id)),
      ),
    ),
  );
}
