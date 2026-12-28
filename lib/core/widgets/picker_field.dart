import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Looks like an input; tapping it opens a picker.
class PickerField extends StatelessWidget {
  const new({
    required this.value,
    required this.placeholder,
    required this.onTap,
    this.icon,
    super.key,
  });

  /// Null shows [placeholder].
  final String? value;
  final String placeholder;
  final IconData? icon;

  /// Null: read-only.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: onTap != null,
    child: Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              if (icon case final icon?) ...[
                Icon(icon, size: 22, color: AppColors.emerald),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  value ?? placeholder,
                  style: TextStyle(
                    color: value == null
                        ? AppColors.textSecondary
                        : AppColors.text,
                    fontSize: 15,
                  ),
                ),
              ),
              if (onTap != null)
                const Icon(Icons.expand_more, color: AppColors.textSecondary),
            ],
          ),
        ),
      ),
    ),
  );
}
