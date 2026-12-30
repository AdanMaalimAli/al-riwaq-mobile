import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A full-width notice under the top bar: offline, read-only, not synced.
class StatusBanner extends StatelessWidget {
  const new({required this.icon, required this.text, super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    liveRegion: true,
    child: Container(
      width: double.infinity,
      color: AppColors.goldTint,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.goldDark),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              // 5:1 on the tint.
              style: const TextStyle(
                color: AppColors.goldDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
