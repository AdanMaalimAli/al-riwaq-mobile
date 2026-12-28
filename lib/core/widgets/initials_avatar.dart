import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Circle with up to two initials, in one of a few palette colours that stays
/// the same for a name; dark green on gold when [onDark].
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

  static const List<(Color, Color)> _colors = [
    (AppColors.successBg, AppColors.emerald),
    (AppColors.goldLight, AppColors.deepGreen),
    (AppColors.emerald, AppColors.goldLight),
    (AppColors.neutralBg, AppColors.goldDark),
  ];

  @override
  Widget build(BuildContext context) {
    final name = '$firstName$lastName'.codeUnits.fold(0, (a, b) => a + b);
    final (background, text) = onDark
        ? (AppColors.gold, AppColors.deepGreen)
        : _colors[name % _colors.length];
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Text(
          initials,
          style: TextStyle(
            color: text,
            fontSize: size * 0.36,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
