import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SignInStage { identifier, signUp, code, signedIn }

class SignInState {
  const new({
    this.stage = SignInStage.identifier,
    this.busy = false,
    this.failure,
    this.code,
    this.fields = (phone: false, password: false, passwordLength: 8),
  });

  final SignInStage stage;

  /// Waiting for an answer.
  final bool busy;

  /// Why the last action failed.
  final Failure? failure;

  /// Set in [SignInStage.code].
  final AuthCodeNeeded? code;

  /// What the sign-up form asks besides a name and an email.
  final SignUpFields fields;

  SignInState _with({
    SignInStage? stage,
    bool busy = false,
    Failure? failure,
  }) => SignInState(
    stage: stage ?? this.stage,
    busy: busy,
    failure: failure,
    code: code,
    fields: fields,
  );
}

/// The steps of signing in and signing up. The widget restarts the app at
/// [SignInStage.signedIn].
class SignInNotifier extends Notifier<SignInState> {
  /// Where "back" goes from the code step.
  SignInStage _form = SignInStage.identifier;

  AuthRepository get _auth => ref.read(authRepositoryProvider);

  @override
  SignInState build() => const SignInState();

  Future<void> signIn(String identifier) =>
      _advance(() => _auth.signIn(normalizeIdentifier(identifier)));

  Future<void> signUp(NewAccount account) =>
      _advance(() => _auth.signUp(account));

  Future<void> submitCode(String code) =>
      _advance(() => _auth.submitCode(code));

  /// Whether a new code was sent.
  Future<bool> resendCode() async {
    if (state.busy) return false;
    state = state._with(busy: true);
    final result = await _auth.resendCode();
    if (!ref.mounted) return false;
    state = state._with(failure: result is Err<void> ? result.failure : null);
    return result is Ok;
  }

  Future<void> openSignUp() async {
    if (state.busy) return;
    state = state._with(busy: true);
    final result = await _auth.signUpFields();
    if (!ref.mounted) return;
    switch (result) {
      case Ok(value: final fields):
        _form = SignInStage.signUp;
        state = SignInState(stage: _form, fields: fields);
      case Err(:final failure):
        state = state._with(failure: failure);
    }
  }

  /// From the code to its form, from the sign-up form to signing in.
  void back() {
    if (state.busy) return;
    if (state.stage == SignInStage.signUp) _form = SignInStage.identifier;
    state = state._with(stage: _form);
  }

  Future<void> _advance(Future<Result<AuthStep>> Function() action) async {
    if (state.busy) return;
    state = state._with(busy: true);
    final result = await action();
    if (!ref.mounted) return;
    switch (result) {
      case Err(:final failure):
        state = state._with(failure: failure);
      case Ok(value: final AuthCodeNeeded code):
        state = SignInState(
          stage: SignInStage.code,
          code: code,
          fields: state.fields,
        );
      case Ok(value: AuthSignedIn()):
        await ref.read(sessionControllerProvider).signedIn();
        if (ref.mounted) state = state._with(stage: SignInStage.signedIn);
    }
  }
}

final NotifierProvider<SignInNotifier, SignInState> signInProvider =
    NotifierProvider.autoDispose<SignInNotifier, SignInState>(
      SignInNotifier.new,
    );
