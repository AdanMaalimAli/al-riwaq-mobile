import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';

class MockNotificationsRepository extends MockRepository
    implements NotificationsRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<NotificationPage>> listNotifications({
    String? cursor,
    int limit = 20,
  }) => run(() {
    final page = paginate(
      db.notifications.sorted,
      cursor: cursor,
      limit: limit,
    );
    return NotificationPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<UnreadCount>> getUnreadCount() =>
      run(() => UnreadCount(count: db.notifications.unread));

  @override
  Future<Result<UnreadCount>> markRead({List<String>? ids}) => run(() {
    db.notifications.read(ids);
    return UnreadCount(count: db.notifications.unread);
  });

  @override
  Future<Result<NotificationPreferencePage>> listPreferences() => run(
    () => NotificationPreferencePage(
      items: db.notifications.preferences.values.toList(),
      nextCursor: null,
    ),
  );

  @override
  Future<Result<NotificationPreference>> setPreference(
    NotificationPreferenceUpdate body,
  ) => run(() {
    final before = db.notifications.preferences[body.type];
    if (before == null) throw validationFailure('unknown type');
    return db.notifications.preferences[body.type] = before.copyWith(
      push: body.push,
    );
  });
}
