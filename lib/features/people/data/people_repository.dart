import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/people/data/mock_people_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// `/tutors`, `/parents`, `/guardians` and `/invitations`, all for owners.
abstract interface class PeopleRepository {
  /// Everyone who can teach (owners too), by name.
  Future<Result<TutorPage>> listTutors({String? cursor, int limit = 20});

  Future<Result<ParentPage>> listParents({String? cursor, int limit = 20});

  /// Newest first. [status] null: all of them.
  Future<Result<InvitationPage>> listInvitations({
    InvitationStatus? status,
    String? cursor,
    int limit = 20,
  });

  /// [idempotencyKey]: send the same key when retrying the same invitation.
  Future<Result<Invitation>> createInvitation(
    InvitationCreate body, {
    required String idempotencyKey,
  });

  /// Sends the email again; it is valid for 30 more days.
  Future<Result<Invitation>> resendInvitation(String invitationId);

  Future<Result<void>> revokeInvitation(String invitationId);

  /// Linking the same two again changes nothing.
  Future<Result<Guardian>> linkGuardian(GuardianCreate body);

  Future<Result<void>> unlinkGuardian(String guardianId);
}

final peopleRepositoryProvider = Provider<PeopleRepository>(
  (ref) => MockPeopleRepository(ref.watch(mockDbProvider)),
);
