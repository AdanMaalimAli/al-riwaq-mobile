import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget app(Widget child, {bool still = false}) => MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Directionality(textDirection: TextDirection.ltr, child: child),
  );

  double opacity(WidgetTester tester) => tester
      .renderObject<RenderAnimatedOpacity>(find.byType(FadeTransition))
      .opacity
      .value;

  testWidgets('eases in once, and again on replay', (tester) async {
    Widget page(int replay) =>
        app(EaseIn(replay: replay, child: const Text('Hello')));
    await tester.pumpWidget(page(1));
    expect(opacity(tester), 0);
    await tester.pumpAndSettle();
    expect(opacity(tester), 1);
    await tester.pumpWidget(page(1));
    expect(opacity(tester), 1);
    await tester.pumpWidget(page(2));
    expect(opacity(tester), 0);
    await tester.pumpAndSettle();
    expect(opacity(tester), 1);
  });

  testWidgets('stays still when the device asks for less motion', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(const EaseIn(child: Text('Hello')), still: true),
    );
    expect(opacity(tester), 1);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('shrinks only while pressed', (tester) async {
    double scale() =>
        tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;
    await tester.pumpWidget(
      app(const Center(child: Pressable(child: Text('Card')))),
    );
    final finger = await tester.startGesture(
      tester.getCenter(find.byType(Pressable)),
    );
    await tester.pump();
    expect(scale(), lessThan(1));
    await finger.up();
    await tester.pumpAndSettle();
    expect(scale(), 1);
  });
}
