import 'dart:async';

import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';

/// Signed out, until [submitCode] has answered every step in [steps].
class FakeAuth implements AuthRepository {
  new({this.userId, this.activeMarkazId});

  @override
  String? userId;
  @override
  String? activeMarkazId;

  /// Who is signed in, and where, once the last code is right.
  String nextUserId = 'user_new';
  String? nextMarkazId;

  /// What signing up asks for, one after the other.
  List<AuthCodeNeeded> steps = const [
    AuthCodeNeeded(CodeChannel.email, sentTo: 'new@example.com'),
  ];
  SignUpFields fields = (phone: false, password: false, passwordLength: 8);
  Failure? failure;

  final identifiers = <String>[];
  final accounts = <NewAccount>[];
  final codes = <String>[];
  final switches = <String>[];
  int resent = 0;
  int _step = 0;
  final _ended = StreamController<void>.broadcast();

  void endSession() {
    userId = null;
    activeMarkazId = null;
    _ended.add(null);
  }

  Result<T> _answer<T>(T value) =>
      failure == null ? Ok(value) : Err<T>(failure!);

  @override
  bool get isSignedIn => userId != null;

  @override
  Stream<void> get sessionEnded => _ended.stream;

  @override
  Future<String> token() async => 'jwt';

  @override
  Future<Result<AuthStep>> signIn(String identifier) async {
    identifiers.add(identifier);
    _step = 0;
    return _answer(steps.first);
  }

  @override
  Future<Result<SignUpFields>> signUpFields() async => _answer(fields);

  @override
  Future<Result<AuthStep>> signUp(NewAccount account) async {
    accounts.add(account);
    _step = 0;
    return _answer(steps.first);
  }

  @override
  Future<Result<AuthStep>> submitCode(String code) async {
    codes.add(code);
    if (failure != null) return Err(failure!);
    if (++_step < steps.length) return Ok(steps[_step]);
    userId = nextUserId;
    activeMarkazId = nextMarkazId;
    return const Ok(AuthSignedIn());
  }

  @override
  Future<Result<void>> resendCode() async {
    resent++;
    return _answer(null);
  }

  @override
  Future<Result<void>> switchMarkaz(String markazId) async {
    switches.add(markazId);
    if (failure == null) activeMarkazId = markazId;
    return _answer(null);
  }

  @override
  Future<void> signOut() async {
    userId = null;
    activeMarkazId = null;
  }
}
