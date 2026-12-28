import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/mock_auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Who is signed in, and to which Markaz. `ClerkAuthRepository` is the only
/// file that may call Clerk. After signing in or out, or switching Markaz,
/// the caller restarts the app (`AppScope.restart`).
abstract interface class AuthRepository {
  bool get isSignedIn;

  String? get userId;

  /// The Markaz in the token (Clerk's active organization). Null for someone
  /// who has none yet.
  String? get activeMarkazId;

  /// Fires when the session turns out to be over (revoked, expired, account
  /// deleted). [isSignedIn] is false by then.
  Stream<void> get sessionEnded;

  /// A bearer token for the API. Throws a [Failure].
  Future<String> token();

  /// Sends a one-time code to an email address. Not to phones: Clerk can't
  /// send codes to Kenyan numbers.
  Future<Result<AuthStep>> signIn(String email);

  Future<Result<SignUpFields>> signUpFields();

  Future<Result<AuthStep>> signUp(NewAccount account);

  /// Answers the last [AuthCodeNeeded].
  Future<Result<AuthStep>> submitCode(String code);

  Future<Result<void>> resendCode();

  /// Makes [markazId] the active one.
  Future<Result<void>> switchMarkaz(String markazId);

  Future<void> signOut();
}

/// Overridden in `main()` when the app uses the API.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => MockAuthRepository(ref.watch(deviceSettingsProvider)),
);

final sessionEndedProvider = StreamProvider<void>(
  (ref) => ref.watch(authRepositoryProvider).sessionEnded,
);
