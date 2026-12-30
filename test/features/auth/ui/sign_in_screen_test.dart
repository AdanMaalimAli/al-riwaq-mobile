import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:al_riwaq/features/me/data/mock_me_repository.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show FilledButton, Icons;

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/mock_data.dart';
import '../../../helpers/pump_app.dart';
import '../auth_fakes.dart';

void main() {
  late FakeAuth auth;

  setUp(() => auth = FakeAuth()..nextMarkazId = MockDb.markazId);

  Future<void> open(WidgetTester tester, {Locale? locale}) async {
    tester.usePhoneSize();
    final db = seededDb();
    await tester.pumpFullApp([
      ...mockOverrides(
        db,
        now: mondayNow,
        settings: DeviceSettings.inMemory(),
        me: MockMeRepository(db, latency: Duration.zero),
      ),
      authRepositoryProvider.overrideWithValue(auth),
    ], locale: locale);
  }

  Future<void> tap(WidgetTester tester, String key) async {
    await tester.ensureVisible(find.byKey(Key(key)));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(Key(key)));
    await tester.pumpAndSettle();
  }

  Future<void> type(WidgetTester tester, String key, String text) async {
    await tester.enterText(find.byKey(Key(key)), text);
    await tester.pumpAndSettle();
  }

  testWidgets('signs in with a code, then opens Home', (tester) async {
    await open(tester);
    expect(
      tester
          .widget<FilledButton>(
            find.descendant(
              of: find.byKey(const Key('sign-in-continue')),
              matching: find.byType(FilledButton),
            ),
          )
          .onPressed,
      isNull,
    );
    await type(tester, 'sign-in-identifier', ' a@example.com ');
    await tap(tester, 'sign-in-continue');
    expect(auth.emails, ['a@example.com']);
    expect(find.text('Enter the code'), findsWidgets);

    await tap(tester, 'code-resend');
    expect(auth.resent, 1);
    expect(find.text('A new code is on its way'), findsOneWidget);

    // Checked at the sixth digit.
    await type(tester, 'code-field', '12345');
    expect(auth.codes, isEmpty);
    // One box per digit.
    for (final digit in ['1', '2', '3', '4', '5']) {
      expect(find.text(digit), findsOneWidget);
    }
    await type(tester, 'code-field', '123456');
    expect(auth.codes, ['123456']);
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('a wrong code can be typed again', (tester) async {
    await open(tester);
    await type(tester, 'sign-in-identifier', 'a@example.com');
    await tap(tester, 'sign-in-continue');
    auth.failure = const ServerFailure(code: 'form_code_incorrect');
    await type(tester, 'code-field', '111111');
    expect(find.textContaining('That code is not right'), findsOneWidget);
    expect(find.text('111111'), findsNothing);

    auth.failure = null;
    await type(tester, 'code-field', '123456');
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('an unknown address says so and stays editable', (tester) async {
    await open(tester);
    auth.failure = const ServerFailure(code: 'form_identifier_not_found');
    await type(tester, 'sign-in-identifier', 'a@example.com');
    await tap(tester, 'sign-in-continue');
    expect(find.textContaining('No account uses this'), findsOneWidget);
    expect(find.text('a@example.com'), findsOneWidget);
  });

  testWidgets('signs up with an email and the password Clerk requires', (
    tester,
  ) async {
    auth
      ..fields = (password: true, passwordLength: 15)
      ..steps = const [
        AuthCodeNeeded(CodeChannel.email, sentTo: 'k@example.com'),
      ];
    await open(tester);
    await tap(tester, 'open-sign-up');
    expect(find.text('At least 15 characters'), findsOneWidget);
    await type(tester, 'sign-up-first-name', 'Khadija');
    await type(tester, 'sign-up-last-name', 'Ali');
    await type(tester, 'sign-up-email', 'k@example.com');
    expect(find.textContaining('Phone'), findsNothing);
    await tap(tester, 'sign-up-continue');
    expect(auth.accounts, isEmpty, reason: 'The password is missing');
    // The email looks right; the password gets its tick once long enough.
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    await type(tester, 'sign-up-password', 'fifteen letters');
    expect(find.byIcon(Icons.check_circle), findsNWidgets(2));
    await type(tester, 'sign-up-password', 'a long secret');
    await tap(tester, 'sign-up-continue');
    expect(auth.accounts.single, (
      firstName: 'Khadija',
      lastName: 'Ali',
      email: 'k@example.com',
      password: 'a long secret',
    ));

    expect(find.text('k@example.com'), findsOneWidget);
    await type(tester, 'code-field', '111111');
    expect(auth.codes, ['111111']);
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
  });

  testWidgets('going back keeps what was typed', (tester) async {
    await open(tester);
    await tap(tester, 'open-sign-up');
    expect(find.byKey(const Key('sign-up-password')), findsNothing);
    await type(tester, 'sign-up-first-name', 'Khadija');
    await type(tester, 'sign-up-last-name', 'Ali');
    await type(tester, 'sign-up-email', 'k@example.com');
    await tap(tester, 'sign-up-continue');
    await tap(tester, 'code-back');
    expect(find.text('Khadija'), findsOneWidget);
    await tap(tester, 'sign-up-back');
    expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);
  });

  testWidgets('a session that ends returns to signing in', (tester) async {
    auth
      ..userId = 'user_1'
      ..activeMarkazId = MockDb.markazId;
    await open(tester);
    expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
    auth.endSession();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);
  });

  for (final locale in [en, ar]) {
    testWidgets('looks right in ${locale.languageCode}', (tester) async {
      auth.fields = (password: true, passwordLength: 15);
      final suffix = locale == ar ? '_ar' : '';
      await open(tester, locale: locale);
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('sign_in$suffix')),
      );
      await tap(tester, 'open-sign-up');
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('sign_up$suffix')),
      );
      await tap(tester, 'sign-up-back');
      await type(tester, 'sign-in-identifier', 'ahmed@example.com');
      await tap(tester, 'sign-in-continue');
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('code$suffix')),
      );
    });
  }
}
