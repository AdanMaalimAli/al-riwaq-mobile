import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Unread notifications, for Home's bell and More. `ChatLive` refreshes it
/// when a message arrives or is read, and when the app comes back.
class UnreadNotifications extends AsyncNotifier<int> {
  int _request = 0;

  @override
  Future<int> build() async {
    final repo = ref.watch(notificationsRepositoryProvider);
    return (await repo.getUnreadCount()).getOrThrow().count;
  }

  /// Keeps the last count when it fails.
  Future<void> refresh() async {
    final request = ++_request;
    final repo = ref.read(notificationsRepositoryProvider);
    final result = await repo.getUnreadCount();
    if (!ref.mounted || request != _request) return;
    if (result case Ok(:final value)) state = AsyncData(value.count);
  }

  /// The API's answer to marking some as read.
  void set(int count) {
    _request++;
    state = AsyncData(count);
  }
}

final unreadNotificationsProvider =
    AsyncNotifierProvider<UnreadNotifications, int>(UnreadNotifications.new);
