import 'dart:async';
import 'dart:convert';

import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:clerk_auth/clerk_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps Clerk's session in the Keychain (iOS) or encrypted with a Keystore
/// key (Android). Read once at startup, then from memory.
class SecurePersistor implements Persistor {
  new([this._storage = const FlutterSecureStorage()]);

  static const _prefix = 'clerk.';

  final FlutterSecureStorage _storage;
  final _values = <String, String>{};

  /// Writes run one after another, so the last one wins on disk too.
  Future<void> _writes = Future.value();

  @override
  Future<void> initialize() async {
    try {
      final all = await _storage.readAll();
      for (final MapEntry(:key, :value) in all.entries) {
        if (key.startsWith(_prefix)) {
          _values[key.substring(_prefix.length)] = value;
        }
      }
    } on Object catch (error, stackTrace) {
      // Unreadable, for example restored to another phone: sign in again.
      await reportError(error, stackTrace);
      _values.clear();
      _write(_storage.deleteAll);
    }
  }

  @override
  void terminate() {}

  @override
  T? read<T>(String key) {
    final value = _values[key];
    return value == null ? null : jsonDecode(value) as T?;
  }

  @override
  void write<T>(String key, T value) {
    final json = jsonEncode(value);
    if (_values[key] == json) return;
    _values[key] = json;
    _write(() => _storage.write(key: '$_prefix$key', value: json));
  }

  @override
  void delete(String key) {
    if (_values.remove(key) == null) return;
    _write(() => _storage.delete(key: '$_prefix$key'));
  }

  void _write(Future<void> Function() action) {
    _writes = _writes.then((_) => action()).catchError(reportError);
  }

  /// Completes when everything so far is on disk.
  Future<void> flush() => _writes;
}
