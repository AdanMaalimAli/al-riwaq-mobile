import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/filter_pill.dart';
import 'package:al_riwaq/core/widgets/load_more.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_history_notifier.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_labels.dart';
import 'package:al_riwaq/features/hifz/ui/widgets/hifz_record_tile.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// A student's Hifz log by day, newest first, with a type filter.
class HifzHistoryScreen extends ConsumerStatefulWidget {
  const new({required this.studentId, super.key});

  final String studentId;

  @override
  ConsumerState<HifzHistoryScreen> createState() => _HifzHistoryScreenState();
}

class _HifzHistoryScreenState extends ConsumerState<HifzHistoryScreen> {
  /// Null: every type.
  HifzType? _type;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = hifzHistoryProvider((
      studentId: widget.studentId,
      type: _type,
    ));
    final history = ref.watch(provider);
    return Scaffold(
      appBar: DetailAppBar(
        title: l10n.hifzLog,
        actions: [
          if (history.value?.canAdd ?? false)
            IconButton(
              key: const Key('hifz-add'),
              tooltip: l10n.hifzAdd,
              icon: const Icon(Icons.add),
              onPressed: () =>
                  context.push(AppRoutes.newHifz(widget.studentId)),
            ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                for (final type in [null, ...HifzType.values]) ...[
                  if (type != null) const SizedBox(width: 8),
                  FilterPill(
                    key: Key('hifz-filter-${type?.name ?? 'all'}'),
                    label: type == null
                        ? l10n.studentsFilterAll
                        : hifzTypeShort(l10n, type),
                    selected: _type == type,
                    onTap: () => setState(() => _type = type),
                  ),
                ],
              ],
            ),
          ),
          Expanded(
            child: history.when(
              data: (state) => RefreshIndicator(
                color: Theme.of(context).colorScheme.primary,
                onRefresh: ref.read(provider.notifier).refresh,
                child: _list(state, ref.read(provider.notifier).loadMore),
              ),
              loading: () => Semantics(
                label: l10n.hifzLoading,
                container: true,
                child: ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                  children: const [
                    SkeletonBox(height: 120, radius: 14),
                    SizedBox(height: 16),
                    SkeletonBox(height: 120, radius: 14),
                    SizedBox(height: 16),
                    SkeletonBox(height: 120, radius: 14),
                  ],
                ),
              ),
              error: (error, _) => ErrorRetryView(
                error: error,
                onRetry: () => ref.invalidate(provider),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _list(HifzHistoryState state, VoidCallback onLoadMore) {
    final l10n = context.l10n;
    final dates = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final hasMore = state.nextCursor != null;
    const padding = EdgeInsets.fromLTRB(16, 18, 16, 24);
    if (state.days.isEmpty && !hasMore) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: padding,
        children: [
          EmptyState(icon: Icons.auto_stories_outlined, label: l10n.hifzEmpty),
        ],
      );
    }
    return ListView.separated(
      key: const Key('hifz-history'),
      physics: const AlwaysScrollableScrollPhysics(),
      padding: padding,
      itemCount: state.days.length + (hasMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (context, i) {
        if (i == state.days.length) {
          return LoadMore(
            failed: state.loadMoreFailed,
            failedText: l10n.hifzLoadMoreFailed,
            onLoad: onLoadMore,
          );
        }
        final day = state.days[i];
        final date = day.date.year == state.today.year
            ? dates.day(day.date)
            : dates.shortDate(day.date);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              day.date == state.today
                  ? l10n.join([l10n.hifzToday, date])
                  : date,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (final (i, r) in day.records.indexed) ...[
                    if (i > 0) const Divider(height: 1),
                    HifzRecordTile(record: r),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
