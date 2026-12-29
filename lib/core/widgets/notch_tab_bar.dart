import 'dart:ui' show lerpDouble;

import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// One tab of a [NotchTabBar]. `badge` wraps the icon, such as in a count.
typedef NotchTab = ({
  IconData icon,
  IconData selectedIcon,
  String label,
  Widget Function(Widget icon)? badge,
});

/// Bottom tabs where the active icon sits in an emerald circle above the bar
/// and the bar dips around it. Circle and dip slide to the tab chosen next.
class NotchTabBar extends StatelessWidget {
  const new({
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
    super.key,
  });

  final List<NotchTab> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _barHeight = 66.0;

  /// How far the circle stands out above the bar; clear beside it, so the
  /// page can show there.
  static const rise = 20.0;
  static const _radius = 26.0;
  static const double _height = rise + _barHeight;

  /// Middle of an icon in the bar, from the top of the widget.
  static const double _iconY = rise + 24;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final bottom = MediaQuery.viewPaddingOf(context).bottom;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: SizedBox(
        height: _height + bottom,
        child: LayoutBuilder(
          builder: (context, constraints) => TweenAnimationBuilder(
            tween: Tween<double>(end: selectedIndex.toDouble()),
            duration: still ? Duration.zero : const Duration(milliseconds: 320),
            curve: Curves.easeInOutCubic,
            builder: (context, position, _) {
              final tabWidth = constraints.maxWidth / tabs.length;
              final fromStart = (position + 0.5) * tabWidth;
              return CustomPaint(
                painter: _NotchPainter(
                  center: isRtl ? constraints.maxWidth - fromStart : fromStart,
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: bottom),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (i, tab) in tabs.indexed)
                        Expanded(
                          child: _Tab(
                            tab: tab,
                            selected: i == selectedIndex,
                            // 1 in the circle, 0 away from it.
                            lift: (1 - (position - i).abs()).clamp(0, 1),
                            onTap: () {
                              if (i != selectedIndex) {
                                HapticFeedback.selectionClick().ignore();
                              }
                              onSelected(i);
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const new({
    required this.tab,
    required this.selected,
    required this.lift,
    required this.onTap,
  });

  final NotchTab tab;
  final bool selected;
  final double lift;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const iconBox = 28.0;
    final icon = Icon(
      lift > 0.5 ? tab.selectedIcon : tab.icon,
      size: 24,
      color: Color.lerp(AppColors.textSecondary, AppColors.goldLight, lift),
    );
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              top:
                  lerpDouble(NotchTabBar._iconY, NotchTabBar._radius, lift)! -
                  iconBox / 2,
              height: iconBox,
              child: Center(child: tab.badge?.call(icon) ?? icon),
            ),
            Positioned(
              left: 2,
              right: 2,
              bottom: 8,
              // One line, smaller when it doesn't fit: two reach the icon.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  tab.label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    color: selected
                        ? AppColors.emerald
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The white bar with its dip, the line along its top, and the circle.
class _NotchPainter extends CustomPainter {
  const new({required this.center});

  /// Middle of the circle, from the left.
  final double center;

  @override
  void paint(Canvas canvas, Size size) {
    const top = NotchTabBar.rise;
    const radius = NotchTabBar._radius;
    // Leaves a gap of 6 around the circle.
    const depth = radius * 2 + 6;
    const half = 48.0;
    final edge = Path()
      ..moveTo(-half, top)
      ..lineTo(center - half, top)
      ..cubicTo(center - 30, top, center - 32, depth, center, depth)
      ..cubicTo(center + 32, depth, center + 30, top, center + half, top)
      ..lineTo(size.width + half, top);
    final bar = Path.from(edge)
      ..lineTo(size.width + half, size.height)
      ..lineTo(-half, size.height)
      ..close();
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawPath(bar, Paint()..color = AppColors.surface)
      ..drawPath(
        edge,
        Paint()
          ..color = AppColors.border
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      )
      ..drawCircle(
        Offset(center, radius),
        radius,
        Paint()..color = AppColors.emerald,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_NotchPainter old) => old.center != center;
}
