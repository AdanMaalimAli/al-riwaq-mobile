import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Enrolled students: overlapping avatars and the count; tap for the list.
class StudentsCard extends StatelessWidget {
  const new({required this.students, super.key});

  final List<UserSummary> students;

  static const _shown = 5;
  static const _size = 36.0;
  static const _step = 30.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shown = students.take(_shown).toList();
    final more = students.length - shown.length;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: const Key('session-students'),
        onTap: students.isEmpty ? null : () => _showList(context),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.sessionStudents,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.studentCount(students.length),
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: _size + _step * (shown.length - 1).clamp(0, _shown),
                height: _size,
                child: Stack(
                  children: [
                    for (final (i, s) in shown.indexed)
                      PositionedDirectional(
                        start: i * _step,
                        child: DecoratedBox(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(2),
                            child: InitialsAvatar(
                              firstName: s.firstName,
                              lastName: s.lastName,
                              size: _size - 4,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (more > 0) ...[
                const SizedBox(width: 6),
                Text(
                  '+$more',
                  // A count, not prose: "+1" in Arabic too.
                  textDirection: TextDirection.ltr,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }

  void _showList(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (context) => SafeArea(
        child: ListView(
          key: const Key('session-students-sheet'),
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(
              context.l10n.sessionStudents,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            for (final s in students)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: InitialsAvatar(
                  firstName: s.firstName,
                  lastName: s.lastName,
                  size: 40,
                ),
                title: Text(
                  bidiText(
                    [s.firstName, s.lastName].whereType<String>().join(' '),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
