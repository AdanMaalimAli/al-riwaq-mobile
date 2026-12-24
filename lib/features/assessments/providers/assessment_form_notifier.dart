import 'dart:math';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/data/assessments_repository.dart';
import 'package:al_riwaq/features/assessments/data/pending_assessment_store.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_draft.dart';
import 'package:al_riwaq/features/assessments/domain/assessment_patch.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// What the form was opened for: an existing assessment, or a new one with
/// the student or the class filled in.
typedef AssessmentFormArgs = ({
  String? assessmentId,
  String? studentId,
  String? sessionId,
});

class AssessmentFormState {
  const new({
    required this.me,
    required this.timezone,
    required this.students,
    required this.session,
    required this.assessment,
    required this.initial,
    required this.draft,
    this.saving = false,
  });

  final MeResponse me;

  /// Markaz timezone; dates are Markaz days.
  final String timezone;

  /// Who can be picked: the tutor's students, or those of [session]'s
  /// class. Empty when editing (the student can't change).
  final List<Student> students;

  /// The class it is recorded for, when opened from one.
  final ClassSessionDetail? session;

  /// The assessment being viewed or edited; null for a new one.
  final Assessment? assessment;

  /// The form as opened, to tell whether something changed.
  final AssessmentDraft initial;
  final AssessmentDraft draft;
  final bool saving;

  bool get isNew => assessment == null;

  bool get canEdit => assessment?.canEdit ?? true;

  bool get dirty => draft != initial;

  bool get canSave => canEdit && !saving && dirty && draft.isValid;

  Student? get pickedStudent =>
      students.where((s) => s.id == draft.studentId).firstOrNull;

  /// First and last name of the chosen student; null until one is chosen.
  (String?, String?)? get studentName => switch ((assessment, pickedStudent)) {
    (final a?, _) => (a.student.firstName, a.student.lastName),
    (null, final s?) => (s.firstName, s.lastName),
    _ => null,
  };

  /// The class's course, or the student's only course. With several courses
  /// and no class it isn't known, and the assessment has none.
  String? get courseId {
    if (session case final s?) return s.classGroup.courseId;
    final courses = {
      for (final e in pickedStudent?.enrollments ?? const <StudentEnrollment>[])
        e.classGroup.courseId,
    };
    return courses.length == 1 ? courses.single : null;
  }

  AssessmentFormState copyWith({
    AssessmentDraft? initial,
    AssessmentDraft? draft,
    bool? saving,
  }) => AssessmentFormState(
    me: me,
    timezone: timezone,
    students: students,
    session: session,
    assessment: assessment,
    initial: initial ?? this.initial,
    draft: draft ?? this.draft,
    saving: saving ?? this.saving,
  );
}

/// How a save ended.
sealed class AssessmentSaveResult {
  const new();
}

/// The API has it.
final class AssessmentSaved extends AssessmentSaveResult {
  const new();
}

/// Offline: queued on the device, sent later by [AssessmentSync].
final class AssessmentQueued extends AssessmentSaveResult {
  const new();
}

/// Refused or failed; nothing was saved and the form stays as it is.
final class AssessmentSaveFailed extends AssessmentSaveResult {
  const new(this.failure);

  final Failure failure;
}

class AssessmentFormNotifier extends AsyncNotifier<AssessmentFormState> {
  new(this.args);

  final AssessmentFormArgs args;

  static const _defaultTimezone = 'Africa/Nairobi';

  /// Sent with a new assessment, so repeating the same save records it once.
  /// A changed form is a different save and gets a new key.
  String? _idempotencyKey;

  @override
  Future<AssessmentFormState> build() async {
    initTimeZones();
    // Watch every dependency before the first await.
    final meRepo = ref.watch(meRepositoryProvider);
    final studentsRepo = ref.watch(studentsRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final assessmentsRepo = ref.watch(assessmentsRepositoryProvider);
    final store = ref.watch(pendingAssessmentStoreProvider);
    final now = ref.watch(clockProvider)().toUtc();

    final me = (await meRepo.getMe()).getOrThrow();
    final timezone = me.activeMarkaz?.timezone ?? _defaultTimezone;

    if (args.assessmentId case final id?) {
      final fetched = (await assessmentsRepo.getAssessment(id)).getOrThrow();
      // An edit queued offline counts as saved: it is on its way.
      final queued = await store.find(PendingAssessment.editKey(id));
      final assessment =
          queued?.patch.applyTo(fetched, updatedAt: now) ?? fetched;
      final draft = AssessmentDraft.of(assessment);
      return AssessmentFormState(
        me: me,
        timezone: timezone,
        students: const [],
        session: null,
        assessment: assessment,
        initial: draft,
        draft: draft,
      );
    }

    final session = switch (args.sessionId) {
      final id? => (await sessionsRepo.getSession(id)).getOrThrow(),
      null => null,
    };
    final students = (await collectPages<Student>((cursor) async {
      final page = await studentsRepo.listStudents(
        classGroupId: session?.classGroup.id,
        cursor: cursor,
        limit: 100,
      );
      return switch (page) {
        Ok(:final value) => Ok((value.items, value.nextCursor)),
        Err(:final failure) => Err(failure),
      };
    })).getOrThrow();
    final studentId = args.studentId;
    if (studentId != null && !students.any((s) => s.id == studentId)) {
      throw const NotFoundFailure();
    }
    final draft = AssessmentDraft(studentId: studentId);
    return AssessmentFormState(
      me: me,
      timezone: timezone,
      students: students,
      session: session,
      assessment: null,
      initial: draft,
      draft: draft,
    );
  }

  /// Changes the form.
  void edit(AssessmentDraft Function(AssessmentDraft draft) change) {
    final current = state.value;
    if (current == null || !current.canEdit || current.saving) return;
    final draft = change(current.draft);
    if (draft == current.draft) return;
    _idempotencyKey = null;
    state = AsyncData(current.copyWith(draft: draft));
  }

  /// Another surah; none clears the ayat too.
  void setSurah(int? surah) => edit(
    (d) => surah == null
        ? d.copyWith(surah: null, ayahFrom: null, ayahTo: null)
        : d.copyWith(surah: surah),
  );

  /// Rates [criterion]; the same score again clears it.
  void rate(String criterion, int score) => edit((d) {
    final scores = {...d.scores};
    if (scores[criterion] == score) {
      scores.remove(criterion);
    } else {
      scores[criterion] = score;
    }
    return d.copyWith(scores: scores);
  });

  /// Creates or updates it. Offline, queues it instead.
  Future<AssessmentSaveResult?> save() async {
    final current = state.value;
    if (current == null || !current.canSave) return null;
    state = AsyncData(current.copyWith(saving: true));
    final result = current.assessment == null
        ? await _create(current)
        : await _update(current, current.assessment!);
    if (ref.mounted) {
      state = AsyncData(
        result is AssessmentSaveFailed
            ? current
            : current.copyWith(initial: current.draft),
      );
    }
    return result;
  }

  Future<AssessmentSaveResult> _create(AssessmentFormState form) async {
    final store = ref.read(pendingAssessmentStoreProvider);
    final sync = ref.read(assessmentSyncProvider.notifier);
    final updates = ref.read(assessmentUpdatesProvider.notifier);
    final now = ref.read(clockProvider)().toUtc();
    final key = _idempotencyKey ??= _newKey();
    final body = form.draft.toCreate(
      courseId: form.courseId,
      sessionId: form.session?.id,
    );

    final result = await ref
        .read(assessmentsRepositoryProvider)
        .createAssessment(body, idempotencyKey: key);
    switch (result) {
      case Ok(:final value):
        updates.put(value);
        return const AssessmentSaved();
      case Err(failure: NetworkFailure()):
        await store.put(PendingAssessment.create(key, body, queuedAt: now));
        updates.put(_local(form, body, pendingAssessmentId(key), now));
        sync.queued(key);
        return const AssessmentQueued();
      case Err(:final failure):
        return AssessmentSaveFailed(failure);
    }
  }

  Future<AssessmentSaveResult> _update(
    AssessmentFormState form,
    Assessment before,
  ) async {
    final repo = ref.read(assessmentsRepositoryProvider);
    final store = ref.read(pendingAssessmentStoreProvider);
    final sync = ref.read(assessmentSyncProvider.notifier);
    final updates = ref.read(assessmentUpdatesProvider.notifier);
    final now = ref.read(clockProvider)().toUtc();
    final key = PendingAssessment.editKey(before.id);

    // Anything still queued for it goes along, older changes first.
    final changes = form.draft.patchFrom(form.initial);
    final queued = await store.find(key);
    final patch = queued?.patch.merge(changes) ?? changes;
    // Only spaces in the notes changed: nothing to send.
    if (patch.isEmpty) return const AssessmentSaved();

    final result = await repo.updateAssessment(
      before.id,
      patch.body,
      clear: patch.clear,
    );
    switch (result) {
      case Ok(:final value):
        await store.remove(key);
        sync.sent(key);
        updates.put(value);
        return const AssessmentSaved();
      case Err(failure: NetworkFailure()):
        await store.put(
          PendingAssessment.edit(
            before.id,
            patch,
            queuedAt: queued?.queuedAt ?? now,
          ),
        );
        updates.put(patch.applyTo(before, updatedAt: now));
        sync.queued(key);
        return const AssessmentQueued();
      case Err(:final failure):
        return AssessmentSaveFailed(failure);
    }
  }

  /// The queued assessment as the lists show it until it is sent.
  static Assessment _local(
    AssessmentFormState form,
    AssessmentCreate body,
    String id,
    DateTime now,
  ) {
    final student = form.pickedStudent!;
    final user = form.me.user;
    return Assessment(
      id: id,
      markazId: form.me.activeMarkaz?.id ?? '',
      studentId: student.id,
      tutorId: user.id,
      courseId: body.courseId,
      sessionId: body.sessionId,
      type: body.type,
      title: null,
      surah: body.surah,
      ayahFrom: body.ayahFrom,
      ayahTo: body.ayahTo,
      grade: body.grade,
      notes: body.notes,
      sharedWithParent: body.sharedWithParent,
      createdAt: now,
      updatedAt: now,
      student: UserSummary(
        id: student.id,
        firstName: student.firstName,
        lastName: student.lastName,
        imageUrl: student.imageUrl,
      ),
      tutor: UserSummary(
        id: user.id,
        firstName: user.firstName,
        lastName: user.lastName,
        imageUrl: user.imageUrl,
      ),
      scores: localScores(id, body.scores ?? const []),
      canEdit: true,
    );
  }

  static String _newKey() {
    final random = Random.secure();
    return [
      for (var i = 0; i < 16; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }
}

final AsyncNotifierProviderFamily<
  AssessmentFormNotifier,
  AssessmentFormState,
  AssessmentFormArgs
>
assessmentFormProvider = AsyncNotifierProvider.autoDispose
    .family<AssessmentFormNotifier, AssessmentFormState, AssessmentFormArgs>(
      AssessmentFormNotifier.new,
    );
