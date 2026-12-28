import 'dart:async';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Sends assessments queued offline; works like `AttendanceSync`. State:
/// keys still queued.
///
/// [Failure.keepsQueued] leaves the queue for the next try. Any other failure
/// means the API refused the entry, so it is dropped, reported, and no
/// longer shown.
class AssessmentSync extends Notifier<Set<String>> {
  static const retryEvery = Duration(seconds: 30);

  Timer? _timer;
  Future<void>? _running;

  @override
  Set<String> build() {
    final store = ref.watch(pendingAssessmentStoreProvider);
    ref.watch(assessmentsRepositoryProvider);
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

  /// [key] was saved to the API directly.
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
    final store = ref.read(pendingAssessmentStoreProvider);
    final repo = ref.read(assessmentsRepositoryProvider);
    final updates = ref.read(assessmentUpdatesProvider.notifier);
    for (final pending in await store.all()) {
      if (!ref.mounted) return;
      final id = pending.assessmentId;
      final patch = id == null ? null : pending.patch;
      final result = id == null
          ? await repo.createAssessment(
              pending.createBody,
              idempotencyKey: pending.key,
            )
          : await repo.updateAssessment(id, patch!.body, clear: patch.clear);
      if (!ref.mounted) return;
      if (result case Err(:final failure) when failure.keepsQueued) {
        _schedule();
        return;
      }
      // Edited again while this was being sent: keep the newer entry.
      final latest = await store.find(pending.key);
      if (latest != null && latest.bodyJson != pending.bodyJson) continue;
      await store.remove(pending.key);
      if (!ref.mounted) return;

      final localId = id ?? pendingAssessmentId(pending.key);
      switch (result) {
        case Ok(:final value):
          updates.put(value, replaces: id == null ? localId : null);
        case Err(:final failure):
          updates.remove(localId);
          await reportError(failure, StackTrace.current);
      }
      if (!ref.mounted) return;
      state = {...state}..remove(pending.key);
    }
    _schedule();
  }

  Future<void> _load(PendingAssessmentStore store) async {
    final keys = {for (final p in await store.all()) p.key};
    if (ref.mounted && keys.isNotEmpty) state = {...state, ...keys};
  }

  void _schedule() {
    _timer?.cancel();
    if (state.isEmpty) return;
    _timer = Timer(retryEvery, () => unawaited(sync()));
  }
}

final assessmentSyncProvider = NotifierProvider<AssessmentSync, Set<String>>(
  AssessmentSync.new,
);
