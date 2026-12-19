import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Circle with up to two initials: emerald with gold-light letters.
class InitialsAvatar extends StatelessWidget {
  const new({
    required this.firstName,
    required this.lastName,
    this.size = 44,
    super.key,
  });

  final String? firstName;
  final String? lastName;
  final double size;

  String get initials => [firstName, lastName]
      .whereType<String>()
      .where((n) => n.trim().isNotEmpty)
      .map((n) => n.trim().characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          color: AppColors.emerald,
          shape: BoxShape.circle,
        ),
        child: Text(
          initials,
          style: TextStyle(
            color: AppColors.goldLight,
            fontSize: size * 0.36,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
