import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /notifications`, `POST /notifications/read`,
/// `GET/PUT /notification-preferences`.
abstract interface class NotificationsRepository {
  /// Newest first.
  Future<Result<NotificationPage>> listNotifications({
    String? cursor,
    int limit = 20,
  });

  Future<Result<UnreadCount>> getUnreadCount();

  /// Marks [ids], or all when null; returns what is still unread.
  Future<Result<UnreadCount>> markRead({List<String>? ids});

  Future<Result<NotificationPreferencePage>> listPreferences();

  Future<Result<NotificationPreference>> setPreference(
    NotificationPreferenceUpdate body,
  );
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => MockNotificationsRepository(ref.watch(mockDbProvider)),
);
