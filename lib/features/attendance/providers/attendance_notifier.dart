import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/attendance/data/pending_attendance_store.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// One student's mark: what is on screen and what was last saved.
class AttendanceRow {
  const new({
    required this.student,
    required this.status,
    required this.note,
    required this.savedStatus,
    required this.savedNote,
  });

  final UserSummary student;

  /// Null: not marked.
  final AttendanceStatus? status;

  /// Null: no note.
  final String? note;

  final AttendanceStatus? savedStatus;
  final String? savedNote;

  String get studentId => student.id;

  String get name =>
      [student.firstName, student.lastName].whereType<String>().join(' ');

  bool get changed => status != savedStatus || note != savedNote;

  AttendanceRow copyWith({AttendanceStatus? status, String? note}) =>
      AttendanceRow(
        student: student,
        status: status ?? this.status,
        note: note ?? this.note,
        savedStatus: savedStatus,
        savedNote: savedNote,
      );

  AttendanceRow withNote(String? note) => AttendanceRow(
    student: student,
    status: status,
    note: note,
    savedStatus: savedStatus,
    savedNote: savedNote,
  );

  /// What is on screen becomes the saved state.
  AttendanceRow get asSaved => AttendanceRow(
    student: student,
    status: status,
    note: note,
    savedStatus: status,
    savedNote: note,
  );
}

/// Why the attendance can't be changed.
enum AttendanceReadOnly {
  /// The class was cancelled.
  cancelled,

  /// Only the session's tutor or an owner may mark it.
  notYours,

  /// More than [attendanceEditWindow] after the class.
  windowClosed,
}

/// Everything the attendance screen shows, already decided.
class AttendanceState {
  const new({
    required this.detail,
    required this.timezone,
    required this.rows,
    required this.readOnly,
    required this.saving,
    required this.savedNow,
  });

  /// Students above this get a search field.
  static const searchThreshold = 15;

  final ClassSessionDetail detail;

  /// Markaz timezone; the date is shown in it.
  final String timezone;

  /// By first name, as the API orders the roster.
  final List<AttendanceRow> rows;

  /// Null: the viewer can mark attendance.
  final AttendanceReadOnly? readOnly;

  /// A save is in flight.
  final bool saving;

  /// Saved to the API, nothing changed since: the button says "Saved".
  final bool savedNow;

  bool get canEdit => readOnly == null;

  /// Something differs from what was last saved.
  bool get dirty => rows.any((r) => r.changed);

  bool get showSearch => rows.length > searchThreshold;

  AttendanceSummary get summary =>
      AttendanceSummary.fromStatuses(rows.map((r) => r.status));

  AttendanceState copyWith({
    List<AttendanceRow>? rows,
    bool? saving,
    bool? savedNow,
  }) => AttendanceState(
    detail: detail,
    timezone: timezone,
    rows: rows ?? this.rows,
    readOnly: readOnly,
    saving: saving ?? this.saving,
    savedNow: savedNow ?? this.savedNow,
  );
}

/// How a save ended.
sealed class AttendanceSaveResult {
  const new();
}

/// The API has it.
final class AttendanceSaved extends AttendanceSaveResult {
  const new();
}

/// Offline: queued on the device, sent later by [AttendanceSync].
final class AttendanceQueued extends AttendanceSaveResult {
  const new();
}

/// Refused or failed; nothing was saved and the changes stay on screen.
final class AttendanceSaveFailed extends AttendanceSaveResult {
  const new(this.failure);

  final Failure failure;
}

/// Loads a session's roster for marking, and saves it with one bulk PUT.
class AttendanceNotifier extends AsyncNotifier<AttendanceState> {
  new(this.sessionId);

  final String sessionId;

  static const _defaultTimezone = 'Africa/Nairobi';

  @override
  Future<AttendanceState> build() async {
    initTimeZones();
    // Watch every dependency before the first await.
    final now = ref.watch(clockProvider)().toUtc();
    final meRepo = ref.watch(meRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final attendanceRepo = ref.watch(attendanceRepositoryProvider);
    final store = ref.watch(pendingAttendanceStoreProvider);

    final (meResult, detailResult, rosterResult, pending) = await (
      meRepo.getMe(),
      sessionsRepo.getSession(sessionId),
      attendanceRepo.getAttendance(sessionId),
      store.forSession(sessionId),
    ).wait;
    final me = meResult.getOrThrow();
    final detail = detailResult.getOrThrow();
    final roster = rosterResult.getOrThrow();

    // Marks queued offline count as saved: they are on their way.
    final queued = <String, AttendanceUpsertItem>{
      for (final i in pending?.items ?? const <AttendanceUpsertItem>[])
        i.studentId: i,
    };
    final rows = [
      for (final e in roster.items)
        _row(e.student, e.attendance, queued[e.studentId]),
    ];

    return AttendanceState(
      detail: detail,
      timezone: me.activeMarkaz?.timezone ?? _defaultTimezone,
      rows: rows,
      readOnly: switch (detail) {
        ClassSessionDetail(status: ClassStatus.cancelled) =>
          AttendanceReadOnly.cancelled,
        ClassSessionDetail(canManage: false) => AttendanceReadOnly.notYours,
        _ when !attendanceWindowOpen(detail.endsAt, now) =>
          AttendanceReadOnly.windowClosed,
        _ => null,
      },
      saving: false,
      savedNow: false,
    );
  }

  /// Marks one student.
  void mark(String studentId, AttendanceStatus status) => _edit(
    (rows) => [
      for (final r in rows)
        if (r.studentId == studentId) r.copyWith(status: status) else r,
    ],
  );

  /// Marks every student present.
  void markAllPresent() => _edit(
    (rows) => [
      for (final r in rows) r.copyWith(status: AttendanceStatus.present),
    ],
  );

  /// Sets or (with an empty [note]) clears a marked student's note.
  void setNote(String studentId, String note) {
    final trimmed = note.trim();
    _edit(
      (rows) => [
        for (final r in rows)
          if (r.studentId == studentId && r.status != null)
            r.withNote(trimmed.isEmpty ? null : trimmed)
          else
            r,
      ],
    );
  }

  /// Sends the changed marks (with anything still queued for this session)
  /// in one PUT. Offline, queues them instead.
  Future<AttendanceSaveResult?> save() async {
    final current = state.value;
    if (current == null || !current.canEdit || current.saving) return null;
    if (!current.dirty) return null;

    final repo = ref.read(attendanceRepositoryProvider);
    final store = ref.read(pendingAttendanceStoreProvider);
    final sync = ref.read(attendanceSyncProvider.notifier);
    final updates = ref.read(attendanceUpdatesProvider.notifier);

    final items = [
      for (final r in current.rows)
        if (r.changed && r.status != null)
          AttendanceUpsertItem(
            studentId: r.studentId,
            status: r.status!,
            // Omitted: unchanged; empty: cleared.
            note: r.note == r.savedNote ? null : (r.note ?? ''),
          ),
    ];
    state = AsyncData(current.copyWith(saving: true));

    final queued = await store.forSession(sessionId);
    final body = mergeAttendanceItems(queued?.items ?? const [], items);
    final result = await repo.putAttendance(
      sessionId,
      AttendanceBulkUpsert(items: body),
    );

    switch (result) {
      case Ok(:final value):
        await store.remove(sessionId);
        sync.sent(sessionId);
        updates.put(sessionId, AttendanceSummary.fromRoster(value.items));
        if (!ref.mounted) return const AttendanceSaved();
        final latest = state.value ?? current;
        state = AsyncData(
          latest.copyWith(
            rows: [
              for (final e in value.items) _row(e.student, e.attendance, null),
            ],
            saving: false,
            savedNow: true,
          ),
        );
        return const AttendanceSaved();
      case Err(failure: NetworkFailure()):
        await store.put(sessionId, items);
        sync.queued(sessionId);
        final saved = [for (final r in current.rows) r.asSaved];
        updates.put(
          sessionId,
          AttendanceSummary.fromStatuses(saved.map((r) => r.status)),
        );
        if (!ref.mounted) return const AttendanceQueued();
        state = AsyncData(
          current.copyWith(rows: saved, saving: false, savedNow: false),
        );
        return const AttendanceQueued();
      case Err(:final failure):
        if (ref.mounted) {
          state = AsyncData(current.copyWith(saving: false));
        }
        return AttendanceSaveFailed(failure);
    }
  }

  void _edit(List<AttendanceRow> Function(List<AttendanceRow>) change) {
    final current = state.value;
    if (current == null || !current.canEdit || current.saving) return;
    state = AsyncData(
      current.copyWith(rows: change(current.rows), savedNow: false),
    );
  }

  /// A row from the API's [saved] mark, with a [queued] offline mark laid
  /// over it.
  static AttendanceRow _row(
    UserSummary student,
    Attendance? saved,
    AttendanceUpsertItem? queued,
  ) {
    final status = queued?.status ?? saved?.status;
    final note = switch (queued?.note) {
      null => saved?.note,
      final n when n.trim().isEmpty => null,
      final n => n.trim(),
    };
    return AttendanceRow(
      student: student,
      status: status,
      note: note,
      savedStatus: status,
      savedNote: note,
    );
  }
}

final AsyncNotifierProviderFamily<AttendanceNotifier, AttendanceState, String>
attendanceProvider = AsyncNotifierProvider.autoDispose
    .family<AttendanceNotifier, AttendanceState, String>(
      AttendanceNotifier.new,
    );
