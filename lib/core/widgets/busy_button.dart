import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:material_ui/material_ui.dart';

/// The main button of a form; shows a spinner while [busy].
class BusyButton extends StatelessWidget {
  const new({
    required this.label,
    required this.busy,
    required this.onPressed,
    super.key,
  });

  final String label;
  final bool busy;

  /// Null: something is still missing.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Pressable(
    enabled: !busy && onPressed != null,
    child: FilledButton(
      onPressed: busy ? null : onPressed,
      child: busy
          ? SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                semanticsLabel: label,
              ),
            )
          : Text(label, textAlign: TextAlign.center),
    ),
  );
}
