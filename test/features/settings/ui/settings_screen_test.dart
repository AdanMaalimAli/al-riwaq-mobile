import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/notifications/data/mock_notifications_repository.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;
  late DeviceSettings settings;

  setUp(() {
    db = MockDb.seed(now: mondayNow);
    settings = DeviceSettings.inMemory();
  });

  bool isOn(WidgetTester tester, String type) =>
      tester.widget<SwitchListTile>(find.byKey(Key('notify-$type'))).value;

  testWidgets('language: Arabic at once, saved, and back to the device', (
    tester,
  ) async {
    await tester.openRoute(
      AppRoutes.settings,
      mockOverrides(db, settings: settings),
    );
    expect(find.text('Follow device'), findsOneWidget);
    expect(find.text('1.0.0 (1)'), findsOneWidget);
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('settings')),
    );

    await tester.tapKey('language-arabic');
    expect(findText('الإعدادات'), findsOneWidget);
    expect(settings[SettingKey.language], 'arabic');
    expectNoTruncatedText(tester);
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('settings_ar')),
    );

    await tester.tapKey('language-device');
    expect(find.text('Settings'), findsWidgets);
    expect(settings[SettingKey.language], isNull);
  });

  testWidgets('opens in the saved language', (tester) async {
    settings = DeviceSettings.inMemory({SettingKey.language: 'arabic'});
    await tester.openRoute(
      AppRoutes.settings,
      mockOverrides(db, settings: settings),
    );
    expect(findText('الإعدادات'), findsOneWidget);
  });

  testWidgets('a notification toggle is saved', (tester) async {
    await tester.openRoute(AppRoutes.settings, mockOverrides(db));
    expect(isOn(tester, 'message.new'), isTrue);
    await tester.tapKey('notify-message.new');
    expect(isOn(tester, 'message.new'), isFalse);
    expect(db.notifications.preferences['message.new']!.push, isFalse);
  });

  testWidgets('a refused toggle goes back, with a message', (tester) async {
    await tester.openRoute(
      AppRoutes.settings,
      mockOverrides(db, notifications: _Failing(db)),
    );
    await tester.tapKey('notify-message.new');
    expect(isOn(tester, 'message.new'), isTrue);
    expect(find.textContaining("Couldn't save the setting."), findsOneWidget);
  });
}

class _Failing extends MockNotificationsRepository {
  new(super.db) : super(latency: Duration.zero);

  @override
  Future<Result<NotificationPreference>> setPreference(
    NotificationPreferenceUpdate body,
  ) async => const Err(NetworkFailure());
}
