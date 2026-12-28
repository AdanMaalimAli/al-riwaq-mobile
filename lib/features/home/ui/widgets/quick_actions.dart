import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/core/widgets/section_title.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Shortcuts side by side. Only actions whose screens exist are
/// shown (Whiteboard comes later). A null callback shows
/// the action disabled: there is no class to act on.
class QuickActions extends StatelessWidget {
  const new({
    required this.onAttendance,
    required this.onAssess,
    required this.onParents,
    super.key,
  });

  final VoidCallback? onAttendance;
  final VoidCallback? onAssess;
  final VoidCallback? onParents;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.homeQuickActions),
        const SizedBox(height: 4),
        StatRow(
          children: [
            _Action(
              icon: Icons.fact_check_outlined,
              label: l10n.quickAttendance,
              onTap: onAttendance,
            ),
            _Action(
              icon: Icons.grading_outlined,
              label: l10n.quickAssess,
              onTap: onAssess,
            ),
            _Action(
              icon: Icons.forum_outlined,
              label: l10n.quickParents,
              onTap: onParents,
            ),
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
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Pressable(
        enabled: enabled,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Column(
                children: [
                  IconBadge(icon: icon, size: 40),
                  const SizedBox(height: 8),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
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
