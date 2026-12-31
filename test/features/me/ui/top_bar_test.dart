import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/me/providers/offline.dart';
import 'package:al_riwaq/features/me/ui/top_bar.dart';
import 'package:al_riwaq/features/notifications/ui/notifications_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

Finder key(String k) => find.byKey(Key(k));

void main() {
  late MockDb db;
  setUp(() => db = MockDb.seed(now: mondayNow));

  Future<void> pump(
    WidgetTester tester, {
    AppEnv env = AppEnv.prod,
    Locale? locale,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db, env: env), locale: locale);
  }

  test('initials come from the first two words', () {
    expect(markazInitials('Al-Noor Islamic Academy'), 'AN');
    expect(markazInitials(' Hidaya '), 'H');
    expect(markazInitials(''), '');
  });

  testWidgets('is the same on every tab', (tester) async {
    await pump(tester);
    for (final icon in [
      Icons.calendar_today_outlined,
      Icons.people_outline,
      Icons.chat_bubble_outline,
      Icons.menu,
    ]) {
      await tester.tap(find.byIcon(icon).last);
      await tester.pumpAndSettle();
      expect(find.byType(TopBar), findsOneWidget);
      expect(find.byType(AppBar), findsNothing);
    }
    expect(tester.widget<Text>(key('markaz-badge')).data, 'AN');
  });

  testWidgets('buttons are 48 px, labelled, and open their screens', (
    tester,
  ) async {
    await pump(tester);
    for (final (k, label) in [
      ('home-bell', 'Notifications'),
      ('top-avatar', 'Profile'),
    ]) {
      final size = tester.getSize(key(k));
      expect(size.width, greaterThanOrEqualTo(48), reason: k);
      expect(size.height, greaterThanOrEqualTo(48), reason: k);
      expect(tester.widget<IconButton>(key(k)).tooltip, startsWith(label));
    }
    await tester.tapKey('top-avatar');
    expect(key('more-profile'), findsOneWidget);
    await tester.tapKey('home-bell');
    expect(find.byType(NotificationsScreen), findsOneWidget);
  });

  testWidgets('the environment shows in dev and staging only', (tester) async {
    await pump(tester, env: AppEnv.dev);
    expect(find.text('Dev'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await pump(tester, env: AppEnv.staging);
    expect(find.text('Staging'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await pump(tester);
    expect(key('environment-pill'), findsNothing);
  });

  testWidgets('the Markaz opens the switcher, which switches', (tester) async {
    await pump(tester);
    await tester.tapKey('top-markaz');
    expect(key('markaz-sheet'), findsOneWidget);
    await tester.tapKey('markaz-${MockDb.secondMarkazId}');
    expect(key('markaz-sheet'), findsNothing);
  });

  testWidgets('offline shows one banner until the server answers', (
    tester,
  ) async {
    await pump(tester);
    final offline = tester.appContainer.read(offlineProvider.notifier)
      ..report(reached: false);
    tester.appContainer.read(attendanceSyncProvider.notifier).queued('s1');
    await tester.pump();
    expect(
      find.text('Offline. Your work is saved on this device and sends later.'),
      findsOneWidget,
    );
    expect(key('queued-banner'), findsNothing);

    offline.report(reached: true);
    await tester.pump();
    expect(key('offline-banner'), findsNothing);
    expect(find.text('Saved offline, will sync'), findsOneWidget);

    tester.appContainer.read(attendanceSyncProvider.notifier).sent('s1');
    await tester.pump();
    expect(key('queued-banner'), findsNothing);
  });

  testWidgets('Arabic: every banner wraps, only the name may be cut', (
    tester,
  ) async {
    db.restriction = MarkazRestriction.subscriptionPastDue;
    await pump(tester, env: AppEnv.dev, locale: ar);
    tester.appContainer.read(offlineProvider.notifier).report(reached: false);
    await tester.pump();
    expect(
      findText('لا يوجد اتصال. عملك محفوظ على هذا الجهاز وسيُرسل لاحقًا.'),
      findsOneWidget,
    );
    expectNoTruncatedText(tester);
    tester.appContainer.read(offlineProvider.notifier).report(reached: true);
  });
}
