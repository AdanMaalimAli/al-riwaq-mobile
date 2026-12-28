import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';

/// Always Ahmed; remembers signing out and the Markaz on the device. Any
/// 6-digit code works, except [wrongCode].
class MockAuthRepository implements AuthRepository {
  new(this._settings);

  static const wrongCode = '000000';

  final DeviceSettings _settings;

  @override
  bool get isSignedIn => _settings[SettingKey.signedOut] != 'true';

  @override
  String? get userId => isSignedIn ? MockDb.tutorId : null;

  @override
  String? get activeMarkazId =>
      isSignedIn ? _settings[SettingKey.activeMarkaz] ?? MockDb.markazId : null;

  @override
  Stream<void> get sessionEnded => const Stream.empty();

  @override
  Future<String> token() async => 'mock';

  @override
  Future<Result<AuthStep>> signIn(String identifier) async => Ok(
    AuthCodeNeeded(
      identifier.contains('@') ? CodeChannel.email : CodeChannel.phone,
      sentTo: identifier,
    ),
  );

  @override
  Future<Result<SignUpFields>> signUpFields() async =>
      const Ok((phone: false, password: false, passwordLength: 8));

  @override
  Future<Result<AuthStep>> signUp(NewAccount account) => signIn(account.email);

  @override
  Future<Result<AuthStep>> submitCode(String code) async {
    if (code == wrongCode) {
      return const Err(
        ServerFailure(code: 'form_code_incorrect', statusCode: 422),
      );
    }
    await _settings.set(SettingKey.signedOut, null);
    return const Ok(AuthSignedIn());
  }

  @override
  Future<Result<void>> resendCode() async => const Ok(null);

  @override
  Future<Result<void>> switchMarkaz(String markazId) async {
    await _settings.set(SettingKey.activeMarkaz, markazId);
    return const Ok(null);
  }

  @override
  Future<void> signOut() => _settings.set(SettingKey.signedOut, 'true');
}
