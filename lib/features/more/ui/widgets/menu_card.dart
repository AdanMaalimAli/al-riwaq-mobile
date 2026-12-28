import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:material_ui/material_ui.dart';

/// Rows in one card, with lines between them.
class MenuCard extends StatelessWidget {
  const new({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const Divider(height: 1),
          child,
        ],
      ],
    ),
  );
}

/// An icon, a label and what is at the end: [badge] and an arrow, [note], or
/// a spinner while [busy].
class MenuRow extends StatelessWidget {
  const new({
    required this.icon,
    required this.label,
    this.onTap,
    this.color,
    this.badge,
    this.note,
    this.busy = false,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  /// Of an action rather than a screen (no arrow).
  final Color? color;
  final Widget? badge;
  final String? note;
  final bool busy;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 56),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (color == null)
              IconBadge(icon: icon, size: 36)
            else
              SizedBox(width: 36, child: Icon(icon, size: 22, color: color)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: color ?? AppColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (badge case final badge?) ...[const SizedBox(width: 8), badge],
            if (note case final note?) ...[
              const SizedBox(width: 8),
              Text(
                note,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
            if (busy)
              const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else if (onTap != null && color == null) ...[
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
            ],
          ],
        ),
      ),
    ),
  );
}
