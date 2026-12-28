import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// A number with its icon and label, for a dashboard.
class StatTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.value,
    required this.label,
    this.highlighted = false,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final int value;
  final String label;

  /// Gold instead of green: something is waiting to be done.
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final number = NumberFormat.decimalPattern(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Pressable(
      enabled: onTap != null,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconBadge(icon: icon, highlighted: highlighted),
                  const SizedBox(height: 12),
                  Text(
                    number.format(value),
                    style: TextStyle(
                      color: highlighted ? AppColors.goldDark : AppColors.text,
                      fontSize: 24,
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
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

/// An icon on a soft green or gold square.
class IconBadge extends StatelessWidget {
  const new({
    required this.icon,
    this.highlighted = false,
    this.size = 34,
    super.key,
  });

  final IconData icon;
  final bool highlighted;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: highlighted ? AppColors.goldLight : AppColors.successBg,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Icon(
      icon,
      size: size * 0.56,
      color: highlighted ? AppColors.goldDark : AppColors.emerald,
    ),
  );
}

/// Tiles side by side, all as tall as the tallest (labels wrap).
class StatRow extends StatelessWidget {
  const new({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(child: child),
        ],
      ],
    ),
  );
}
