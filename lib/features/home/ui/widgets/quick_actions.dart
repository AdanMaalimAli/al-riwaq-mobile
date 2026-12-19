import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Shortcuts, laid out in four columns. Only actions whose screens exist are
/// shown (Assess comes with step 8, Whiteboard later). A null callback shows
/// the action disabled: there is no class to act on.
class QuickActions extends StatelessWidget {
  const new({required this.onAttendance, required this.onParents, super.key});

  final VoidCallback? onAttendance;
  final VoidCallback? onParents;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.homeQuickActions,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Action(
              icon: Icons.fact_check_outlined,
              label: l10n.quickAttendance,
              onTap: onAttendance,
            ),
            _Action(
              icon: Icons.forum_outlined,
              label: l10n.quickParents,
              onTap: onParents,
            ),
            // Keeps the four-column grid while two slots are empty.
            const Spacer(flex: 2),
          ],
        ),
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const new({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Expanded(
      child: Opacity(
        opacity: enabled ? 1 : 0.45,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(icon, color: AppColors.emerald),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: const TextStyle(color: AppColors.text, fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
