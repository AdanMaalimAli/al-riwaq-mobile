import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_notifier.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Initials, name (and note), and the P / A / L toggles. Long-press adds a
/// note.
class AttendanceStudentRow extends StatelessWidget {
  const new({
    required this.row,
    required this.enabled,
    required this.onMark,
    required this.onLongPress,
    super.key,
  });

  final AttendanceRow row;

  /// False: read-only (toggles show the mark but can't change it).
  final bool enabled;
  final ValueChanged<AttendanceStatus> onMark;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final id = row.studentId;
    return Semantics(
      onLongPressHint: enabled ? l10n.attendanceAddNote : null,
      child: InkWell(
        key: Key('attendance-row-$id'),
        onLongPress: enabled ? onLongPress : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              InitialsAvatar(
                firstName: row.student.firstName,
                lastName: row.student.lastName,
                size: 40,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bidiText(row.name),
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (row.note case final note?)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          bidiText(note),
                          key: Key('attendance-note-$id'),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              for (final (i, (status, letter, label, colors)) in [
                (
                  AttendanceStatus.present,
                  l10n.attendanceToggleP,
                  l10n.attendancePresent,
                  _presentColors,
                ),
                (
                  AttendanceStatus.absent,
                  l10n.attendanceToggleA,
                  l10n.attendanceAbsent,
                  _absentColors,
                ),
                (
                  AttendanceStatus.late,
                  l10n.attendanceToggleL,
                  l10n.attendanceLate,
                  _lateColors,
                ),
              ].indexed) ...[
                if (i > 0) const SizedBox(width: 6),
                _Toggle(
                  key: Key('attendance-$id-${status.name}'),
                  letter: letter,
                  label: label,
                  selected: row.status == status,
                  colors: colors,
                  onTap: enabled
                      ? () {
                          HapticFeedback.selectionClick().ignore();
                          onMark(status);
                        }
                      : null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Selected background, letter and border.
typedef _ToggleColors = (Color bg, Color fg, Color border);

const _ToggleColors _presentColors = (
  AppColors.successBg,
  AppColors.emerald,
  AppColors.success,
);
const _ToggleColors _absentColors = (
  AppColors.dangerBg,
  AppColors.dangerText,
  AppColors.danger,
);
const _ToggleColors _lateColors = (
  AppColors.goldTint,
  AppColors.goldDark,
  AppColors.gold,
);

/// A 44×44 one-letter toggle.
class _Toggle extends StatelessWidget {
  const new({
    required this.letter,
    required this.label,
    required this.selected,
    required this.colors,
    required this.onTap,
    super.key,
  });

  final String letter;
  final String label;
  final bool selected;
  final _ToggleColors colors;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = colors;
    return Semantics(
      button: true,
      selected: selected,
      enabled: onTap != null,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: ChoiceSurface(
        color: selected ? bg : AppColors.surface,
        border: selected ? border : AppColors.border,
        radius: 10,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: 44,
            child: Center(
              child: Text(
                letter,
                style: TextStyle(
                  color: selected ? fg : AppColors.textSecondary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
