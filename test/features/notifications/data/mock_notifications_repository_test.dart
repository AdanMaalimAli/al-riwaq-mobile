import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/features/chats/data/mock_chat_repository.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  late MockDb db;
  late MockNotificationsRepository repo;

  setUp(() {
    db = seededDb();
    repo = MockNotificationsRepository(db, latency: Duration.zero);
  });

  Future<int> unread() async => ok(await repo.getUnreadCount()).count;

  test('lists newest first, in pages', () async {
    final first = ok(await repo.listNotifications(limit: 3));
    final rest = ok(
      await repo.listNotifications(cursor: first.nextCursor, limit: 100),
    );
    final all = [...first.items, ...rest.items];

    expect(first.items, hasLength(3));
    expect(all.map((n) => n.id).toSet(), hasLength(all.length));
    for (var i = 1; i < all.length; i++) {
      expect(all[i].createdAt.isAfter(all[i - 1].createdAt), isFalse);
    }
    expect(NotificationPage.fromJson(first.toJson()), first);
  });

  test('marks some, then all as read', () async {
    final before = await unread();
    expect(before, greaterThan(1));
    final one = ok(await repo.listNotifications()).items
        .firstWhere((n) => n.readAt == null);

    expect(ok(await repo.markRead(ids: [one.id])).count, before - 1);
    expect(ok(await repo.markRead()).count, 0);
    expect(await unread(), 0);
  });

  test('a message notifies once per chat until it is read', () async {
    ok(await repo.markRead());
    final chats = MockChatRepository(db, latency: Duration.zero);
    addTearDown(chats.dispose);
    final chat = db.chats.conversations.values.firstWhere(db.chats.canSee);
    final sender = chat.memberIds.firstWhere((id) => id != MockDb.tutorId);

    chats
      ..receive(chat.id, sender, 'One')
      ..receive(chat.id, sender, 'Two');
    expect(await unread(), 1);
    expect(db.notifications.sorted.first.body, 'Two');

    ok(await chats.markRead(chat.id));
    expect(await unread(), 0);

    // Turned off: no notification.
    ok(
      await repo.setPreference(
        NotificationPreferenceUpdate(type: 'message.new', push: false),
      ),
    );
    chats.receive(chat.id, sender, 'Three');
    expect(await unread(), 0);
  });

  test('refuses an unknown preference', () async {
    final result = await repo.setPreference(
      NotificationPreferenceUpdate(type: 'nope', push: true),
    );
    expect(err(result), isServerFailure('VALIDATION_FAILED'));
  });
}
