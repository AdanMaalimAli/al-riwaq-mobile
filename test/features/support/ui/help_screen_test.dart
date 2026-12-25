import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/support/data/mock_support_repository.dart';
import 'package:al_riwaq/features/support/ui/contact_support_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  Finder key(String k) => find.byKey(Key(k));
  bool canSend(WidgetTester tester) =>
      tester.widget<FilledButton>(key('support-send')).onPressed != null;

  Future<void> write(WidgetTester tester) async {
    await tester.enterText(key('support-subject'), 'Login');
    await tester.enterText(key('support-message'), 'I need help.');
    await tester.pumpAndSettle();
  }

  testWidgets('FAQ opens an answer', (tester) async {
    await tester.openRoute(AppRoutes.help, mockOverrides(db));
    expect(find.textContaining('15 minutes'), findsNothing);
    await tester.tapKey('faq-1');
    expect(find.textContaining('15 minutes'), findsOneWidget);
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('help')),
    );
  });

  testWidgets('contact form: needs both fields, sends, goes back', (
    tester,
  ) async {
    await tester.openRoute(AppRoutes.help, mockOverrides(db));
    await tester.tapKey('help-contact');
    expect(canSend(tester), isFalse);
    await tester.enterText(key('support-subject'), 'Login');
    await tester.pumpAndSettle();
    expect(canSend(tester), isFalse);

    await write(tester);
    await tester.tapKey('support-send');

    expect(find.byType(ContactSupportScreen), findsNothing);
    expect(find.text('Sent. We will reply by email.'), findsOneWidget);
    expect(db.tickets.values.single.subject, 'Login');
  });

  testWidgets('a failed send keeps the text', (tester) async {
    await tester.openRoute(
      AppRoutes.contactSupport,
      mockOverrides(db, support: _Failing(db)),
    );
    await write(tester);
    await tester.tapKey('support-send');

    expect(find.textContaining("Couldn't send the message."), findsOneWidget);
    expect(find.text('I need help.'), findsOneWidget);
    expect(canSend(tester), isTrue);
  });

  testWidgets('leaving with text asks first', (tester) async {
    await tester.openRoute(AppRoutes.contactSupport, mockOverrides(db));
    await write(tester);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text("Your message hasn't been sent."), findsOneWidget);
    await tester.tapKey('discard-confirm');
    expect(find.byType(ContactSupportScreen), findsNothing);
  });

  testWidgets('Arabic, every answer open', (tester) async {
    await tester.openRoute(AppRoutes.help, mockOverrides(db), locale: ar);
    for (var i = 1; i <= 5; i++) {
      await tester.tapKey('faq-$i');
    }
    expectNoTruncatedText(tester);
    await tester.tapKey('help-contact');
    expect(findText('الموضوع'), findsOneWidget);
    expectNoTruncatedText(tester);
  });
}

class _Failing extends MockSupportRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<SupportTicket>> createTicket(SupportTicketCreate body) async =>
      const Err(NetworkFailure());
}
