import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationsState {
  const new({
    required this.items,
    required this.nextCursor,
    required this.timezone,
    required this.today,
    this.loadMoreFailed = false,
  });

  /// Newest first, as far as loaded.
  final List<Notification> items;
  final String? nextCursor;
  final String timezone;

  /// Today's Markaz date.
  final DateTime today;
  final bool loadMoreFailed;

  NotificationsState copyWith({
    List<Notification>? items,
    String? Function()? nextCursor,
    bool loadMoreFailed = false,
  }) => NotificationsState(
    items: items ?? this.items,
    nextCursor: nextCursor == null ? this.nextCursor : nextCursor(),
    timezone: timezone,
    today: today,
    loadMoreFailed: loadMoreFailed,
  );
}

class NotificationsNotifier extends AsyncNotifier<NotificationsState> {
  static const _defaultTimezone = 'Africa/Nairobi';

  /// Counts builds, so a page that arrives after a refresh is dropped.
  int _generation = 0;
  bool _loadingMore = false;

  @override
  Future<NotificationsState> build() async {
    initTimeZones();
    _generation++;
    _loadingMore = false;
    final now = ref.watch(clockProvider)().toUtc();
    final meRepo = ref.watch(meRepositoryProvider);
    final repo = ref.watch(notificationsRepositoryProvider);
    final (me, page) = await (meRepo.getMe(), repo.listNotifications()).wait;
    final timezone = me.getOrThrow().activeMarkaz?.timezone ?? _defaultTimezone;
    final first = page.getOrThrow();
    return NotificationsState(
      items: first.items,
      nextCursor: first.nextCursor,
      timezone: timezone,
      today: markazDate(now, timezone),
    );
  }

  /// Appends the next page, if there is one and it isn't already loading.
  Future<void> loadMore() async {
    final cursor = state.value?.nextCursor;
    if (cursor == null || state.isLoading || _loadingMore) return;
    _loadingMore = true;
    final generation = _generation;
    final result = await ref
        .read(notificationsRepositoryProvider)
        .listNotifications(cursor: cursor);
    if (!ref.mounted || generation != _generation) return;
    _loadingMore = false;
    final current = state.requireValue;
    final known = {for (final n in current.items) n.id};
    state = AsyncData(switch (result) {
      Ok(value: final page) => current.copyWith(
        items: [
          ...current.items,
          // A new one shifts the pages by one.
          ...page.items.where((n) => !known.contains(n.id)),
        ],
        nextCursor: () => page.nextCursor,
      ),
      Err() => current.copyWith(loadMoreFailed: true),
    });
  }

  /// Marks [ids], or all when null. Shows at once; returns the failure after
  /// taking it back.
  Future<Failure?> markRead({List<String>? ids}) async {
    final before = state.value;
    if (before == null) return null;
    final now = ref.read(clockProvider)().toUtc();
    final unread = {
      for (final n in before.items)
        if (n.readAt == null && (ids == null || ids.contains(n.id))) n.id,
    };
    if (unread.isEmpty && ids != null) return null;
    _setReadAt(unread, now);
    final result = await ref
        .read(notificationsRepositoryProvider)
        .markRead(ids: ids);
    if (!ref.mounted) return null;
    switch (result) {
      case Ok(:final value):
        ref.read(unreadNotificationsProvider.notifier).set(value.count);
        return null;
      case Err(:final failure):
        _setReadAt(unread, null);
        return failure;
    }
  }

  void _setReadAt(Set<String> ids, DateTime? readAt) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      current.copyWith(
        items: [
          for (final n in current.items)
            if (ids.contains(n.id)) n.copyWith(readAt: readAt) else n,
        ],
        loadMoreFailed: current.loadMoreFailed,
      ),
    );
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await (
        future,
        ref.read(unreadNotificationsProvider.notifier).refresh(),
      ).wait;
    } on Object {
      // Shown by the error state.
    }
  }
}

final AsyncNotifierProvider<NotificationsNotifier, NotificationsState>
notificationsProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationsNotifier,
      NotificationsState
    >(NotificationsNotifier.new);
