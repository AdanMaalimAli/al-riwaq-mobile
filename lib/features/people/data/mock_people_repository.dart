import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';

class MockPeopleRepository extends MockRepository implements PeopleRepository {
  const new(this.db, {super.latency});

  final MockDb db;

  static const _validFor = Duration(days: 30);

  @override
  Future<Result<TutorPage>> listTutors({String? cursor, int limit = 20}) => run(
    () {
      _checkOwner();
      final page = paginate(
        _byName([
          for (final id in [MockDb.tutorId, MockDb.otherTutorId]) ?db.users[id],
        ]),
        cursor: cursor,
        limit: limit,
      );
      return TutorPage(
        items: [for (final u in page.items) _tutor(u)],
        nextCursor: page.nextCursor,
      );
    },
  );

  @override
  Future<Result<ParentPage>> listParents({String? cursor, int limit = 20}) =>
      run(() {
        _checkOwner();
        final page = paginate(
          _byName([for (final id in db.parentIds) db.users[id]!]),
          cursor: cursor,
          limit: limit,
        );
        return ParentPage(
          items: [for (final u in page.items) _parent(u)],
          nextCursor: page.nextCursor,
        );
      });

  @override
  Future<Result<InvitationPage>> listInvitations({
    InvitationStatus? status,
    String? cursor,
    int limit = 20,
  }) => run(() {
    _checkOwner();
    final all = [
      for (final i in db.invitations.values)
        if (status == null || db.invitationStatus(i) == status) _view(i),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final page = paginate(all, cursor: cursor, limit: limit);
    return InvitationPage(items: page.items, nextCursor: page.nextCursor);
  });

  @override
  Future<Result<Invitation>> createInvitation(
    InvitationCreate body, {
    required String idempotencyKey,
  }) => run(() {
    _checkOwner();
    if (db.idempotencyKeys[idempotencyKey] case final id?) return _find(id);
    final email = body.email.toLowerCase();
    if (body.studentId case final studentId?) {
      if (body.role != InvitedRole.parent) {
        throw validationFailure('studentId is only for parents');
      }
      _checkStudent(studentId);
    }
    if (db.users.values.any((u) => u.email == email)) {
      throw conflictFailure('This person is a member already.');
    }
    if (db.pendingInvitations.any((i) => i.email == email)) {
      throw conflictFailure('This person has a pending invitation.');
    }
    if (body.role == InvitedRole.tutor) _checkLimit();
    final now = db.clock();
    final invitation = Invitation(
      id: db.newId('invitation'),
      email: email,
      role: switch (body.role) {
        InvitedRole.tutor => MemberRole.tutor,
        InvitedRole.student => MemberRole.student,
        InvitedRole.parent => MemberRole.parent,
      },
      studentId: body.studentId,
      status: InvitationStatus.pending,
      invitedById: MockDb.tutorId,
      expiresAt: now.add(_validFor),
      createdAt: now,
    );
    db.idempotencyKeys[idempotencyKey] = invitation.id;
    return db.invitations[invitation.id] = invitation;
  });

  @override
  Future<Result<Invitation>> resendInvitation(String invitationId) => run(() {
    _checkOwner();
    final invitation = _find(invitationId);
    if (invitation.status
        case InvitationStatus.accepted || InvitationStatus.revoked) {
      throw conflictFailure('The invitation was answered or revoked.');
    }
    // A pending one is counted already.
    if (invitation.status == InvitationStatus.expired &&
        invitation.role == MemberRole.tutor) {
      _checkLimit();
    }
    return db.invitations[invitationId] = invitation.copyWith(
      status: InvitationStatus.pending,
      expiresAt: db.clock().add(_validFor),
    );
  });

  @override
  Future<Result<void>> revokeInvitation(String invitationId) => run(() {
    _checkOwner();
    final invitation = _find(invitationId);
    if (invitation.status == InvitationStatus.accepted) {
      throw conflictFailure('The invitation was accepted already.');
    }
    db.invitations[invitationId] = invitation.copyWith(
      status: InvitationStatus.revoked,
    );
  });

  @override
  Future<Result<Guardian>> linkGuardian(GuardianCreate body) => run(() {
    _checkOwner();
    if (!db.parentIds.contains(body.parentId)) {
      throw validationFailure('parentId is not a parent of this Markaz');
    }
    _checkStudent(body.studentId);
    final old = db.guardians
        .where(
          (g) => g.parentId == body.parentId && g.studentId == body.studentId,
        )
        .firstOrNull;
    if (old != null) return old;
    final parent = db.users[body.parentId]!;
    final link = Guardian(
      id: db.newId('guardian'),
      parentId: parent.id,
      studentId: body.studentId,
      relation: body.relation,
      parent: ParentContact(
        id: parent.id,
        firstName: parent.firstName,
        lastName: parent.lastName,
        imageUrl: parent.imageUrl,
        phone: parent.phone,
      ),
    );
    db.guardians.add(link);
    return link;
  });

  @override
  Future<Result<void>> unlinkGuardian(String guardianId) => run(() {
    _checkOwner();
    final before = db.guardians.length;
    db.guardians.removeWhere((g) => g.id == guardianId);
    if (db.guardians.length == before) throw const NotFoundFailure();
  });

  void _checkOwner() {
    if (!db.isOwner) throw const ForbiddenFailure();
  }

  void _checkStudent(String id) {
    if (!db.enrollments.any((e) => e.studentId == id)) {
      throw validationFailure('studentId is not a student of this Markaz');
    }
  }

  /// Before one more tutor is invited.
  void _checkLimit() {
    final invited = db.pendingInvitations.where(
      (i) => i.role == MemberRole.tutor,
    );
    final tutors = db.users.containsKey(MockDb.otherTutorId) ? 1 : 0;
    if (tutors + invited.length >= MockDb.maxTutors) {
      throw const ServerFailure(code: 'PLAN_LIMIT_REACHED', statusCode: 409);
    }
  }

  Invitation _find(String id) => switch (db.invitations[id]) {
    final invitation? => _view(invitation),
    null => throw const NotFoundFailure(),
  };

  Invitation _view(Invitation i) => i.copyWith(status: db.invitationStatus(i));

  Tutor _tutor(User u) => Tutor(
    id: u.id,
    firstName: u.firstName,
    lastName: u.lastName,
    imageUrl: u.imageUrl,
    title: u.title,
    email: u.email,
    phone: u.phone,
    role: u.id == MockDb.tutorId ? db.membership.role : MemberRole.tutor,
    classCount: db.classGroupsOf(u.id).where((g) => g.active).length,
  );

  Parent _parent(User u) => Parent(
    id: u.id,
    firstName: u.firstName,
    lastName: u.lastName,
    imageUrl: u.imageUrl,
    email: u.email,
    phone: u.phone,
    childLinks: [
      for (final g in db.guardians)
        if (g.parentId == u.id)
          ChildLink(
            id: g.id,
            studentId: g.studentId,
            relation: g.relation,
            student: db.userSummary(g.studentId),
          ),
    ],
  );

  static List<User> _byName(List<User> users) =>
      users..sort((a, b) => (a.firstName ?? '').compareTo(b.firstName ?? ''));
}
