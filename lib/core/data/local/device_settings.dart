import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SettingKey {
  /// `AppLanguage.name`; missing follows the device.
  language,

  /// Markaz id; missing is the first one.
  activeMarkaz,

  /// "true" after signing out.
  signedOut,

  /// Id of who signed in last: whose offline queues are on the device.
  lastUser,
}

/// Small settings of this device. All are read once at startup
/// ([DeviceSettings.load]), so reading needs no waiting; writes also go to
/// the database.
class DeviceSettings {
  new _(this._values, this._database);

  /// For tests.
  new inMemory([Map<SettingKey, String> values = const {}])
    : _values = {...values},
      _database = null;

  /// Falls back to the defaults if the database can't be read.
  static Future<DeviceSettings> load(AppDatabase database) async {
    final values = <SettingKey, String>{};
    try {
      final keys = SettingKey.values.asNameMap();
      for (final row in await database.select(database.settingRows).get()) {
        if (keys[row.key] case final key?) values[key] = row.value;
      }
    } on Object catch (error, stackTrace) {
      await reportError(error, stackTrace);
    }
    return DeviceSettings._(values, database);
  }

  final Map<SettingKey, String> _values;
  final AppDatabase? _database;

  String? operator [](SettingKey key) => _values[key];

  /// Null removes it.
  Future<void> set(SettingKey key, String? value) async {
    if (value == null) {
      _values.remove(key);
    } else {
      _values[key] = value;
    }
    final db = _database;
    if (db == null) return;
    if (value == null) {
      await (db.delete(
        db.settingRows,
      )..where((t) => t.key.equals(key.name))).go();
    } else {
      await db
          .into(db.settingRows)
          .insertOnConflictUpdate(
            SettingRowsCompanion.insert(key: key.name, value: value),
          );
    }
  }
}

/// Overridden in `main()` with the loaded settings.
final deviceSettingsProvider = Provider<DeviceSettings>(
  (ref) => DeviceSettings.inMemory(),
);
