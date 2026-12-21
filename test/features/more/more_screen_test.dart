import 'package:al_riwaq/features/more/more_screen.dart';
import 'package:al_riwaq/l10n/debug_locale.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('MoreScreen', () {
    testWidgets('shows title and empty state in English', (tester) async {
      await tester.pumpLocalized(const MoreScreen());

      expect(find.widgetWithText(AppBar, 'More'), findsOneWidget);
      expect(find.text('Profile, library and settings'), findsOneWidget);
      expect(directionOf(tester, find.byType(MoreScreen)), TextDirection.ltr);
    });

    testWidgets('shows Arabic text, layout left to right', (tester) async {
      await tester.pumpLocalized(const MoreScreen(), locale: ar);

      expect(
        find.descendant(of: find.byType(AppBar), matching: findText('المزيد')),
        findsOneWidget,
      );
      expect(findText('الملف الشخصي والمكتبة والإعدادات'), findsOneWidget);
      expect(directionOf(tester, find.byType(MoreScreen)), TextDirection.ltr);
    });

    testWidgets('debug switch sets and clears the Arabic override', (
      tester,
    ) async {
      await tester.pumpLocalized(const MoreScreen());
      final container = ProviderScope.containerOf(
        tester.element(find.byType(MoreScreen)),
      );

      expect(find.text('Arabic'), findsOneWidget);
      expect(container.read(debugLocaleProvider), isNull);

      await tester.tap(find.byType(SwitchListTile));
      await tester.pump();
      expect(container.read(debugLocaleProvider), ar);

      await tester.tap(find.byType(SwitchListTile));
      await tester.pump();
      expect(container.read(debugLocaleProvider), en);
    });
  });
}
