import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:al_riwaq/features/sessions/ui/session_detail_screen.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' hide Notification;

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  Finder key(String k) => find.byKey(Key(k));
  Finder dots() => find.byWidgetPredicate(
    (w) => switch (w.key) {
      ValueKey(:final String value) => value.startsWith('notification-dot-'),
      _ => false,
    },
  );
  bool bell(WidgetTester tester) =>
      tester.widget<Badge>(key('home-bell-dot')).isLabelVisible;

  testWidgets("Home's bell opens it; mark all read clears both", (
    tester,
  ) async {
    tester.usePhoneSize();
    await tester.pumpFullApp(mockOverrides(db));
    expect(bell(tester), isTrue);

    await tester.tapKey('home-bell');
    expect(find.text('Next class'), findsOneWidget);
    expect(dots(), findsWidgets);
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('notifications')),
    );

    await tester.tapKey('notifications-mark-all');
    expect(dots(), findsNothing);
    expect(key('notifications-mark-all'), findsNothing);
    expect(db.notifications.unread, 0);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(bell(tester), isFalse);
  });

  testWidgets('tapping one reads it and opens what it is about', (
    tester,
  ) async {
    await tester.openRoute(AppRoutes.notifications, mockOverrides(db));
    final next = db.notifications.items.firstWhere(
      (n) => n.title == 'Next class',
    );
    final before = db.notifications.unread;

    await tester.tapKey('notification-${next.id}');

    expect(find.byType(SessionDetailScreen), findsOneWidget);
    expect(db.notifications.unread, before - 1);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(key('notification-dot-${next.id}'), findsNothing);
  });

  testWidgets('a refused mark-all comes back, with a message', (tester) async {
    await tester.openRoute(
      AppRoutes.notifications,
      mockOverrides(db, notifications: _Failing(db)),
    );
    final before = dots().evaluate().length;
    await tester.tapKey('notifications-mark-all');

    expect(find.textContaining("Couldn't mark them as read."), findsOneWidget);
    expect(dots().evaluate().length, before);
  });

  testWidgets('empty', (tester) async {
    db.notifications.items.clear();
    await tester.openRoute(AppRoutes.notifications, mockOverrides(db));
    expect(find.text('No notifications'), findsOneWidget);
    expect(key('notifications-mark-all'), findsNothing);
  });

  testWidgets('Arabic', (tester) async {
    await tester.openRoute(
      AppRoutes.notifications,
      mockOverrides(db),
      locale: ar,
    );
    expect(findText('تعليم الكل كمقروء'), findsOneWidget);
    expectNoTruncatedText(tester);
  });
}

class _Failing extends MockNotificationsRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<UnreadCount>> markRead({List<String>? ids}) async =>
      const Err(NetworkFailure());
}
