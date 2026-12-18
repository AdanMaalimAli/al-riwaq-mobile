import 'package:al_riwaq/features/home/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('HomeScreen', () {
    testWidgets('shows title and empty state in English', (tester) async {
      await tester.pumpLocalized(const HomeScreen());

      expect(find.widgetWithText(AppBar, 'Assalamu alaikum'), findsOneWidget);
      expect(find.text("Today's classes will appear here"), findsOneWidget);
      expect(directionOf(tester, find.byType(HomeScreen)), TextDirection.ltr);
    });

    testWidgets('shows Arabic text right to left', (tester) async {
      await tester.pumpLocalized(const HomeScreen(), locale: ar);

      expect(find.widgetWithText(AppBar, 'السلام عليكم'), findsOneWidget);
      expect(find.text('ستظهر حصص اليوم هنا'), findsOneWidget);
      expect(directionOf(tester, find.byType(HomeScreen)), TextDirection.rtl);
    });
  });
}
