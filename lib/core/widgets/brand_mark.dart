import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The logo: arches inside each other (a riwaq is an arcade), in gold.
class BrandMark extends StatelessWidget {
  const new({this.size = 72, super.key});

  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.emerald,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: const CustomPaint(painter: _Arches()),
    ),
  );
}

class _Arches extends CustomPainter {
  const new();

  /// A pointed arch standing on [bottom], in units of the mark's size.
  static Path _arch(double left, double top, double bottom) {
    final right = 1 - left;
    final spring = top + (0.5 - left) * 1.05;
    return Path()
      ..moveTo(left, bottom)
      ..lineTo(left, spring)
      ..quadraticBezierTo(left, top + (spring - top) * 0.35, 0.5, top)
      ..quadraticBezierTo(right, top + (spring - top) * 0.35, right, spring)
      ..lineTo(right, bottom);
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width, size.height);
    final line = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.05
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas
      ..drawPath(_arch(0.24, 0.18, 0.78), line)
      ..drawPath(
        _arch(0.38, 0.4, 0.78)..close(),
        Paint()..color = AppColors.gold,
      );
  }

  @override
  bool shouldRepaint(_Arches oldDelegate) => false;
}
