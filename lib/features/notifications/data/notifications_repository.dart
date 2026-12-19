import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Notifications. Ahead of docs/api/openapi.yaml: `GET /notifications` is
/// in the planned API but not in the spec yet (build step 11); add it there
/// before writing the real implementation.
abstract interface class NotificationsRepository {
  Future<Result<int>> getUnreadCount();
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => MockNotificationsRepository(ref.watch(mockDbProvider)),
);
