import 'dart:async';

import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';

/// The mock, where start and end can be held (until [release]) and made to
/// fail with [failure].
class GatedSessions extends MockSessionsRepository {
  new(super.db) : super(latency: Duration.zero);

  /// Returned by start and end instead of calling the mock.
  Failure? failure;

  /// When set, start and end wait for [release].
  Completer<void>? gate;

  void hold() => gate = Completer<void>();

  void release() => gate?.complete();

  @override
  Future<Result<ClassSession>> startSession(String sessionId) =>
      _gated(() => super.startSession(sessionId));

  @override
  Future<Result<ClassSession>> endSession(String sessionId) =>
      _gated(() => super.endSession(sessionId));

  Future<Result<ClassSession>> _gated(
    Future<Result<ClassSession>> Function() call,
  ) async {
    await gate?.future;
    if (failure case final f?) return Err(f);
    return await call();
  }
}

/// Seeded sessions used in the class screen tests (Monday 14 Dec week).
abstract final class Sessions {
  /// Monday 16:30–17:15 Nairobi, online, with a lesson and a link.
  static const mondayTajweed = 'session_class_tajweed_a_20261214';

  /// Monday 06:30, in person, DONE at `mondayNow`, no lesson.
  static const mondayHifzA = 'session_class_hifz_a_20261214';

  /// Thursday 10:00: Ahmed covers Omar's Group C.
  static const thursdayCover = 'session_class_hifz_c_20261217';

  /// Friday's Tajweed, CANCELLED ("Tutor travelling").
  static const fridayCancelled = 'session_class_tajweed_a_20261218';
}

/// Makes [id] taught by Omar, so Ahmed (its class tutor) sees it read-only.
void coverBy(MockDb db, String id) =>
    db.sessions[id] = db.sessions[id]!.copyWith(tutorId: MockDb.otherTutorId);
