import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/sessions/data/mock_sessions_repository.dart';

/// The mock, counting calls; fails the first [failures] calls with a 500
/// and adds [extra] sessions to every answer (as an API might, e.g. for an
/// owner).
class FakeSessions extends MockSessionsRepository {
  new(super.db, {this.failures = 0, this.extra = const []})
    : super(latency: Duration.zero);

  int failures;
  final List<ClassSession> extra;
  int calls = 0;

  @override
  Future<Result<ClassSessionPage>> listSessions({
    required DateTime from,
    required DateTime to,
    String? classGroupId,
    List<ClassStatus>? status,
    String? cursor,
    int limit = 20,
  }) async {
    calls++;
    if (failures > 0) {
      failures--;
      return const Err(ServerFailure(code: 'INTERNAL', statusCode: 500));
    }
    final result = await super.listSessions(
      from: from,
      to: to,
      classGroupId: classGroupId,
      status: status,
      cursor: cursor,
      limit: limit,
    );
    if (result case Ok(:final value) when extra.isNotEmpty) {
      return Ok(
        ClassSessionPage(
          items: [
            ...value.items,
            ...extra.where(
              (s) => !s.startsAt.isBefore(from) && s.startsAt.isBefore(to),
            ),
          ],
          nextCursor: value.nextCursor,
        ),
      );
    }
    return result;
  }
}

/// A copy of seeded session [id] moved to [startsAt] (UTC), keeping its
/// length, under a new id.
ClassSession movedSession(
  MockDb db,
  String id,
  DateTime startsAt, {
  String? newId,
  String? tutorId,
}) {
  final s = db.sessions[id]!;
  return s.copyWith(
    id: newId ?? '${id}_moved',
    startsAt: startsAt,
    endsAt: startsAt.add(s.endsAt.difference(s.startsAt)),
    status: ClassStatus.scheduled,
    tutorId: tutorId ?? s.tutorId,
  );
}
