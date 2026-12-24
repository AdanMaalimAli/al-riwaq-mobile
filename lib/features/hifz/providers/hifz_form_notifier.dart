import 'dart:math';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/hifz/data/hifz_repository.dart';
import 'package:al_riwaq/features/hifz/data/pending_hifz_store.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_draft.dart';
import 'package:al_riwaq/features/hifz/domain/hifz_rules.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_writer.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// The student, the record when editing, and the session when opened from a
/// class: the entry is then for the class's day.
typedef HifzFormArgs = ({
  String studentId,
  String? recordId,
  String? sessionId,
});

class HifzFormState {
  const new({
    required this.me,
    required this.student,
    required this.today,
    required this.defaultDate,
    required this.dateFixed,
    required this.record,
    required this.initial,
    required this.draft,
    this.saving = false,
    this.round = 0,
  });

  final MeResponse me;
  final UserSummary student;

  /// Today's Markaz date.
  final DateTime today;

  /// Date of a new entry: today, or the class's day.
  final DateTime defaultDate;

  /// A substitute logs for the day they cover only.
  final bool dateFixed;

  /// The record being edited; null for a new one.
  final HifzRecord? record;

  /// The form as opened, to tell whether something changed.
  final HifzDraft initial;
  final HifzDraft draft;
  final bool saving;

  /// Goes up with each "Save & add another", so text fields start over.
  final int round;

  bool get dirty => draft != initial;

  bool get canSave => !saving && dirty && draft.isValid;

  /// Days that can be picked, newest first.
  List<DateTime> get dates => [
    for (var i = 0; i <= hifzWindowDays; i++) addDays(today, -i),
  ];

  HifzFormState copyWith({
    HifzDraft? initial,
    HifzDraft? draft,
    bool? saving,
    int? round,
  }) => HifzFormState(
    me: me,
    student: student,
    today: today,
    defaultDate: defaultDate,
    dateFixed: dateFixed,
    record: record,
    initial: initial ?? this.initial,
    draft: draft ?? this.draft,
    saving: saving ?? this.saving,
    round: round ?? this.round,
  );
}

class HifzFormNotifier extends AsyncNotifier<HifzFormState> {
  new(this.args);

  final HifzFormArgs args;

  static const _defaultTimezone = 'Africa/Nairobi';

  /// Sent with a new record, so repeating the same save logs it once. A
  /// changed form is a different save and gets a new key.
  String? _idempotencyKey;

  @override
  Future<HifzFormState> build() async {
    initTimeZones();
    // Watch every dependency before the first await.
    final now = ref.watch(clockProvider)().toUtc();
    final meFuture = ref.watch(meRepositoryProvider).getMe();
    final studentsRepo = ref.watch(studentsRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final hifzRepo = ref.watch(hifzRepositoryProvider);
    final store = ref.watch(pendingHifzStoreProvider);

    final me = (await meFuture).getOrThrow();
    final today = markazDate(
      now,
      me.activeMarkaz?.timezone ?? _defaultTimezone,
    );

    final UserSummary student;
    var defaultDate = today;
    var dateFixed = false;
    if (args.sessionId case final sessionId?) {
      // A substitute can't open the student's profile, so take the student
      // from the class.
      final (sessionResult, hifzResult) = await (
        sessionsRepo.getSession(sessionId),
        hifzRepo.listForSession(sessionId),
      ).wait;
      final group = sessionResult.getOrThrow().classGroup;
      final hifz = hifzResult.getOrThrow();
      if (!hifz.canLog) throw const ForbiddenFailure();
      student = group.enrollments
          .map((e) => e.student)
          .firstWhere(
            (s) => s.id == args.studentId,
            orElse: () => throw const NotFoundFailure(),
          );
      defaultDate = parseIsoDate(hifz.date);
      dateFixed = me.role != MemberRole.owner && group.tutorId != me.user.id;
    } else {
      final detail = (await studentsRepo.getStudent(args.studentId))
          .getOrThrow();
      if (!teachesHifz(detail.enrollments)) throw const ForbiddenFailure();
      student = UserSummary(
        id: detail.id,
        firstName: detail.firstName,
        lastName: detail.lastName,
        imageUrl: detail.imageUrl,
      );
    }

    HifzRecord? record;
    if (args.recordId case final id?) {
      record = (await hifzRepo.getRecord(id)).getOrThrow();
      if (record.studentId != student.id) throw const NotFoundFailure();
      if (!record.canEdit) throw const ForbiddenFailure();
      // An edit queued offline counts as saved: it is on its way.
      final queued = await store.find(PendingHifz.recordKey(id));
      if (queued?.operation == HifzOperation.update) {
        record = queued!.patch.applyTo(record);
      }
    }
    final draft = record == null
        ? HifzDraft(date: defaultDate)
        : HifzDraft.of(record);
    return HifzFormState(
      me: me,
      student: student,
      today: today,
      defaultDate: defaultDate,
      dateFixed: dateFixed,
      record: record,
      initial: draft,
      draft: draft,
    );
  }

  /// Changes the form.
  void edit(HifzDraft Function(HifzDraft draft) change) {
    final current = state.value;
    if (current == null || current.saving) return;
    final draft = change(current.draft);
    if (draft == current.draft) return;
    _idempotencyKey = null;
    state = AsyncData(current.copyWith(draft: draft));
  }

  /// Saves. With [addAnother] the form then starts over, keeping the type.
  Future<HifzWriteResult?> save({bool addAnother = false}) async {
    final current = state.value;
    if (current == null || !current.canSave) return null;
    state = AsyncData(current.copyWith(saving: true));
    final writer = ref.read(hifzWriterProvider);
    final result = switch (current.record) {
      null => await writer.create(
        args.studentId,
        current.draft.toCreate(),
        idempotencyKey: _idempotencyKey ??= _newKey(),
        me: current.me,
      ),
      final record => await writer.update(
        record,
        current.draft.patchFrom(current.initial),
      ),
    };
    if (!ref.mounted) return result;
    if (result is HifzWriteFailed) {
      state = AsyncData(current);
    } else {
      _idempotencyKey = null;
      final next = addAnother
          ? HifzDraft(date: current.defaultDate, type: current.draft.type)
          : current.draft;
      state = AsyncData(
        current.copyWith(
          initial: next,
          draft: next,
          round: current.round + (addAnother ? 1 : 0),
        ),
      );
    }
    return result;
  }

  static String _newKey() {
    final random = Random.secure();
    return [
      for (var i = 0; i < 16; i++)
        random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ].join();
  }
}

final AsyncNotifierProviderFamily<HifzFormNotifier, HifzFormState, HifzFormArgs>
hifzFormProvider = AsyncNotifierProvider.autoDispose
    .family<HifzFormNotifier, HifzFormState, HifzFormArgs>(
      HifzFormNotifier.new,
    );
