import 'package:material_ui/material_ui.dart';

/// Al-Riwaq palette — emerald and gold.
class AppColors {
  new _();

  static const emerald = Color(0xFF064E3B);
  static const emeraldLight = Color(0xFF075B46);
  static const deepGreen = Color(0xFF032F27);
  static const gold = Color(0xFFD6AD58);
  static const goldLight = Color(0xFFF3E5C3);

  /// Gold for text and numbers on light surfaces (5.4:1 on white).
  static const goldDark = Color(0xFF86641B);

  /// Highlighted row background (the next session).
  static const goldTint = Color(0xFFFBF6E9);

  static const background = Color(0xFFF7F5EF);
  static const surface = Color(0xFFFFFFFF);
  static const border = Color(0xFFE8E5DC);

  /// Neutral chip and skeleton fill; textSecondary on it is 4.8:1.
  static const neutralBg = Color(0xFFF0EEE8);

  static const text = Color(0xFF1B2924);
  static const textSecondary = Color(0xFF5F6B64);

  static const success = Color(0xFF16A06A);
  static const successBg = Color(0xFFE3F3EA);
  static const danger = Color(0xFFD8483A);
  static const dangerBg = Color(0xFFFBE5E2);

  /// Danger for small text on dangerBg (4.9:1; danger itself is 3.5:1).
  static const dangerText = Color(0xFFB23A2E);
}
