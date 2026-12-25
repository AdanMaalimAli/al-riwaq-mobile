import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/notifications/data/notifications_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Which notifications the user gets. A toggle shows at once and goes back
/// if the API refuses it.
class NotificationPreferences
    extends AsyncNotifier<List<NotificationPreference>> {
  @override
  Future<List<NotificationPreference>> build() async {
    final repo = ref.watch(notificationsRepositoryProvider);
    return (await repo.listPreferences()).getOrThrow().items;
  }

  /// Returns the failure, if any.
  Future<Failure?> toggle(String type, {required bool on}) async {
    _show(type, on);
    final result = await ref
        .read(notificationsRepositoryProvider)
        .setPreference(NotificationPreferenceUpdate(type: type, push: on));
    if (!ref.mounted) return null;
    switch (result) {
      case Ok():
        return null;
      case Err(:final failure):
        _show(type, !on);
        return failure;
    }
  }

  void _show(String type, bool on) => state = AsyncData([
    for (final p in state.value ?? const <NotificationPreference>[])
      if (p.type == type) p.copyWith(push: on) else p,
  ]);
}

final AsyncNotifierProvider<
  NotificationPreferences,
  List<NotificationPreference>
>
notificationPreferencesProvider =
    AsyncNotifierProvider.autoDispose<
      NotificationPreferences,
      List<NotificationPreference>
    >(NotificationPreferences.new);
