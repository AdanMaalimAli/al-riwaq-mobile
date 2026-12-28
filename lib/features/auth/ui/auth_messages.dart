import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';

/// Text for a failed sign-in or sign-up step, by Clerk's error code.
String authMessage(AppLocalizations l10n, Failure failure) => switch (failure) {
  ServerFailure(:final code) => switch (code) {
    'form_identifier_not_found' ||
    'invitation_account_not_exists' => l10n.authNoAccount,
    'form_identifier_exists' => l10n.authAccountExists,
    'form_code_incorrect' => l10n.authCodeWrong,
    'verification_expired' ||
    'verification_failed' ||
    'verification_not_sent' => l10n.authCodeExpired,
    'form_param_format_invalid' ||
    'form_param_value_invalid' ||
    'form_identifier_invalid' => l10n.authInvalid,
    'unsupported_country_code' ||
    'form_strategy_not_allowed_for_country' => l10n.authPhoneUnsupported,
    'too_many_requests' || 'user_locked' => l10n.authTooMany,
    'form_password_pwned' => l10n.authPasswordLeaked,
    _ when code.startsWith('form_password') => l10n.authPasswordWeak,
    _ => failureMessage(l10n, failure),
  },
  _ => failureMessage(l10n, failure),
};
