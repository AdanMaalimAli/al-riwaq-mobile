import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/features/library/providers/library_notifier.dart';
import 'package:al_riwaq/features/library/ui/widgets/library_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// One library item. A placeholder until files are stored (Cloudflare R2):
/// then the PDF viewer or audio player goes where the empty state is.
class LibraryItemScreen extends ConsumerWidget {
  const new({required this.itemId, super.key});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(libraryItemProvider(itemId));
    return Scaffold(
      appBar: DetailAppBar(title: bidiText(value.value?.title ?? '')),
      body: AsyncBody(
        value: value,
        loadingLabel: l10n.libraryLoading,
        onRetry: () => ref.invalidate(libraryItemProvider(itemId)),
        builder: (item) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              libraryDetails(l10n, item),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
            if (item.description case final description?) ...[
              const SizedBox(height: 8),
              Text(
                bidiText(description),
                style: const TextStyle(color: AppColors.text, fontSize: 15),
              ),
            ],
            const SizedBox(height: 16),
            EmptyState(
              key: const Key('library-viewer'),
              icon: libraryIcon(item.type),
              label: l10n.libraryViewerSoon,
            ),
          ],
        ),
      ),
    );
  }
}
