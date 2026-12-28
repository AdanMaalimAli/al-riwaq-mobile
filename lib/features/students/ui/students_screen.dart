import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/load_more.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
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
    final isOwner = ref.watch(meProvider).value?.role == MemberRole.owner;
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
                        isOwner ? l10n.homeStatStudents : l10n.studentsTitle,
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
          return LoadMore(
            failed: state.loadMoreFailed,
            failedText: context.l10n.studentsLoadMoreFailed,
            onLoad: onLoadMore,
          );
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
