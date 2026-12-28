import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Initials, name, class and progress; opens the profile.
class StudentCard extends StatelessWidget {
  const new({required this.item, required this.onTap, super.key});

  final StudentListItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final student = item.student;
    final progress = item.progress;
    final juz = progress == null ? null : currentJuz(progress);
    final progressLine = switch ((progress, juz)) {
      (null, _) => l10n.studentNoProgress,
      (final p?, null) => l10n.studentPercentComplete(p.percent),
      (final p?, final juz?) => l10n.join([
        l10n.studentJuz(juz),
        l10n.studentPercent(p.percent),
      ]),
    };
    return Pressable(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: Key('student-${student.id}'),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                InitialsAvatar(
                  firstName: student.firstName,
                  lastName: student.lastName,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bidiText(
                          personName(student.firstName, student.lastName),
                        ),
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (item.classGroup case final group?) ...[
                        const SizedBox(height: 2),
                        Text(
                          group.displayName,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                      const SizedBox(height: 2),
                      Text(
                        progressLine,
                        style: const TextStyle(
                          color: AppColors.goldDark,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (progress case final p?) ...[
                        const SizedBox(height: 8),
                        AnimatedBar(value: p.percent / 100),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
