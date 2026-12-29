import 'package:al_riwaq/core/widgets/notch_tab_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<List<int>> pumpBar(
    WidgetTester tester, {
    TextDirection direction = TextDirection.ltr,
    bool still = false,
  }) async {
    final chosen = <int>[];
    var index = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: still),
          child: Directionality(
            textDirection: direction,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: StatefulBuilder(
                builder: (context, setState) => NotchTabBar(
                  selectedIndex: index,
                  onSelected: (i) {
                    chosen.add(i);
                    setState(() => index = i);
                  },
                  tabs: [
                    for (final label in ['A', 'B', 'C'])
                      (
                        icon: Icons.circle_outlined,
                        selectedIcon: Icons.circle,
                        label: label,
                        badge: null,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return chosen;
  }

  double x(WidgetTester tester, Finder f) => tester.getCenter(f).dx;
  final raised = find.byIcon(Icons.circle);

  testWidgets('the raised icon moves to the chosen tab', (tester) async {
    final chosen = await pumpBar(tester);
    expect(x(tester, raised), moreOrLessEquals(x(tester, find.text('A'))));

    await tester.tap(find.text('C'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    expect(x(tester, raised), isNot(x(tester, find.text('C'))));
    await tester.pumpAndSettle();
    expect(x(tester, raised), moreOrLessEquals(x(tester, find.text('C'))));
    // Above the icons that stay in the bar.
    expect(
      tester.getCenter(raised).dy,
      lessThan(tester.getCenter(find.byIcon(Icons.circle_outlined).first).dy),
    );

    await tester.tap(raised);
    expect(chosen, [2, 2], reason: 'The circle can be tapped as well');
  });

  testWidgets('jumps when the device asks for less motion', (tester) async {
    await pumpBar(tester, still: true);
    await tester.tap(find.text('C'));
    await tester.pump();
    await tester.pump();
    expect(x(tester, raised), moreOrLessEquals(x(tester, find.text('C'))));
  });

  testWidgets('tells screen readers which tab is selected', (tester) async {
    final handle = tester.ensureSemantics();
    await pumpBar(tester);
    expect(
      tester.getSemantics(find.text('A')),
      isSemantics(
        label: 'A',
        isButton: true,
        isSelected: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('mirrored layout: the dip is under the raised icon', (
    tester,
  ) async {
    await pumpBar(tester, direction: TextDirection.rtl);
    expect(x(tester, find.text('A')), greaterThan(x(tester, find.text('C'))));
    final center = tester.getCenter(raised);
    expect(center.dx, moreOrLessEquals(x(tester, find.text('A'))));
    expect(
      find.descendant(
        of: find.byType(NotchTabBar),
        matching: find.byType(CustomPaint),
      ),
      paints..something(
        (method, arguments) =>
            method == #drawCircle &&
            ((arguments.first as Offset).dx - center.dx).abs() < 0.01,
      ),
    );
  });
}
