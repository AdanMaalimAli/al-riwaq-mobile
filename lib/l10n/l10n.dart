import 'package:al_riwaq/l10n/gen/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:al_riwaq/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  /// Strings for the current locale: `context.l10n.homeGreeting`.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
