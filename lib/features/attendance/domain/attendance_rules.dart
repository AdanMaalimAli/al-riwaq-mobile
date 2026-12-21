import 'package:al_riwaq/core/api/api_models.dart';

/// How long after a class its attendance can still be changed. The API
/// enforces the same limit (409 after it).
const attendanceEditWindow = Duration(days: 7);

/// Whether attendance for a session ending at [endsAt] can still be changed
/// at [now].
bool attendanceWindowOpen(DateTime endsAt, DateTime now) =>
    !now.isAfter(endsAt.add(attendanceEditWindow));

/// Present, absent, late and excused counts for one session.
class AttendanceSummary {
  const new({
    required this.present,
    required this.absent,
    required this.late,
    required this.excused,
    required this.total,
  });

  /// Counts [statuses] (null = not marked) out of [total] students.
  factory fromStatuses(Iterable<AttendanceStatus?> statuses) {
    var (present, absent, late, excused, total) = (0, 0, 0, 0, 0);
    for (final s in statuses) {
      total++;
      switch (s) {
        case AttendanceStatus.present:
          present++;
        case AttendanceStatus.absent:
          absent++;
        case AttendanceStatus.late:
          late++;
        case AttendanceStatus.excused:
          excused++;
        case null:
          break;
      }
    }
    return AttendanceSummary(
      present: present,
      absent: absent,
      late: late,
      excused: excused,
      total: total,
    );
  }

  /// The roster as the API returns it.
  factory fromRoster(Iterable<AttendanceRosterEntry> roster) =>
      AttendanceSummary.fromStatuses(roster.map((e) => e.attendance?.status));

  final int present;
  final int absent;
  final int late;
  final int excused;
  final int total;

  /// Present or late.
  int get attended => present + late;

  int get marked => present + absent + late + excused;

  int get notMarked => total - marked;

  /// False when no one was marked.
  bool get taken => marked > 0;
}
