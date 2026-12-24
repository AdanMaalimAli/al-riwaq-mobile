import 'package:al_riwaq/core/api/api_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _pendingPrefix = 'pending:';

/// Local id of a new assessment queued under [key], until the API gives it
/// a real one.
String pendingAssessmentId(String key) => '$_pendingPrefix$key';

/// Created offline and not sent yet, so it can't be opened.
bool isPendingAssessment(Assessment a) => a.id.startsWith(_pendingPrefix);

/// Assessments saved in this app run (to the API, or queued offline), by id.
/// Home and the student screens lay these over what they fetched, so a save
/// shows there at once, without refetching.
class AssessmentUpdates extends Notifier<Map<String, Assessment>> {
  @override
  Map<String, Assessment> build() => const {};

  /// Adds [a]; [replaces] is the pending id it was queued under.
  void put(Assessment a, {String? replaces}) =>
      state = {...state, a.id: a}..remove(replaces);

  /// The API refused it.
  void remove(String id) => state = {...state}..remove(id);
}

final assessmentUpdatesProvider =
    NotifierProvider<AssessmentUpdates, Map<String, Assessment>>(
      AssessmentUpdates.new,
    );

/// [fetched] with this run's [updates] for [studentId], newest first. The
/// more recently updated version of an assessment wins.
List<Assessment> applyAssessmentUpdates(
  List<Assessment> fetched,
  Map<String, Assessment> updates, {
  required String studentId,
}) {
  final byId = {for (final a in fetched) a.id: a};
  for (final u in updates.values) {
    if (u.studentId != studentId) continue;
    final current = byId[u.id];
    if (current == null || !current.updatedAt.isAfter(u.updatedAt)) {
      byId[u.id] = u;
    }
  }
  return byId.values.toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
}
