import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:al_riwaq/features/me/domain/usable_memberships.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the start screen should do.
enum StartState {
  /// They belong to no Markaz: say so.
  none,

  /// A Markaz is active now: restart the app.
  ready,
}

/// For someone signed in without an active Markaz: opens the one they belong
/// to. The platform admin creates it, never the owner.
class StartNotifier extends AsyncNotifier<StartState> {
  @override
  Future<StartState> build() async {
    final repo = ref.watch(meRepositoryProvider);
    final session = ref.watch(sessionControllerProvider);
    final me = (await repo.getMe()).getOrThrow();
    final memberships = usableMemberships(me);
    if (memberships.isEmpty) return StartState.none;
    // With several, More has the switch.
    (await session.switchMarkaz(memberships.first.markazId)).getOrThrow();
    return StartState.ready;
  }
}

final AsyncNotifierProvider<StartNotifier, StartState> startProvider =
    AsyncNotifierProvider.autoDispose<StartNotifier, StartState>(
      StartNotifier.new,
    );
