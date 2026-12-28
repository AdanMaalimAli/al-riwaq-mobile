import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// One choice of an [OptionGrid].
typedef GridOption<T> = ({T value, String label, Key key, String? semantics});

/// Pick one of a few options, in equal cells at least 44 high; labels wrap.
class OptionGrid<T> extends StatelessWidget {
  const new({
    required this.options,
    required this.selected,
    required this.columns,
    required this.onSelect,
    this.onDark = false,
    super.key,
  });

  final List<GridOption<T>> options;
  final T? selected;
  final int columns;

  /// Null: read-only.
  final ValueChanged<T>? onSelect;

  /// On a dark green header: gold when selected.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var row = 0; row < options.length; row += columns) ...[
          if (row > 0) const SizedBox(height: 8),
          // Cells of a row share the height of the tallest.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = row; i < row + columns; i++) ...[
                  if (i > row) const SizedBox(width: 8),
                  Expanded(
                    child: i < options.length
                        ? _cell(options[i])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _cell(GridOption<T> option) {
    final isSelected = option.value == selected;
    final select = onSelect;
    final onTap = select == null
        ? null
        : () {
            HapticFeedback.selectionClick().ignore();
            select(option.value);
          };
    final (background, border, text) = switch ((isSelected, onDark)) {
      (true, false) => (
        AppColors.emerald,
        AppColors.emerald,
        AppColors.goldLight,
      ),
      (false, false) => (AppColors.surface, AppColors.border, AppColors.text),
      (true, true) => (AppColors.gold, AppColors.gold, AppColors.deepGreen),
      (false, true) => (AppColors.emerald, AppColors.emerald, Colors.white),
    };
    return Semantics(
      key: option.key,
      button: true,
      selected: isSelected,
      enabled: onTap != null,
      label: option.semantics ?? option.label,
      onTap: onTap,
      excludeSemantics: true,
      child: ChoiceSurface(
        color: background,
        border: border,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              child: Center(
                child: Text(
                  option.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: text,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
