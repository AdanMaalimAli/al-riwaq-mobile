import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/app_overrides.dart';
import 'helpers/pump_app.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) =>
      tester.pumpFullApp(mockOverrides(MockDb.seed(now: mondayNow)));

  testWidgets('opens on Home with five tabs, tapping a tab switches screen', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Ustadh Ahmed'), findsOneWidget);

    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();

    expect(find.text('Today · Monday 14 Dec'), findsOneWidget);
  });

  testWidgets('debug switch on More translates to Arabic, layout stays LTR', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(findText('المزيد'), findsWidgets);
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.ltr,
    );
    // Tabs keep their English order: Home on the left, More on the right.
    expect(
      tester.getCenter(findText('الرئيسية')).dx,
      lessThan(tester.getCenter(findText('المزيد').last).dx),
    );

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(find.text('More'), findsWidgets);
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.ltr,
    );
  });
}
