import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/filter_pill.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/features/courses/providers/courses.dart';
import 'package:al_riwaq/features/courses/ui/course_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The owner's courses, active or archived.
class CoursesScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends ConsumerState<CoursesScreen> {
  bool _active = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: DetailAppBar(
        title: l10n.ownerCourses,
        actions: [
          IconButton(
            key: const Key('course-add'),
            tooltip: l10n.courseNew,
            icon: const Icon(Icons.add),
            onPressed: () => context.push(AppRoutes.newCourse),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Wrap(
              spacing: 8,
              children: [
                for (final active in [true, false])
                  FilterPill(
                    key: Key(active ? 'courses-active' : 'courses-archived'),
                    label: active ? l10n.coursesActive : l10n.coursesArchived,
                    selected: _active == active,
                    onTap: () => setState(() => _active = active),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncBody(
              value: ref.watch(coursesProvider),
              loadingLabel: l10n.coursesLoading,
              onRetry: () => ref.invalidate(coursesProvider),
              builder: (all) {
                final courses = [
                  for (final c in all)
                    if (c.active == _active) c,
                ];
                return PagedListView(
                  key: ValueKey(_active),
                  itemCount: courses.length,
                  onRefresh: () async {
                    ref.invalidate(coursesProvider);
                    try {
                      await ref.read(coursesProvider.future);
                    } on Object {
                      // Shown by the error state.
                    }
                  },
                  empty: EmptyState(
                    icon: Icons.menu_book_outlined,
                    label: _active
                        ? l10n.coursesEmpty
                        : l10n.coursesArchivedEmpty,
                  ),
                  itemBuilder: (context, i) => _CourseCard(courses[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  const new(this.course);

  final Course course;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final level = course.level;
    return Pressable(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          key: Key('course-${course.id}'),
          leading: IconBadge(
            icon: courseCategoryIcon(course.category),
            size: 40,
          ),
          title: Text(
            bidiText(course.title),
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            l10n.join([
              courseCategoryLabel(l10n, course.category),
              if (level != null) bidiText(level),
            ]),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push(AppRoutes.course(course.id)),
        ),
      ),
    );
  }
}
