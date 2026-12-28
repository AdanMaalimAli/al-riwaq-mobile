import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/load_more.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The body of a pushed screen: skeleton rows, the error with a retry, or
/// [builder] with the data.
class AsyncBody<T> extends StatelessWidget {
  const new({
    required this.value,
    required this.loadingLabel,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final AsyncValue<T> value;

  /// Read out by screen readers while loading.
  final String loadingLabel;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  @override
  Widget build(BuildContext context) => value.when(
    data: builder,
    error: (error, _) => ErrorRetryView(error: error, onRetry: onRetry),
    loading: () => Semantics(
      label: loadingLabel,
      container: true,
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < 5; i++) ...[
            const SkeletonBox(height: 72, radius: 14),
            const SizedBox(height: 10),
          ],
        ],
      ),
    ),
  );
}

/// A pull-to-refresh list of cards that loads its next page when the end is
/// reached; [empty] when there are none.
class PagedListView extends StatelessWidget {
  const new({
    required this.itemCount,
    required this.itemBuilder,
    required this.empty,
    required this.onRefresh,
    this.hasMore = false,
    this.loadMoreFailed = false,
    this.loadMoreFailedText = '',
    this.onLoadMore,
    super.key,
  });

  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final Widget empty;
  final RefreshCallback onRefresh;
  final bool hasMore;
  final bool loadMoreFailed;
  final String loadMoreFailedText;
  final VoidCallback? onLoadMore;

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    color: Theme.of(context).colorScheme.primary,
    onRefresh: onRefresh,
    child: ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: itemCount == 0 ? 1 : itemCount + (hasMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        if (itemCount == 0) return empty;
        if (i < itemCount) {
          return EaseIn(index: i, child: itemBuilder(context, i));
        }
        return LoadMore(
          failed: loadMoreFailed,
          failedText: loadMoreFailedText,
          onLoad: onLoadMore ?? () {},
        );
      },
    ),
  );
}

/// An app bar title that wraps instead of being cut off.
class WrappingTitle extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, softWrap: true, overflow: TextOverflow.visible);
}
