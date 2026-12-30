import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:al_riwaq/l10n/user_title.dart';
import 'package:material_ui/material_ui.dart';

/// Today's date and the greeting, above the tutor's and the owner's Home.
class HomeHeading extends StatelessWidget {
  const new({
    required this.date,
    required this.firstName,
    required this.title,
    super.key,
  });

  /// Today in the Markaz.
  final DateTime date;
  final String? firstName;
  final UserTitle? title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            MarkazDateFormat(locale).dayLongMonth(date),
            key: const Key('home-date'),
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 2),
          Semantics(
            header: true,
            child: Text(
              l10n.homeGreeting(l10n.titledName(title, firstName ?? '')),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
