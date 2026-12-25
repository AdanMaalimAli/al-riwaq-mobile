import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The app's language, chosen in Settings and kept on the device.
enum AppLanguage {
  device(null),
  english(Locale('en')),
  arabic(Locale('ar'));

  new(this.locale);

  /// Null follows the device.
  final Locale? locale;
}

class LanguageNotifier extends Notifier<AppLanguage> {
  @override
  AppLanguage build() {
    final saved = ref.watch(deviceSettingsProvider)[SettingKey.language];
    return AppLanguage.values.asNameMap()[saved] ?? AppLanguage.device;
  }

  Future<void> set(AppLanguage language) async {
    state = language;
    await ref
        .read(deviceSettingsProvider)
        .set(
          SettingKey.language,
          language == AppLanguage.device ? null : language.name,
        );
  }
}

final languageProvider = NotifierProvider<LanguageNotifier, AppLanguage>(
  LanguageNotifier.new,
);
