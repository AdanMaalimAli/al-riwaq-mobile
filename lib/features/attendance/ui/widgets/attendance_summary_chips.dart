import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Live counts: Present, Absent, Late, Not marked (and Excused, when any).
class AttendanceSummaryChips extends StatelessWidget {
  const new({required this.summary, super.key});

  final AttendanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _Chip(
          key: const Key('attendance-count-present'),
          label: l10n.attendanceCountPresent(summary.present),
          bg: AppColors.successBg,
          fg: AppColors.emerald,
        ),
        _Chip(
          key: const Key('attendance-count-absent'),
          label: l10n.attendanceCountAbsent(summary.absent),
          bg: AppColors.dangerBg,
          fg: AppColors.dangerText,
        ),
        _Chip(
          key: const Key('attendance-count-late'),
          label: l10n.attendanceCountLate(summary.late),
          bg: AppColors.goldTint,
          fg: AppColors.goldDark,
        ),
        _Chip(
          key: const Key('attendance-count-not-marked'),
          label: l10n.attendanceCountNotMarked(summary.notMarked),
          bg: AppColors.neutralBg,
          fg: AppColors.textSecondary,
        ),
        if (summary.excused > 0)
          _Chip(
            key: const Key('attendance-count-excused'),
            label: l10n.attendanceCountExcused(summary.excused),
            bg: AppColors.neutralBg,
            fg: AppColors.textSecondary,
          ),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const new({
    required this.label,
    required this.bg,
    required this.fg,
    super.key,
  });

  final String label;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}
