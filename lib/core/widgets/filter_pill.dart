import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// One choice of a filter row: emerald when selected.
class FilterPill extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ChoiceChip(
    label: Text(label),
    selected: selected,
    onSelected: (_) => onTap(),
    showCheckmark: false,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    backgroundColor: AppColors.surface,
    selectedColor: AppColors.emerald,
    labelStyle: TextStyle(
      color: selected ? AppColors.goldLight : AppColors.text,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
    shape: StadiumBorder(
      side: BorderSide(color: selected ? AppColors.emerald : AppColors.border),
    ),
  );
}
