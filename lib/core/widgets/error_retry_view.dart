import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Full-area error state with a retry button. Pass the error from
/// `AsyncValue.error` (a [Failure], or anything else for a generic message).
class ErrorRetryView extends StatelessWidget {
  const new({required this.error, required this.onRetry, super.key});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: AppColors.dangerBg,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.cloud_off_outlined,
                size: 32,
                color: AppColors.dangerText,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              failureMessage(context.l10n, error),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.text, fontSize: 14),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onRetry,
              style: OutlinedButton.styleFrom(minimumSize: const Size(140, 48)),
              child: Text(context.l10n.errorRetry),
            ),
          ],
        ),
      ),
    );
  }
}

/// Why the Markaz is closed or read-only.
String restrictionMessage(
  AppLocalizations l10n,
  MarkazRestriction restriction,
) => switch (restriction) {
  MarkazRestriction.markazPending => l10n.bannerPending,
  MarkazRestriction.markazSuspended => l10n.bannerSuspended,
  MarkazRestriction.subscriptionPastDue => l10n.bannerPastDue,
};

/// Localized, user-facing text for an error. Never shows raw exception text.
String failureMessage(AppLocalizations l10n, Object error) => switch (error) {
  NetworkFailure() => l10n.errorNetwork,
  UnauthorizedFailure() => l10n.errorUnauthorized,
  ForbiddenFailure() => l10n.errorForbidden,
  RestrictedFailure(:final restriction) => restrictionMessage(
    l10n,
    restriction,
  ),
  NotFoundFailure() => l10n.errorNotFound,
  ServerFailure() => l10n.errorServer,
  UnexpectedFailure() || _ => l10n.errorUnexpected,
};
