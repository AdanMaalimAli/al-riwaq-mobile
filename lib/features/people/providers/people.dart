import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/paging.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/home/providers/owner_home_notifier.dart';
import 'package:al_riwaq/features/people/data/people_repository.dart';
import 'package:al_riwaq/features/students/data/students_repository.dart';
import 'package:al_riwaq/features/students/providers/student_profile_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everyone who can teach, by name.
final FutureProvider<List<Tutor>> tutorsProvider =
    FutureProvider.autoDispose<List<Tutor>>((ref) async {
      final repo = ref.watch(peopleRepositoryProvider);
      final tutors = await collectPages<Tutor>((cursor) async {
        final page = await repo.listTutors(cursor: cursor, limit: 100);
        return page.map((p) => (p.items, p.nextCursor));
      });
      return tutors.getOrThrow();
    });

/// Every student of the Markaz, to choose a parent's child from.
final FutureProvider<List<Student>> childChoicesProvider =
    FutureProvider.autoDispose<List<Student>>((ref) async {
      final repo = ref.watch(studentsRepositoryProvider);
      final students = await collectPages<Student>((cursor) async {
        final page = await repo.listStudents(cursor: cursor, limit: 100);
        return page.map((p) => (p.items, p.nextCursor));
      });
      return students.getOrThrow();
    });

/// Every parent with their children, by name.
class ParentsNotifier extends AsyncNotifier<List<Parent>> {
  @override
  Future<List<Parent>> build() async {
    final repo = ref.watch(peopleRepositoryProvider);
    final parents = await collectPages<Parent>((cursor) async {
      final page = await repo.listParents(cursor: cursor, limit: 100);
      return page.map((p) => (p.items, p.nextCursor));
    });
    return parents.getOrThrow();
  }

  /// Null when it worked, else the failure.
  Future<Failure?> link({
    required String parentId,
    required String studentId,
  }) async => _saved(
    await ref
        .read(peopleRepositoryProvider)
        .linkGuardian(GuardianCreate(parentId: parentId, studentId: studentId)),
  );

  /// As [link].
  Future<Failure?> unlink(String guardianId) async => _saved(
    await ref.read(peopleRepositoryProvider).unlinkGuardian(guardianId),
  );

  Failure? _saved(Result<void> result) {
    if (result case Err(:final failure)) return failure;
    if (!ref.mounted) return null;
    ref
      ..invalidate(studentProfileProvider)
      ..invalidateSelf();
    return null;
  }
}

final AsyncNotifierProvider<ParentsNotifier, List<Parent>> parentsProvider =
    AsyncNotifierProvider.autoDispose<ParentsNotifier, List<Parent>>(
      ParentsNotifier.new,
    );

/// Invitations nobody accepted yet: the pending ones, then the expired.
class InvitationsNotifier extends AsyncNotifier<List<Invitation>> {
  @override
  Future<List<Invitation>> build() async {
    final repo = ref.watch(peopleRepositoryProvider);
    Future<Result<List<Invitation>>> all(InvitationStatus status) =>
        collectPages<Invitation>((cursor) async {
          final page = await repo.listInvitations(
            status: status,
            cursor: cursor,
            limit: 100,
          );
          return page.map((p) => (p.items, p.nextCursor));
        });
    final (pending, expired) = await (
      all(InvitationStatus.pending),
      all(InvitationStatus.expired),
    ).wait;
    return [...pending.getOrThrow(), ...expired.getOrThrow()];
  }

  /// Null when it worked, else the failure.
  Future<Failure?> invite(InvitationCreate body, {required String key}) async =>
      _saved(
        await ref
            .read(peopleRepositoryProvider)
            .createInvitation(body, idempotencyKey: key),
      );

  /// As [invite].
  Future<Failure?> resend(String invitationId) async => _saved(
    await ref.read(peopleRepositoryProvider).resendInvitation(invitationId),
  );

  /// As [invite].
  Future<Failure?> revoke(String invitationId) async => _saved(
    await ref.read(peopleRepositoryProvider).revokeInvitation(invitationId),
  );

  Failure? _saved(Result<void> result) {
    final failure = switch (result) {
      Err(:final failure) => failure,
      Ok() => null,
    };
    if (!ref.mounted) return failure;
    // A refusal can mean that it was accepted meanwhile.
    if (failure == null || failure is ServerFailure) {
      ref
        ..invalidate(ownerHomeProvider)
        ..invalidateSelf();
    }
    return failure;
  }
}

final AsyncNotifierProvider<InvitationsNotifier, List<Invitation>>
invitationsProvider =
    AsyncNotifierProvider.autoDispose<InvitationsNotifier, List<Invitation>>(
      InvitationsNotifier.new,
    );
