import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Attendance saved in this app run (to the API, or queued offline), as
/// counts by session id. Home and the class screen lay these over what they
/// fetched, so a save shows there at once, without refetching.
class AttendanceUpdates extends Notifier<Map<String, AttendanceSummary>> {
  @override
  Map<String, AttendanceSummary> build() => const {};

  void put(String sessionId, AttendanceSummary summary) =>
      state = {...state, sessionId: summary};
}

final attendanceUpdatesProvider =
    NotifierProvider<AttendanceUpdates, Map<String, AttendanceSummary>>(
      AttendanceUpdates.new,
    );
