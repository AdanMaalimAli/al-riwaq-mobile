import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/features/me/data/me_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The signed-in user, their memberships and the active Markaz.
final FutureProvider<MeResponse> meProvider = FutureProvider<MeResponse>(
  (ref) async => (await ref.watch(meRepositoryProvider).getMe()).getOrThrow(),
);
