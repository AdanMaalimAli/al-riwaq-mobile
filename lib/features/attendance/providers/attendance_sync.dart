import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Sends attendance queued offline. State: ids of sessions still queued.
///
/// Tries when the app starts, when it comes back to the foreground, every
/// [retryEvery] while something is queued, and when [sync] is called. A
/// failure that isn't about the entry ([Failure.keepsQueued]: offline, signed
/// out, the Markaz is read-only) leaves the queue for the next try; any other
/// means the API refused it (403, 409, 400), which retrying can't fix, so
/// the entry is dropped and reported.
class AttendanceSync extends Notifier<Set<String>> {
  static const retryEvery = Duration(seconds: 30);

  Timer? _timer;
  Future<void>? _running;

  @override
  Set<String> build() {
    final store = ref.watch(pendingAttendanceStoreProvider);
    ref.watch(attendanceRepositoryProvider);
    final lifecycle = AppLifecycleListener(onResume: () => unawaited(sync()));
    ref.onDispose(() {
      lifecycle.dispose();
      _timer?.cancel();
    });
    unawaited(_load(store).then((_) => sync()));
    return const {};
  }

  /// Something was queued for [sessionId].
  void queued(String sessionId) {
    state = {...state, sessionId};
    _schedule();
  }

  /// [sessionId] was saved to the API, queue included.
  void sent(String sessionId) {
    if (!state.contains(sessionId)) return;
    state = {...state}..remove(sessionId);
    _schedule();
  }

  /// Sends everything queued, oldest first. Concurrent calls share one run.
  Future<void> sync() =>
      _running ??= _sync().whenComplete(() => _running = null);

  Future<void> _sync() async {
    final store = ref.read(pendingAttendanceStoreProvider);
    final repo = ref.read(attendanceRepositoryProvider);
    for (final pending in await store.all()) {
      if (!ref.mounted) return;
      final result = await repo.putAttendance(
        pending.sessionId,
        AttendanceBulkUpsert(items: pending.items),
      );
      if (!ref.mounted) return;
      switch (result) {
        case Err(:final failure) when failure.keepsQueued:
          _schedule();
          return;
        case Err(:final failure):
          await reportError(failure, StackTrace.current);
          await store.remove(pending.sessionId);
        case Ok(:final value):
          await store.remove(pending.sessionId);
          ref
              .read(attendanceUpdatesProvider.notifier)
              .put(
                pending.sessionId,
                AttendanceSummary.fromRoster(value.items),
              );
      }
      if (!ref.mounted) return;
      state = {...state}..remove(pending.sessionId);
    }
    _schedule();
  }

  Future<void> _load(PendingAttendanceStore store) async {
    final ids = {for (final p in await store.all()) p.sessionId};
    if (ref.mounted && ids.isNotEmpty) state = {...state, ...ids};
  }

  void _schedule() {
    _timer?.cancel();
    if (state.isEmpty) return;
    _timer = Timer(retryEvery, () => unawaited(sync()));
  }
}

final attendanceSyncProvider = NotifierProvider<AttendanceSync, Set<String>>(
  AttendanceSync.new,
);
