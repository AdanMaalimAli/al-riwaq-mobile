import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';

/// Signed in as tutor Ahmed Hassan at Al-Noor Islamic Academy.
class MockMeRepository extends MockRepository implements MeRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<MeResponse>> getMe() => run(
    () => MeResponse(
      user: db.users[MockDb.tutorId]!,
      memberships: [db.membership],
      activeMarkaz: db.markaz,
      role: MemberRole.tutor,
    ),
  );
}
