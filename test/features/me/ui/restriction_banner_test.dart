import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/features/me/ui/restriction_banner.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/pump_app.dart';

void main() {
  Future<void> pump(
    WidgetTester tester,
    MarkazRestriction? restriction, {
    Locale? locale,
  }) async {
    tester.usePhoneSize();
    final db = MockDb.seed(now: mondayNow)..restriction = restriction;
    await tester.pumpFullApp(mockOverrides(db), locale: locale);
  }

  testWidgets('shows nothing without a restriction', (tester) async {
    await pump(tester, null);
    expect(tester.getSize(find.byType(RestrictionBanner)).height, 0);
  });

  for (final (restriction, text) in [
    (MarkazRestriction.markazPending, 'This Markaz is waiting for approval.'),
    (MarkazRestriction.markazSuspended, 'This Markaz is suspended.'),
    (
      MarkazRestriction.subscriptionPastDue,
      'The subscription is overdue. You can view everything, but not make '
          'changes.',
    ),
  ]) {
    testWidgets('says why: $restriction', (tester) async {
      await pump(tester, restriction);
      expect(find.text(text), findsOneWidget);
    });
  }

  testWidgets('stays on every tab', (tester) async {
    await pump(tester, MarkazRestriction.subscriptionPastDue);
    await tester.tap(find.byIcon(Icons.people_outline).last);
    await tester.pumpAndSettle();
    expect(find.textContaining('overdue'), findsOneWidget);
  });

  testWidgets('is not cut off in Arabic', (tester) async {
    await pump(tester, MarkazRestriction.subscriptionPastDue, locale: ar);
    expect(findText('الاشتراك متأخر السداد'), findsNothing);
    expect(
      findText('الاشتراك متأخر السداد. يمكنك عرض كل شيء دون إجراء تغييرات.'),
      findsOneWidget,
    );
    expectNoTruncatedText(tester);
  });
}
