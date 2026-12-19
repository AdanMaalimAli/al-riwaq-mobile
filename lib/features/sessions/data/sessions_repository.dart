import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `GET /sessions`, `POST /sessions/:id/start`, `POST /sessions/:id/end`.
abstract interface class SessionsRepository {
  /// Sessions starting in `[from, to)` (UTC instants), ordered by start.
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  });

  /// SCHEDULED → LIVE. Already LIVE: returned unchanged.
  Future<Result<ClassSession>> startSession(String sessionId);

  /// LIVE → DONE. Already DONE: returned unchanged.
  Future<Result<ClassSession>> endSession(String sessionId);
}

final sessionsRepositoryProvider = Provider<SessionsRepository>(
  (ref) => MockSessionsRepository(ref.watch(mockDbProvider)),
);
