import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('settings survive a restart; null removes one', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final settings = await DeviceSettings.load(db);
    expect(settings[SettingKey.language], isNull);
    await settings.set(SettingKey.language, 'english');
    await settings.set(SettingKey.language, 'arabic');
    await settings.set(SettingKey.signedOut, 'true');
    await settings.set(SettingKey.signedOut, null);

    final again = await DeviceSettings.load(db);
    expect(again[SettingKey.language], 'arabic');
    expect(again[SettingKey.signedOut], isNull);
  });

  test('the mock server keeps one database per Markaz', () {
    MockDb open(Map<SettingKey, String> values) {
      final container = ProviderContainer(
        overrides: [
          deviceSettingsProvider.overrideWithValue(
            DeviceSettings.inMemory(values),
          ),
        ],
      );
      addTearDown(container.dispose);
      return container.read(mockDbProvider);
    }

    final first = open({});
    final second = open({SettingKey.activeMarkaz: MockDb.secondMarkazId});
    expect(first.markaz.name, 'Al-Noor Islamic Academy');
    expect(second.markaz.name, 'Dar Al-Huda Institute');
    expect(open({}), same(first));
  });
}
