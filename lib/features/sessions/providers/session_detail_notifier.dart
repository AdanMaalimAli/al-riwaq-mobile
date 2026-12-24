import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/time/clock.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/attendance/data/attendance_repository.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_updates.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/sessions/data/sessions_repository.dart';
import 'package:al_riwaq/features/sessions/providers/session_updates.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// Who is looking at a covered session.
enum CoverViewer {
  /// The substitute teaching it.
  substitute,

  /// The class group's own tutor.
  classTutor,

  /// Anyone else (an owner).
  other,
}

/// The session is taught by someone other than its class group's tutor.
class CoverInfo {
  const new({
    required this.viewer,
    required this.substituteName,
    required this.classTutorName,
  });

  final CoverViewer viewer;
  final String substituteName;
  final String classTutorName;
}

/// Everything the class screen shows, already decided.
class SessionDetailState {
  const new({
    required this.detail,
    required this.timezone,
    required this.cover,
    required this.canStart,
    required this.startOpensAt,
    required this.canStartNow,
    required this.canEnd,
    required this.meetingUrl,
    required this.showTools,
    required this.canAssess,
    required this.showAttendance,
    required this.attendance,
    required this.pending,
  });

  final ClassSessionDetail detail;

  /// Markaz timezone; every time here is shown in it.
  final String timezone;

  /// Set when a substitute teaches.
  final CoverInfo? cover;

  /// SCHEDULED and the viewer may start it.
  final bool canStart;

  /// [SessionDetailNotifier.startWindow] before the start.
  final DateTime startOpensAt;

  /// [canStart] and the start window is open.
  final bool canStartNow;

  /// LIVE and the viewer may end it.
  final bool canEnd;

  /// Online, LIVE, with a link.
  final Uri? meetingUrl;

  /// Attendance and assessment tools: the viewer manages it and it isn't
  /// cancelled.
  final bool showTools;

  /// New assessment: only the students' class tutor or an owner, so not a
  /// substitute.
  final bool canAssess;

  /// Quick Hifz list, for Hifz classes: a substitute too. The list itself is
  /// read-only when the class's day is out of reach.
  bool get showHifz =>
      showAttendance &&
      detail.classGroup.course.category == CourseCategory.hifz;

  /// The attendance tool, read-only unless [showTools]: anyone who can see
  /// a class that isn't cancelled.
  final bool showAttendance;

  /// Once the class has started, or after a save in this run; null before,
  /// or if it couldn't load.
  final AttendanceSummary? attendance;

  /// Start or end in flight (already shown optimistically).
  final bool pending;

  ClassStatus get status => detail.status;

  bool get readOnly => !detail.canManage;

  List<UserSummary> get students => [
    for (final e in detail.classGroup.enrollments) e.student,
  ];
}

/// Loads one session for its screen, and starts or ends it: the change
/// shows at once (here, on Home and on Schedule) and rolls back if the API
/// refuses it.
class SessionDetailNotifier extends AsyncNotifier<SessionDetailState> {
  new(this.sessionId);

  final String sessionId;

  /// How early a class can be started.
  static const startWindow = Duration(minutes: 15);
  static const _defaultTimezone = 'Africa/Nairobi';

  late String _me;
  late bool _isOwner;
  late String _timezone;
  ClassSessionDetail? _detail;
  AttendanceSummary? _attendance;
  bool _pending = false;
  Timer? _opensTimer;

  @override
  Future<SessionDetailState> build() async {
    initTimeZones();
    ref
      ..watch(clockProvider)
      ..onDispose(() => _opensTimer?.cancel());
    final meRepo = ref.watch(meRepositoryProvider);
    final sessionsRepo = ref.watch(sessionsRepositoryProvider);
    final attendanceRepo = ref.watch(attendanceRepositoryProvider);
    // Attendance saved in this run (here or offline) shows at once.
    ref.listen(attendanceUpdatesProvider, (_, updates) {
      if (updates[sessionId] case final summary?) {
        _attendance = summary;
        if (_detail != null && state.hasValue) _emit();
      }
    });

    final (meResult, detailResult) = await (
      meRepo.getMe(),
      sessionsRepo.getSession(sessionId),
    ).wait;
    final me = meResult.getOrThrow();
    final detail = detailResult.getOrThrow();
    _me = me.user.id;
    _isOwner = me.role == MemberRole.owner;
    _timezone = me.activeMarkaz?.timezone ?? _defaultTimezone;
    _detail = detail;
    _pending = false;
    _attendance =
        ref.read(attendanceUpdatesProvider)[sessionId] ??
        switch (detail.status) {
          ClassStatus.live ||
          ClassStatus.done => await _loadAttendance(attendanceRepo),
          _ => null,
        };

    final snapshot = _snapshot();
    _scheduleWindowOpening(snapshot);
    return snapshot;
  }

  /// SCHEDULED → LIVE. Returns the failure if the API refused (already
  /// rolled back), null otherwise.
  Future<Failure?> start() => _transition(start: true);

  /// LIVE → DONE. Same contract as [start].
  Future<Failure?> end() => _transition(start: false);

  Future<Failure?> _transition({required bool start}) async {
    final before = _detail;
    final current = state.value;
    if (before == null || current == null || _pending) return null;
    if (start ? !current.canStartNow : !current.canEnd) return null;

    final now = ref.read(clockProvider)().toUtc();
    final repo = ref.read(sessionsRepositoryProvider);
    final attendanceRepo = ref.read(attendanceRepositoryProvider);
    final updates = ref.read(sessionUpdatesProvider.notifier);
    final previousUpdate = ref.read(sessionUpdatesProvider)[sessionId];

    // Optimistic: show the change everywhere now.
    final optimistic = start
        ? before.copyWith(
            status: ClassStatus.live,
            startedAt: now,
            updatedAt: now,
          )
        : before.copyWith(
            status: ClassStatus.done,
            endedAt: now,
            updatedAt: now,
          );
    _detail = optimistic;
    _pending = true;
    updates.put(classSessionOf(optimistic));
    _emit();

    final result = start
        ? await repo.startSession(sessionId)
        : await repo.endSession(sessionId);

    switch (result) {
      case Ok(:final value):
        // Lists keep the server's copy even if this screen has closed.
        updates.put(value);
        if (!ref.mounted) return null;
        _detail = optimistic.copyWith(
          status: value.status,
          startedAt: value.startedAt,
          endedAt: value.endedAt,
          updatedAt: value.updatedAt,
        );
        if (value.status == ClassStatus.done) {
          _attendance =
              ref.read(attendanceUpdatesProvider)[sessionId] ??
              await _loadAttendance(attendanceRepo);
          if (!ref.mounted) return null;
        }
        _pending = false;
        _emit();
        return null;
      case Err(:final failure):
        // Roll back everywhere.
        if (previousUpdate == null) {
          updates.remove(sessionId);
        } else {
          updates.put(previousUpdate);
        }
        if (ref.mounted) {
          _detail = before;
          _pending = false;
          _emit();
        }
        return failure;
    }
  }

  void _emit() => state = AsyncData(_snapshot());

  SessionDetailState _snapshot() {
    final d = _detail!;
    final now = ref.read(clockProvider)().toUtc();
    final opensAt = d.startsAt.subtract(startWindow);
    final canStart = d.canManage && d.status == ClassStatus.scheduled;
    final url = d.meetingUrl;
    return SessionDetailState(
      detail: d,
      timezone: _timezone,
      cover: _cover(d),
      canStart: canStart,
      startOpensAt: opensAt,
      canStartNow: canStart && !_pending && !now.isBefore(opensAt),
      canEnd: d.canManage && d.status == ClassStatus.live && !_pending,
      meetingUrl:
          d.status == ClassStatus.live &&
              d.mode == ClassMode.online &&
              url != null
          ? Uri.tryParse(url)
          : null,
      showTools: d.canManage && d.status != ClassStatus.cancelled,
      canAssess:
          d.canManage &&
          d.status != ClassStatus.cancelled &&
          (_isOwner || _me == d.classGroup.tutorId),
      showAttendance: d.status != ClassStatus.cancelled,
      attendance: _attendance,
      pending: _pending,
    );
  }

  CoverInfo? _cover(ClassSessionDetail d) {
    final group = d.classGroup;
    if (d.tutorId == group.tutorId) return null;
    return CoverInfo(
      viewer: _me == d.tutorId
          ? CoverViewer.substitute
          : _me == group.tutorId
          ? CoverViewer.classTutor
          : CoverViewer.other,
      substituteName: _fullName(d.tutor),
      classTutorName: _fullName(group.tutor),
    );
  }

  static String _fullName(UserSummary u) =>
      [u.firstName, u.lastName].whereType<String>().join(' ');

  /// Re-checks the start window when it opens, so the button enables
  /// without leaving the screen.
  void _scheduleWindowOpening(SessionDetailState s) {
    _opensTimer?.cancel();
    if (!s.canStart || s.canStartNow) return;
    final wait = s.startOpensAt.difference(ref.read(clockProvider)().toUtc());
    _opensTimer = Timer(wait, () {
      if (ref.mounted && state.hasValue) _emit();
    });
  }

  /// The roster is one list (the API returns every enrolled student).
  Future<AttendanceSummary?> _loadAttendance(AttendanceRepository repo) async {
    final result = await repo.getAttendance(sessionId);
    // The summary is extra: without it the screen still works.
    return switch (result) {
      Ok(:final value) => AttendanceSummary.fromRoster(value.items),
      Err() => null,
    };
  }
}

final AsyncNotifierProviderFamily<
  SessionDetailNotifier,
  SessionDetailState,
  String
>
sessionDetailProvider = AsyncNotifierProvider.autoDispose
    .family<SessionDetailNotifier, SessionDetailState, String>(
      SessionDetailNotifier.new,
    );
