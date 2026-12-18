import 'package:al_riwaq/features/schedule/schedule_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('ScheduleScreen', () {
    testWidgets('shows title and empty state in English', (tester) async {
      await tester.pumpLocalized(const ScheduleScreen());

      expect(find.widgetWithText(AppBar, 'Schedule'), findsOneWidget);
      expect(find.text('Your timetable will appear here'), findsOneWidget);
      expect(
        directionOf(tester, find.byType(ScheduleScreen)),
        TextDirection.ltr,
      );
    });

    testWidgets('shows Arabic text right to left', (tester) async {
      await tester.pumpLocalized(const ScheduleScreen(), locale: ar);

      expect(find.widgetWithText(AppBar, 'الجدول'), findsOneWidget);
      expect(find.text('سيظهر جدولك هنا'), findsOneWidget);
      expect(
        directionOf(tester, find.byType(ScheduleScreen)),
        TextDirection.rtl,
      );
    });
  });
}
