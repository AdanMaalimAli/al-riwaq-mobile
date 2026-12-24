import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_updates.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/students/providers/progress_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

const _defaultTimezone = 'Africa/Nairobi';

/// Everything the Student profile shows.
class StudentProfileState {
  const new({
    required this.student,
    required this.timezone,
    required this.latestAssessments,
    required this.hifzToday,
  });

  final StudentDetail student;

  /// Markaz timezone; dates are Markaz days.
  final String timezone;

  /// Newest first, at most [StudentProfileNotifier.latestCount].
  final List<Assessment> latestAssessments;

  /// Today's Hifz log, newest first; null when the viewer doesn't teach the
  /// student Hifz.
  final List<HifzRecord>? hifzToday;

  List<Guardian> get guardians => student.parentLinks;

  /// The number "Call parent" dials: the first parent who has one.
  String? get parentPhone => guardians
      .map((g) => g.parent.phone?.trim())
      .whereType<String>()
      .where((p) => p.isNotEmpty)
      .firstOrNull;

  /// Percent of marked classes attended; null when none were marked.
  int? get attendanceRate => student.markedLast30Days == 0
      ? null
      : (student.attendedLast30Days * 100 / student.markedLast30Days).round();
}

class StudentProfileNotifier extends AsyncNotifier<StudentProfileState> {
  new(this.studentId);

  static const latestCount = 3;

  final String studentId;

  @override
  Future<StudentProfileState> build() async {
    initTimeZones();
    final meFuture = ref.watch(meRepositoryProvider).getMe();
    final studentFuture = ref
        .watch(studentsRepositoryProvider)
        .getStudent(studentId);
    final assessmentsFuture = ref
        .watch(assessmentsRepositoryProvider)
        .listAssessments(studentId: studentId, limit: latestCount);
    final hifzRepo = ref.watch(hifzRepositoryProvider);
    final now = ref.watch(clockProvider)().toUtc();
    // An assessment or Hifz entry saved elsewhere: recompute, no refetch.
    StudentProfileState Function()? compose;
    void recompose() {
      final c = compose;
      if (c != null && state.hasValue) state = AsyncData(c());
    }

    ref
      ..listen(assessmentUpdatesProvider, (_, _) => recompose())
      ..listen(hifzUpdatesProvider, (_, _) => recompose())
      ..listen(progressUpdatesProvider, (_, _) => recompose());

    final me = (await meFuture).getOrThrow();
    final timezone = me.activeMarkaz?.timezone ?? _defaultTimezone;
    final today = isoDate(markazDate(now, timezone));
    final student = (await studentFuture).getOrThrow();
    final assessments = (await assessmentsFuture).getOrThrow();
    final hifz = teachesHifz(student.enrollments)
        ? (await hifzRepo.listForStudent(
            studentId,
            from: today,
            to: today,
            limit: 100,
          )).getOrThrow().items
        : null;
    compose = () => StudentProfileState(
      student: student.copyWith(
        progress: mergeProgress(
          student.progress,
          ref.read(progressUpdatesProvider),
        ),
      ),
      timezone: timezone,
      hifzToday: hifz == null
          ? null
          : applyHifzUpdates(
              hifz,
              ref.read(hifzUpdatesProvider),
              where: (r) => r.studentId == studentId && r.date == today,
            ),
      latestAssessments: applyAssessmentUpdates(
        assessments.items,
        ref.read(assessmentUpdatesProvider),
        studentId: studentId,
      ).take(latestCount).toList(),
    );
    return compose();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final AsyncNotifierProviderFamily<
  StudentProfileNotifier,
  StudentProfileState,
  String
>
studentProfileProvider = AsyncNotifierProvider.autoDispose
    .family<StudentProfileNotifier, StudentProfileState, String>(
      StudentProfileNotifier.new,
    );

/// All assessments of one student ("See all").
class StudentAssessmentsState {
  const new({required this.assessments, required this.timezone});

  /// Newest first.
  final List<Assessment> assessments;
  final String timezone;
}

class StudentAssessmentsNotifier
    extends AsyncNotifier<StudentAssessmentsState> {
  new(this.studentId);

  final String studentId;

  @override
  Future<StudentAssessmentsState> build() async {
    initTimeZones();
    final meFuture = ref.watch(meRepositoryProvider).getMe();
    final repo = ref.watch(assessmentsRepositoryProvider);
    final assessmentsFuture = collectPages<Assessment>((cursor) async {
      final page = await repo.listAssessments(
        studentId: studentId,
        cursor: cursor,
        limit: 100,
      );
      return switch (page) {
        Ok(:final value) => Ok((value.items, value.nextCursor)),
        Err(:final failure) => Err(failure),
      };
    });
    StudentAssessmentsState Function()? compose;
    ref.listen(assessmentUpdatesProvider, (_, _) {
      final c = compose;
      if (c != null && state.hasValue) state = AsyncData(c());
    });

    final me = (await meFuture).getOrThrow();
    final assessments = (await assessmentsFuture).getOrThrow();
    compose = () => StudentAssessmentsState(
      assessments: applyAssessmentUpdates(
        assessments,
        ref.read(assessmentUpdatesProvider),
        studentId: studentId,
      ),
      timezone: me.activeMarkaz?.timezone ?? _defaultTimezone,
    );
    return compose();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } on Object {
      // Shown by the error state.
    }
  }
}

final AsyncNotifierProviderFamily<
  StudentAssessmentsNotifier,
  StudentAssessmentsState,
  String
>
studentAssessmentsProvider = AsyncNotifierProvider.autoDispose
    .family<StudentAssessmentsNotifier, StudentAssessmentsState, String>(
      StudentAssessmentsNotifier.new,
    );
