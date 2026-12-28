import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum StatusChipStyle {
  /// Grey: finished.
  neutral,

  /// Emerald with gold-light text: needs attention now.
  primary,

  /// Outlined: upcoming.
  outlined,

  /// Green: live, present.
  success,

  /// Gold: runs out, needs a look.
  gold,

  /// Red: cancelled, absent.
  danger,
}

/// Small rounded status label. Colours pass WCAG AA for 12px text.
class StatusChip extends StatelessWidget {
  const new({required this.label, required this.style, super.key});

  final String label;
  final StatusChipStyle style;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, border) = switch (style) {
      StatusChipStyle.neutral => (
        AppColors.neutralBg,
        AppColors.textSecondary,
        null,
      ),
      StatusChipStyle.primary => (AppColors.emerald, AppColors.goldLight, null),
      StatusChipStyle.outlined => (
        AppColors.surface,
        AppColors.textSecondary,
        AppColors.border,
      ),
      StatusChipStyle.success => (AppColors.successBg, AppColors.emerald, null),
      StatusChipStyle.gold => (AppColors.goldLight, AppColors.deepGreen, null),
      StatusChipStyle.danger => (
        AppColors.dangerBg,
        AppColors.dangerText,
        null,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: border == null ? null : Border.all(color: border),
      ),
      child: Text(
        label,
        style: TextStyle(color: fg, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
