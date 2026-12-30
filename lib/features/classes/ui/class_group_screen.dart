import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/classes/providers/my_classes.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// One class group: its weekly times and its students.
class ClassGroupScreen extends ConsumerWidget {
  const new({required this.classGroupId, super.key});

  final String classGroupId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(classGroupProvider(classGroupId));
    return Scaffold(
      appBar: DetailAppBar(title: value.value?.group.displayName ?? ''),
      body: AsyncBody(
        value: value,
        loadingLabel: l10n.classesLoading,
        onRetry: () => ref.invalidate(classGroupProvider(classGroupId)),
        builder: (state) => _Content(state: state),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const new({required this.state});

  final ClassGroupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final times = MarkazTimeFormat(timezone: state.timezone, locale: locale);
    final dates = MarkazDateFormat(locale);
    final enrollments = state.group.enrollments;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
      children: [
        SectionHeading(l10n.classSchedule),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.slots.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(l10n.classNoSchedule),
                  ),
                for (final slot in state.slots)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            dates.weekdayName(slot.day),
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          times.range(slot.start, slot.end),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        SectionHeading(l10n.studentCount(enrollments.length)),
        if (enrollments.isNotEmpty)
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final (i, e) in enrollments.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  ListTile(
                    key: Key('class-student-${e.student.id}'),
                    leading: InitialsAvatar(
                      firstName: e.student.firstName,
                      lastName: e.student.lastName,
                      size: 40,
                    ),
                    title: Text(
                      bidiText(
                        [
                          e.student.firstName,
                          e.student.lastName,
                        ].nonNulls.join(' '),
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () =>
                        context.push(AppRoutes.studentProfile(e.student.id)),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
