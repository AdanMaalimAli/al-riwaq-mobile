import 'package:al_riwaq/features/chats/chats_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('ChatsScreen', () {
    testWidgets('shows title and empty state in English', (tester) async {
      await tester.pumpLocalized(const ChatsScreen());

      expect(find.widgetWithText(AppBar, 'Chats'), findsOneWidget);
      expect(find.text('Conversations will appear here'), findsOneWidget);
      expect(directionOf(tester, find.byType(ChatsScreen)), TextDirection.ltr);
    });

    testWidgets('shows Arabic text, layout left to right', (tester) async {
      await tester.pumpLocalized(const ChatsScreen(), locale: ar);

      expect(
        find.descendant(
          of: find.byType(AppBar),
          matching: findText('المحادثات'),
        ),
        findsOneWidget,
      );
      expect(findText('ستظهر المحادثات هنا'), findsOneWidget);
      expect(directionOf(tester, find.byType(ChatsScreen)), TextDirection.ltr);
    });
  });
}
