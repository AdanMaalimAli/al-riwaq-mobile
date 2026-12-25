import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Who is signed in, and to which Markaz. Clerk goes behind this in step 12;
/// no other file may call it. After any change the caller restarts the app
/// (`AppScope.restart`).
abstract interface class AuthRepository {
  bool get isSignedIn;

  Future<void> signIn();

  Future<void> signOut();

  /// Makes [markazId] the one in the token (Clerk's active organization).
  Future<void> switchMarkaz(String markazId);
}

/// Always Ahmed; remembers signing out and the Markaz on the device.
class MockAuthRepository implements AuthRepository {
  new(this._settings);

  final DeviceSettings _settings;

  @override
  bool get isSignedIn => _settings[SettingKey.signedOut] != 'true';

  @override
  Future<void> signIn() => _settings.set(SettingKey.signedOut, null);

  @override
  Future<void> signOut() async {
    await _settings.set(SettingKey.signedOut, 'true');
    await _settings.set(SettingKey.activeMarkaz, null);
  }

  @override
  Future<void> switchMarkaz(String markazId) =>
      _settings.set(SettingKey.activeMarkaz, markazId);
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => MockAuthRepository(ref.watch(deviceSettingsProvider)),
);
