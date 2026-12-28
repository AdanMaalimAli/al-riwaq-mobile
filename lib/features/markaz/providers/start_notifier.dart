import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/data/uuid.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:al_riwaq/features/markaz/data/markaz_repository.dart';
import 'package:al_riwaq/features/markaz/domain/countries.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/me/domain/usable_memberships.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the start screen should do.
enum StartState {
  /// They belong to no Markaz: show the form.
  create,

  /// A Markaz is active now: restart the app.
  ready,
}

/// For someone signed in without an active Markaz: opens the one they belong
/// to, or creates one.
class StartNotifier extends AsyncNotifier<StartState> {
  /// One per form, so sending it again never makes a second Markaz.
  final String _idempotencyKey = newUuid();
  String? _createdId;

  @override
  Future<StartState> build() async {
    final repo = ref.watch(meRepositoryProvider);
    final session = ref.watch(sessionControllerProvider);
    final me = (await repo.getMe()).getOrThrow();
    final memberships = usableMemberships(me);
    if (memberships.isEmpty) return StartState.create;
    // With several, More has the switch.
    (await session.switchMarkaz(memberships.first.markazId)).getOrThrow();
    return StartState.ready;
  }

  /// Creates the Markaz and makes it the active one. Returns the failure, if
  /// any; calling it again continues where it stopped.
  Future<Failure?> create({
    required String name,
    required Country? country,
    required String timezone,
  }) async {
    final repo = ref.read(markazRepositoryProvider);
    final session = ref.read(sessionControllerProvider);
    if (_createdId == null) {
      final result = await repo.createMarkaz(
        MarkazCreate(
          name: name.trim(),
          country: country?.code,
          timezone: timezone,
          currency: country?.currency ?? 'USD',
        ),
        idempotencyKey: _idempotencyKey,
      );
      switch (result) {
        case Ok(:final value):
          _createdId = value.id;
        case Err(:final failure):
          return failure;
      }
    }
    if (await session.switchMarkaz(_createdId!) case Err(:final failure)) {
      return failure;
    }
    if (ref.mounted) state = const AsyncData(StartState.ready);
    return null;
  }
}

final AsyncNotifierProvider<StartNotifier, StartState> startProvider =
    AsyncNotifierProvider.autoDispose<StartNotifier, StartState>(
      StartNotifier.new,
    );
