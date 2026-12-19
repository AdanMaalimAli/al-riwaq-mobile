import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

void main() {
  test('getUnreadCount reads the seeded count', () async {
    final db = seededDb();
    final repo = MockNotificationsRepository(db, latency: Duration.zero);

    expect(ok(await repo.getUnreadCount()), 2);

    db.unreadNotifications = 0;
    expect(ok(await repo.getUnreadCount()), 0);
  });
}
