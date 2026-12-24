import 'package:al_riwaq/core/api/api_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Progress returned by saves in this app run, by progress id. The Students
/// list and the profile lay it over what they fetched.
class ProgressUpdates extends Notifier<Map<String, StudentProgress>> {
  @override
  Map<String, StudentProgress> build() => const {};

  void put(StudentProgress progress) =>
      state = {...state, progress.id: progress};
}

final progressUpdatesProvider =
    NotifierProvider<ProgressUpdates, Map<String, StudentProgress>>(
      ProgressUpdates.new,
    );

/// [fetched] with [updates], unless what was fetched is newer.
List<StudentProgress> mergeProgress(
  List<StudentProgress> fetched,
  Map<String, StudentProgress> updates,
) => [
  for (final p in fetched)
    switch (updates[p.id]) {
      final u? when !p.updatedAt.isAfter(u.updatedAt) => u,
      _ => p,
    },
];

Student applyProgressUpdates(
  Student student,
  Map<String, StudentProgress> updates,
) => student.copyWith(progress: mergeProgress(student.progress, updates));
