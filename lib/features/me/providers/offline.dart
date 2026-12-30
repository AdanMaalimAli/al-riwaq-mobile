import 'dart:async';

import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether the last API call could not reach the server. `ApiClient` reports
/// every call; while offline, `GET /me` is tried every [retryEvery], so the
/// banner goes away without the user doing anything.
class OfflineNotifier extends Notifier<bool> {
  static const retryEvery = Duration(seconds: 15);

  Timer? _timer;

  @override
  bool build() {
    ref.onDispose(() => _timer?.cancel());
    return false;
  }

  void report({required bool reached}) {
    if (!ref.mounted) return;
    _timer?.cancel();
    state = !reached;
    if (!reached) {
      _timer = Timer(
        retryEvery,
        () => unawaited(ref.read(meRepositoryProvider).getMe()),
      );
    }
  }
}

final offlineProvider = NotifierProvider<OfflineNotifier, bool>(
  OfflineNotifier.new,
);
