import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// One choice of a filter row: emerald when selected.
class FilterPill extends StatelessWidget {
  const new({
    required this.label,
    required this.selected,
    required this.onTap,
    this.onDark = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// On a dark green header: gold when selected.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final (background, text) = switch ((selected, onDark)) {
      (true, false) => (AppColors.emerald, AppColors.goldLight),
      (false, false) => (AppColors.surface, AppColors.text),
      (true, true) => (AppColors.gold, AppColors.deepGreen),
      (false, true) => (AppColors.emerald, Colors.white),
    };
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      backgroundColor: background,
      selectedColor: background,
      labelStyle: TextStyle(
        color: text,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      shape: StadiumBorder(
        side: BorderSide(
          color: selected || onDark ? background : AppColors.border,
        ),
      ),
    );
  }
}
