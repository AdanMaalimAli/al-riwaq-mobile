import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/app_overrides.dart';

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

    expect(find.text('Your timetable will appear here'), findsOneWidget);
  });

  testWidgets('debug switch on More flips the app to Arabic and RTL', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(SwitchListTile));
    await tester.pumpAndSettle();

    expect(find.text('المزيد'), findsWidgets);
    expect(
      Directionality.of(tester.element(find.byType(NavigationBar))),
      TextDirection.rtl,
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
