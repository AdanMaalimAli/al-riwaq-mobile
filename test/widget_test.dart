import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    // Tests have no network: use the default font instead of fetching Inter.
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: AlRiwaqApp()));
    await tester.pumpAndSettle();
  }

  testWidgets('opens on Home with five tabs, tapping a tab switches screen', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.byType(NavigationDestination), findsNWidgets(5));
    expect(find.text('Assalamu alaikum'), findsOneWidget);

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
