import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Why a form couldn't be sent, above its button.
class ErrorNote extends StatelessWidget {
  const new(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.dangerBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.dangerText, fontSize: 14),
      ),
    ),
  );
}
