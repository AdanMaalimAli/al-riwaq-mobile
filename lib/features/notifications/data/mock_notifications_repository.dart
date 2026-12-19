import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';

class MockNotificationsRepository extends MockRepository
    implements NotificationsRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<int>> getUnreadCount() => run(() => db.unreadNotifications);
}
