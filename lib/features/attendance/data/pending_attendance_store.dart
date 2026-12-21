import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/features/attendance/data/drift_pending_attendance_store.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Attendance saved while offline, waiting to be sent with
/// `PUT /sessions/:id/attendance`. One entry per session: saving again
/// merges into it (the latest mark per student wins), and the PUT is an
/// upsert, so sending it twice is harmless.
abstract interface class PendingAttendanceStore {
  /// Every queued session, oldest first.
  Future<List<PendingAttendance>> all();

  Future<PendingAttendance?> forSession(String sessionId);

  /// Queues [items] for [sessionId], merged with what is already queued.
  Future<void> put(String sessionId, List<AttendanceUpsertItem> items);

  Future<void> remove(String sessionId);
}

class PendingAttendance {
  const new({
    required this.sessionId,
    required this.items,
    required this.queuedAt,
  });

  final String sessionId;
  final List<AttendanceUpsertItem> items;
  final DateTime queuedAt;
}

/// [queued] with [items] laid over it, one item per student.
List<AttendanceUpsertItem> mergeAttendanceItems(
  List<AttendanceUpsertItem> queued,
  List<AttendanceUpsertItem> items,
) => {
  for (final i in queued) i.studentId: i,
  for (final i in items) i.studentId: i,
}.values.toList();

/// Kept in memory only: for tests.
class InMemoryPendingAttendanceStore implements PendingAttendanceStore {
  final _entries = <String, PendingAttendance>{};

  @override
  Future<List<PendingAttendance>> all() async => _entries.values.toList();

  @override
  Future<PendingAttendance?> forSession(String sessionId) async =>
      _entries[sessionId];

  @override
  Future<void> put(String sessionId, List<AttendanceUpsertItem> items) async {
    final before = _entries[sessionId];
    _entries[sessionId] = PendingAttendance(
      sessionId: sessionId,
      items: mergeAttendanceItems(before?.items ?? const [], items),
      queuedAt: before?.queuedAt ?? DateTime.now().toUtc(),
    );
  }

  @override
  Future<void> remove(String sessionId) async => _entries.remove(sessionId);
}

/// On the device: a drift (SQLite) table, so the queue survives restarts.
final pendingAttendanceStoreProvider = Provider<PendingAttendanceStore>(
  (ref) => DriftPendingAttendanceStore(ref.watch(appDatabaseProvider)),
);
