import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';

/// Signed in as Ahmed Hassan at Al-Noor Islamic Academy, with the role of
/// `db.membership` (TUTOR in the seed).
class MockMeRepository extends MockRepository implements MeRepository {
  new(this.db, {super.latency});

  final MockDb db;

  @override
  Future<Result<MeResponse>> getMe() => run(
    () => MeResponse(
      user: db.users[MockDb.tutorId]!,
      memberships: [db.membership, ...db.otherMemberships]
        ..sort((a, b) => a.markaz.name.compareTo(b.markaz.name)),
      activeMarkaz: db.markaz,
      role: db.membership.role,
      restriction: db.restriction,
    ),
  );
}
