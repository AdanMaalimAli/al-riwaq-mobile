import 'package:al_riwaq/core/api/api_client.dart';
import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';

class ApiPeopleRepository implements PeopleRepository {
  const new(this._api);

  final ApiClient _api;

  @override
  Future<Result<TutorPage>> listTutors({String? cursor, int limit = 20}) =>
      guard(
        () async => TutorPage.fromJson(
          await _api.get('/tutors', query: {'cursor': cursor, 'limit': limit}),
        ),
      );

  @override
  Future<Result<ParentPage>> listParents({String? cursor, int limit = 20}) =>
      guard(
        () async => ParentPage.fromJson(
          await _api.get('/parents', query: {'cursor': cursor, 'limit': limit}),
        ),
      );

  @override
  Future<Result<InvitationPage>> listInvitations({
    InvitationStatus? status,
    String? cursor,
    int limit = 20,
  }) => guard(
    () async => InvitationPage.fromJson(
      await _api.get(
        '/invitations',
        query: {
          'status': status?.name.toUpperCase(),
          'cursor': cursor,
          'limit': limit,
        },
      ),
    ),
  );

  @override
  Future<Result<Invitation>> createInvitation(
    InvitationCreate body, {
    required String idempotencyKey,
  }) => guard(
    () async => Invitation.fromJson(
      await _api.post(
        '/invitations',
        body: body.toJson(),
        idempotencyKey: idempotencyKey,
      ),
    ),
  );

  @override
  Future<Result<Invitation>> resendInvitation(String invitationId) => guard(
    () async => Invitation.fromJson(
      await _api.post('/invitations/$invitationId/resend'),
    ),
  );

  @override
  Future<Result<void>> revokeInvitation(String invitationId) =>
      guard(() async => await _api.delete('/invitations/$invitationId'));

  @override
  Future<Result<Guardian>> linkGuardian(GuardianCreate body) => guard(
    () async =>
        Guardian.fromJson(await _api.post('/guardians', body: body.toJson())),
  );

  @override
  Future<Result<void>> unlinkGuardian(String guardianId) =>
      guard(() async => await _api.delete('/guardians/$guardianId'));
}
