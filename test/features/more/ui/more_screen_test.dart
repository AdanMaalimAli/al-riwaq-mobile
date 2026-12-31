import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/chats/data/pending_message_store.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/pump_app.dart';
import '../../attendance/attendance_fakes.dart';
import '../../chats/chat_fakes.dart';

void main() {
  late MockDb db;
  late DeviceSettings settings;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    settings = DeviceSettings.inMemory();
  });

  Finder key(String k) => find.byKey(Key(k));

  Future<void> tap(WidgetTester tester, String k) async {
    await tester.ensureVisible(key(k));
    await tester.tap(key(k));
    await tester.pumpAndSettle();
  }

  Future<void> openMore(
    WidgetTester tester, {
    Locale? locale,
    ControlledAttendance? attendance,
    PendingAttendanceStore? pendingAttendance,
    ControlledChats? chats,
    PendingMessageStore? pendingMessages,
  }) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(
      mockOverrides(
        db,
        settings: settings,
        attendance: attendance,
        pendingAttendance: pendingAttendance,
        chats: chats,
        pendingMessages: pendingMessages,
      ),
      locale: locale,
    );
    ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)))
        .read(routerProvider)
        .go(AppRoutes.more);
    await tester.pumpAndSettle();
  }

  group('menu', () {
    testWidgets('profile and menu, no owner items for a tutor', (tester) async {
      await openMore(tester);

      expect(find.text('AH'), findsNWidgets(2), reason: 'top bar, card');
      expect(find.text('Ahmed Hassan'), findsOneWidget);
      expect(find.text('Al-Noor Islamic Academy · Tutor'), findsOneWidget);
      for (final label in [
        'My classes',
        'Digital Library',
        'Notifications',
        'Settings',
        'Help & Support',
        'Sign out',
      ]) {
        expect(find.text(label), findsOneWidget);
      }
      expect(key('more-owner'), findsNothing);
      for (final label in ['Subscription', 'Reports', 'People']) {
        expect(find.text(label), findsNothing);
      }
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('more')),
      );
    });

    testWidgets('an owner sees the owner items', (tester) async {
      db.membership = db.membership.copyWith(role: MemberRole.owner);
      await openMore(tester);

      expect(find.text('Al-Noor Islamic Academy · Owner'), findsOneWidget);
      for (final label in ['Subscription', 'Reports', 'People']) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('Arabic', (tester) async {
      await openMore(tester, locale: ar);

      expect(findText('حصصي'), findsOneWidget);
      expect(findText('تسجيل الخروج'), findsOneWidget);
      expectNoTruncatedText(tester);
      await expectLater(
        find.byType(AlRiwaqApp),
        matchesGoldenFile(golden('more_ar')),
      );
    });
  });

  group('Markaz switcher', () {
    testWidgets('hidden with one membership', (tester) async {
      db.otherMemberships.clear();
      await openMore(tester);
      expect(key('more-switch-markaz'), findsNothing);
    });

    testWidgets('switching starts the app over', (tester) async {
      await openMore(tester);
      await tap(tester, 'more-switch-markaz');
      expect(find.text('Dar Al-Huda Institute'), findsOneWidget);

      await tap(tester, 'markaz-${MockDb.secondMarkazId}');

      expect(settings[SettingKey.activeMarkaz], MockDb.secondMarkazId);
      expect(
        find.text('Assalamu alaikum, Ustadh Ahmed'),
        findsOneWidget,
        reason: 'on Home',
      );
    });

    testWidgets('waits while something is unsent', (tester) async {
      final pending = InMemoryPendingMessageStore();
      await pending.add(_message);
      await openMore(
        tester,
        chats: ControlledChats(db)..offline = true,
        pendingMessages: pending,
      );
      await tap(tester, 'more-switch-markaz');
      await tap(tester, 'markaz-${MockDb.secondMarkazId}');

      expect(find.textContaining("1 item hasn't been sent"), findsOneWidget);
      expect(settings[SettingKey.activeMarkaz], isNull);
      expect(await pending.all(), hasLength(1));
    });

    testWidgets('a new Markaz is empty everywhere, without errors', (
      tester,
    ) async {
      db = MockDb.seed(now: mondayNow, activeMarkazId: MockDb.secondMarkazId);
      await openMore(tester);
      expect(find.text('Dar Al-Huda Institute · Owner'), findsOneWidget);

      final router = ProviderScope.containerOf(
        tester.element(find.byType(AlRiwaqApp)),
      ).read(routerProvider);
      for (final route in [
        AppRoutes.home,
        AppRoutes.schedule,
        AppRoutes.students,
        AppRoutes.chats,
        AppRoutes.myClasses,
        AppRoutes.library,
        AppRoutes.notifications,
      ]) {
        router.go(route);
        await tester.pumpAndSettle();
        expect(find.text('Try again'), findsNothing, reason: route);
        expect(tester.takeException(), isNull, reason: route);
      }
    });
  });

  group('sign out', () {
    testWidgets('asks, then shows sign in; sign in again', (tester) async {
      await openMore(tester);
      await tap(tester, 'more-sign-out');
      expect(find.text('Sign out?'), findsOneWidget);
      await tap(tester, 'sign-out-cancel');
      expect(find.text('Ahmed Hassan'), findsOneWidget);

      await tap(tester, 'more-sign-out');
      await tap(tester, 'sign-out-confirm');
      expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);
      expect(settings[SettingKey.signedOut], 'true');

      // No way back in by a link.
      ProviderScope.containerOf(tester.element(find.byType(AlRiwaqApp)))
          .read(routerProvider)
          .go(AppRoutes.students);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('sign-in-identifier')),
        'ahmed@example.com',
      );
      await tester.pump();
      await tap(tester, 'sign-in-continue');
      await tester.enterText(find.byKey(const Key('code-field')), '123456');
      await tester.pumpAndSettle();
      expect(find.text('Assalamu alaikum, Ustadh Ahmed'), findsOneWidget);
    });

    testWidgets('warns about unsynced items; keeps them on cancel, deletes '
        'them on confirm', (tester) async {
      final attendance = InMemoryPendingAttendanceStore();
      await attendance.put(db.sessions.keys.first, const []);
      final messages = InMemoryPendingMessageStore();
      await messages.add(_message);
      await settings.set(SettingKey.language, 'english');
      await openMore(
        tester,
        attendance: ControlledAttendance(db)..offline = true,
        pendingAttendance: attendance,
        chats: ControlledChats(db)..offline = true,
        pendingMessages: messages,
      );

      await tap(tester, 'more-sign-out');
      expect(find.text('Unsent items will be deleted'), findsOneWidget);
      expect(
        find.textContaining('2 items saved on this device'),
        findsOneWidget,
      );
      await tap(tester, 'sign-out-cancel');
      expect(await attendance.all(), hasLength(1));
      expect(await messages.all(), hasLength(1));

      await tap(tester, 'more-sign-out');
      await tap(tester, 'sign-out-confirm');
      expect(find.byKey(const Key('sign-in-identifier')), findsOneWidget);
      expect(await attendance.all(), isEmpty);
      expect(await messages.all(), isEmpty);
      expect(settings[SettingKey.language], 'english');
    });

    testWidgets('sends what it can first, so nothing to warn about', (
      tester,
    ) async {
      final chats = ControlledChats(db)..offline = true;
      final messages = InMemoryPendingMessageStore();
      await messages.add(_message);
      await openMore(tester, chats: chats, pendingMessages: messages);

      chats.offline = false;
      await tap(tester, 'more-sign-out');

      expect(chats.sent, ['Salam']);
      expect(find.text('Sign out?'), findsOneWidget);
    });

    testWidgets('the warning in Arabic is not cut off', (tester) async {
      final messages = InMemoryPendingMessageStore();
      await messages.add(_message);
      await openMore(
        tester,
        locale: ar,
        chats: ControlledChats(db)..offline = true,
        pendingMessages: messages,
      );
      await tap(tester, 'more-sign-out');
      expect(findText('ستُحذف العناصر غير المرسلة'), findsOneWidget);
      expectNoTruncatedText(tester);
    });
  });
}

final _message = PendingMessage(
  key: 'm1',
  conversationId: 'chat_class_tajweed_a',
  body: 'Salam',
  queuedAt: mondayNow,
);
