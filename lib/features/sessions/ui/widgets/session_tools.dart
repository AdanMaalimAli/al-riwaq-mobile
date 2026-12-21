import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Attendance (with its counts once taken), New assessment, and Whiteboard
/// (not built yet: disabled, "Coming soon"). Without [onNewAssessment]
/// (a viewer who can't manage the class), Attendance alone.
class SessionTools extends StatelessWidget {
  const new({
    required this.onAttendance,
    required this.onNewAssessment,
    this.attendanceNote,
    super.key,
  });

  final VoidCallback onAttendance;
  final VoidCallback? onNewAssessment;

  /// "Attended 10 of 12", under the Attendance label.
  final String? attendanceNote;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Tile(
          key: const Key('session-tool-attendance'),
          icon: Icons.fact_check_outlined,
          label: l10n.quickAttendance,
          onTap: onAttendance,
          note: attendanceNote,
        ),
        if (onNewAssessment case final onNewAssessment?) ...[
          const SizedBox(width: 10),
          _Tile(
            key: const Key('session-tool-assessment'),
            icon: Icons.grading_outlined,
            label: l10n.sessionNewAssessment,
            onTap: onNewAssessment,
          ),
          const SizedBox(width: 10),
          _Tile(
            key: const Key('session-tool-whiteboard'),
            icon: Icons.draw_outlined,
            label: l10n.sessionWhiteboard,
            note: l10n.comingSoon,
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    this.onTap,
    this.note,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// Shown under the label (e.g. "Coming soon").
  final String? note;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Expanded(
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 96),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Column(
                children: [
                  Icon(
                    icon,
                    color: enabled
                        ? AppColors.emerald
                        : AppColors.textSecondary,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: enabled ? AppColors.text : AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (note != null)
                    Text(
                      note!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
