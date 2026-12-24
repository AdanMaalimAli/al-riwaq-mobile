import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/load_more.dart';
import 'package:al_riwaq/core/widgets/option_grid.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/chats/providers/conversations_notifier.dart';
import 'package:al_riwaq/features/chats/ui/widgets/conversation_card.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Conversations with parents, students and class groups, latest first.
class ChatsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final chats = ref.watch(conversationsProvider);
    final notifier = ref.read(conversationsProvider.notifier);
    final filter = ref.watch(chatsFilterProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: Theme.of(context).colorScheme.primary,
          onRefresh: notifier.refresh,
          child: CustomScrollView(
            key: const Key('chats-content'),
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.chatsTitle,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      OptionGrid<ConversationSegment>(
                        columns: 3,
                        selected: filter.segment,
                        onSelect: ref
                            .read(chatsFilterProvider.notifier)
                            .selectSegment,
                        options: [
                          for (final s in ConversationSegment.values)
                            (
                              value: s,
                              label: switch (s) {
                                ConversationSegment.parents =>
                                  l10n.chatsParents,
                                ConversationSegment.students =>
                                  l10n.chatsStudents,
                                ConversationSegment.groups => l10n.chatsGroups,
                              },
                              key: Key('chats-${s.name}'),
                              semantics: null,
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const _Search(),
                    ],
                  ),
                ),
              ),
              ...chats.when(
                data: (state) => [
                  _padded(
                    state.rows.isEmpty && !state.hasMore
                        ? SliverToBoxAdapter(
                            child: filter.query.isEmpty
                                ? EmptyState(
                                    icon: Icons.chat_bubble_outline,
                                    label: l10n.chatsEmpty,
                                  )
                                : EmptyState(
                                    icon: Icons.search_off,
                                    label: l10n.chatsNoMatches,
                                  ),
                          )
                        : _list(context, state, notifier.loadMore),
                  ),
                ],
                loading: () => [
                  _padded(const SliverToBoxAdapter(child: _Skeleton())),
                ],
                error: (error, _) => [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorRetryView(
                      error: error,
                      onRetry: () => ref.invalidate(conversationsProvider),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _padded(Widget sliver) => SliverPadding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
    sliver: sliver,
  );

  static Widget _list(
    BuildContext context,
    ConversationsState state,
    VoidCallback onLoadMore,
  ) => SliverList.separated(
    itemCount: state.rows.length + (state.hasMore ? 1 : 0),
    separatorBuilder: (_, _) => const SizedBox(height: 10),
    itemBuilder: (context, i) {
      if (i == state.rows.length) {
        return LoadMore(
          failed: state.loadMoreFailed,
          failedText: context.l10n.chatsLoadMoreFailed,
          onLoad: onLoadMore,
        );
      }
      final row = state.rows[i];
      final id = row.conversation.id;
      return ConversationCard(
        key: Key(id),
        row: row,
        state: state,
        onTap: () => context.push(AppRoutes.conversation(id)),
      );
    },
  );
}

class _Search extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_Search> createState() => _SearchState();
}

class _SearchState extends ConsumerState<_Search> {
  late final _text = TextEditingController(
    text: ref.read(chatsFilterProvider).query,
  );

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final notifier = ref.read(chatsFilterProvider.notifier);
    return ValueListenableBuilder(
      valueListenable: _text,
      builder: (context, value, _) => TextField(
        key: const Key('chats-search'),
        controller: _text,
        onChanged: notifier.search,
        textInputAction: TextInputAction.search,
        // The API's limit for `q`.
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        decoration: InputDecoration(
          hintText: l10n.chatsSearchHint,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: value.text.isEmpty
              ? null
              : IconButton(
                  key: const Key('chats-search-clear'),
                  tooltip: l10n.studentsSearchClear,
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    _text.clear();
                    notifier.clearSearch();
                  },
                ),
        ),
      ),
    );
  }
}

class _Skeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.chatsLoading,
    container: true,
    child: Column(
      key: const Key('chats-skeleton'),
      children: [
        for (var i = 0; i < 5; i++) ...[
          const SkeletonBox(height: 68, radius: 14),
          const SizedBox(height: 10),
        ],
      ],
    ),
  );
}
