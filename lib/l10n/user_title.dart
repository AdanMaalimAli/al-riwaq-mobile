import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/gen/app_localizations.dart';

extension UserTitleL10n on AppLocalizations {
  /// "Ustadh Ahmed", or just "Ahmed" when the user has no title. An Arabic
  /// [rawName] is isolated right to left (`bidiText`).
  String titledName(UserTitle? title, String rawName) {
    final name = bidiText(rawName);
    return switch (title) {
      UserTitle.ustadh => userTitleUstadh(name),
      UserTitle.ustadha => userTitleUstadha(name),
      UserTitle.sheikh => userTitleSheikh(name),
      UserTitle.shaykha => userTitleShaykha(name),
      null => name,
    };
  }
}
