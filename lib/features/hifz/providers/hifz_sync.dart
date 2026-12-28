import 'dart:async';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/students/providers/progress_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Sends Hifz changes queued offline; works like `AttendanceSync`. State:
/// keys still queued.
///
/// [Failure.keepsQueued] leaves the queue for the next try. Any other failure
/// means the API refused the change, so it is dropped, reported, and no
/// longer shown.
class HifzSync extends Notifier<Set<String>> {
  static const retryEvery = Duration(seconds: 30);

  Timer? _timer;
  Future<void>? _running;

  @override
  Set<String> build() {
    final store = ref.watch(pendingHifzStoreProvider);
    ref.watch(hifzRepositoryProvider);
    final lifecycle = AppLifecycleListener(onResume: () => unawaited(sync()));
    ref.onDispose(() {
      lifecycle.dispose();
      _timer?.cancel();
    });
    unawaited(_load(store).then((_) => sync()));
    return const {};
  }

  /// Something was queued under [key].
  void queued(String key) {
    state = {...state, key};
    _schedule();
  }

  /// [key] was sent to the API directly.
  void sent(String key) {
    if (!state.contains(key)) return;
    state = {...state}..remove(key);
    _schedule();
  }

  /// Sends everything queued, oldest first. Concurrent calls share one run.
  Future<void> sync() =>
      _running ??= _sync().whenComplete(() => _running = null);

  Future<void> _sync() async {
    if (!ref.mounted) return;
    final store = ref.read(pendingHifzStoreProvider);
    final repo = ref.read(hifzRepositoryProvider);
    final updates = ref.read(hifzUpdatesProvider.notifier);
    final progress = ref.read(progressUpdatesProvider.notifier);
    for (final pending in await store.all()) {
      if (!ref.mounted) return;
      final result = switch (pending.operation) {
        HifzOperation.create => await repo.createRecord(
          pending.studentId,
          pending.createBody,
          idempotencyKey: pending.key,
        ),
        HifzOperation.update => await repo.updateRecord(
          pending.recordId!,
          pending.patch.body,
          clear: pending.patch.clear,
        ),
        HifzOperation.delete => await repo.deleteRecord(pending.recordId!),
      };
      if (!ref.mounted) return;
      if (result case Err(:final failure) when failure.keepsQueued) {
        _schedule();
        return;
      }
      // Changed again while this was being sent: keep the newer entry.
      final latest = await store.find(pending.key);
      if (latest != null && !latest.sameAs(pending)) continue;
      await store.remove(pending.key);
      if (!ref.mounted) return;

      final localId = pending.recordId ?? pendingHifzId(pending.key);
      final deleting = pending.operation == HifzOperation.delete;
      switch (result) {
        case Ok(:final value):
          if (!deleting) {
            updates.put(
              value.record,
              replaces: pending.recordId == null ? localId : null,
            );
          }
          if (value.progress case final p?) progress.put(p);
        // Already gone: an earlier delete arrived but its answer didn't.
        case Err(failure: NotFoundFailure()) when deleting:
          break;
        case Err(:final failure):
          updates.forget(localId);
          await reportError(failure, StackTrace.current);
      }
      if (!ref.mounted) return;
      state = {...state}..remove(pending.key);
    }
    _schedule();
  }

  Future<void> _load(PendingHifzStore store) async {
    final keys = {for (final p in await store.all()) p.key};
    if (ref.mounted && keys.isNotEmpty) state = {...state, ...keys};
  }

  void _schedule() {
    _timer?.cancel();
    if (state.isEmpty) return;
    _timer = Timer(retryEvery, () => unawaited(sync()));
  }
}

final hifzSyncProvider = NotifierProvider<HifzSync, Set<String>>(HifzSync.new);
