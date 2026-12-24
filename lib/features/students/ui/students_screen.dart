import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/students/providers/students_notifier.dart';
import 'package:al_riwaq/features/students/ui/widgets/student_card.dart';
import 'package:al_riwaq/features/students/ui/widgets/students_filters.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Students in the tutor's classes: search, course chips, paged list. The
/// search field stays in place while results load.
class StudentsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final students = ref.watch(studentsProvider);
    final notifier = ref.read(studentsProvider.notifier);
    final total = students.hasError ? null : students.value?.total;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: Theme.of(context).colorScheme.primary,
          onRefresh: notifier.refresh,
          child: CustomScrollView(
            key: const Key('students-content'),
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.studentsTitle,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        total == null ? '' : l10n.studentCount(total),
                        key: const Key('students-count'),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const StudentsFilters(),
                    ],
                  ),
                ),
              ),
              ...students.when(
                data: (state) => [
                  if (state.items.isEmpty)
                    _padded(
                      SliverToBoxAdapter(
                        child: ref.watch(studentsFilterProvider).isActive
                            ? EmptyState(
                                icon: Icons.search_off,
                                label: l10n.studentsNoMatches,
                              )
                            : EmptyState(
                                icon: Icons.people_outline,
                                label: l10n.studentsEmpty,
                              ),
                      ),
                    )
                  else
                    _padded(_list(context, state, notifier.loadMore)),
                ],
                loading: () => [
                  _padded(const SliverToBoxAdapter(child: _ListSkeleton())),
                ],
                error: (error, _) => [
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: ErrorRetryView(
                      error: error,
                      onRetry: () => ref
                        ..invalidate(studentCoursesProvider)
                        ..invalidate(studentsProvider),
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
    StudentsState state,
    VoidCallback onLoadMore,
  ) {
    final hasMore = state.nextCursor != null;
    return SliverList.separated(
      itemCount: state.items.length + (hasMore ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        if (i == state.items.length) {
          return _LoadMore(failed: state.loadMoreFailed, onLoad: onLoadMore);
        }
        final item = state.items[i];
        return StudentCard(
          item: item,
          onTap: () => context.push(AppRoutes.studentProfile(item.student.id)),
        );
      },
    );
  }
}

/// Last item while more pages exist. The list builds it only when it comes
/// near the screen, and that loads the next page.
class _LoadMore extends StatefulWidget {
  const new({required this.failed, required this.onLoad});

  final bool failed;
  final VoidCallback onLoad;

  @override
  State<_LoadMore> createState() => _LoadMoreState();
}

class _LoadMoreState extends State<_LoadMore> {
  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(_LoadMore oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Still on screen after a page arrived: load the next one.
    _load();
  }

  void _load() {
    if (widget.failed) return;
    // Providers can't change during a build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onLoad();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!widget.failed) {
      return const SkeletonBox(height: 88, radius: 14);
    }
    return Column(
      children: [
        Text(
          l10n.studentsLoadMoreFailed,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        TextButton(
          key: const Key('students-load-more-retry'),
          onPressed: widget.onLoad,
          style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
          child: Text(l10n.errorRetry),
        ),
      ],
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.studentsLoading,
      container: true,
      child: Column(
        key: const Key('students-skeleton'),
        children: [
          for (var i = 0; i < 5; i++) ...[
            const SkeletonBox(height: 88, radius: 14),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}
