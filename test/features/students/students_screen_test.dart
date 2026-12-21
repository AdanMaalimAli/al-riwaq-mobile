import 'package:al_riwaq/features/students/students_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('StudentsScreen', () {
    testWidgets('shows title and empty state in English', (tester) async {
      await tester.pumpLocalized(const StudentsScreen());

      expect(find.widgetWithText(AppBar, 'My students'), findsOneWidget);
      expect(
        find.text('Students in your classes will appear here'),
        findsOneWidget,
      );
      expect(
        directionOf(tester, find.byType(StudentsScreen)),
        TextDirection.ltr,
      );
    });

    testWidgets('shows Arabic text, layout left to right', (tester) async {
      await tester.pumpLocalized(const StudentsScreen(), locale: ar);

      expect(
        find.descendant(of: find.byType(AppBar), matching: findText('طلابي')),
        findsOneWidget,
      );
      expect(findText('سيظهر طلاب حصصك هنا'), findsOneWidget);
      expect(
        directionOf(tester, find.byType(StudentsScreen)),
        TextDirection.ltr,
      );
    });
  });
}
