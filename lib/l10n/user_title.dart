import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/gen/app_localizations.dart';

extension UserTitleL10n on AppLocalizations {
  /// "Ustadh Ahmed", or just "Ahmed" when the user has no title.
  String titledName(UserTitle? title, String name) => switch (title) {
    UserTitle.ustadh => userTitleUstadh(name),
    UserTitle.ustadha => userTitleUstadha(name),
    UserTitle.sheikh => userTitleSheikh(name),
    UserTitle.shaykha => userTitleShaykha(name),
    null => name,
  };
}
