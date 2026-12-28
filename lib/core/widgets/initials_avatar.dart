import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Circle with up to two initials: emerald letters on soft green, or dark
/// green on gold when [onDark].
class InitialsAvatar extends StatelessWidget {
  const new({
    required this.firstName,
    required this.lastName,
    this.size = 44,
    this.onDark = false,
    super.key,
  });

  final String? firstName;
  final String? lastName;
  final double size;
  final bool onDark;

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
        decoration: BoxDecoration(
          color: onDark ? AppColors.gold : AppColors.successBg,
          shape: BoxShape.circle,
        ),
        child: Text(
          initials,
          style: TextStyle(
            color: onDark ? AppColors.deepGreen : AppColors.emerald,
            fontSize: size * 0.36,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
