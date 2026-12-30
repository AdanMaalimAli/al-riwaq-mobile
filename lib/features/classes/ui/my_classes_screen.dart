import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/classes/providers/my_classes.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The class groups the user teaches.
class MyClassesScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: DetailAppBar(title: l10n.moreMyClasses),
      body: AsyncBody(
        value: ref.watch(myClassesProvider),
        loadingLabel: l10n.classesLoading,
        onRetry: () => ref.invalidate(myClassesProvider),
        builder: (groups) => PagedListView(
          itemCount: groups.length,
          onRefresh: () async {
            ref.invalidate(myClassesProvider);
            try {
              await ref.read(myClassesProvider.future);
            } on Object {
              // Shown by the error state.
            }
          },
          empty: EmptyState(
            icon: Icons.menu_book_outlined,
            label: l10n.classesEmpty,
          ),
          itemBuilder: (context, i) {
            final group = groups[i];
            return Pressable(
              child: Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  key: Key('class-${group.id}'),
                  leading: const IconBadge(
                    icon: Icons.menu_book_outlined,
                    size: 40,
                  ),
                  title: Text(
                    group.displayName,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(l10n.studentCount(group.studentCount)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(AppRoutes.classGroup(group.id)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
