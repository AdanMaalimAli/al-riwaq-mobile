import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';

String roleLabel(AppLocalizations l10n, MemberRole role) =>
    l10n.peopleRole(role.name);

/// [failureMessage], with the refusals of a new invitation explained.
String inviteFailureMessage(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      ServerFailure(code: 'PLAN_LIMIT_REACHED') => l10n.invitePlanLimit,
      ServerFailure(code: 'CONFLICT') => l10n.inviteConflict,
      ServerFailure(code: 'VALIDATION_FAILED') => l10n.inviteEmailInvalid,
      _ => failureMessage(l10n, failure),
    };

/// As [inviteFailureMessage], for sending again and revoking.
String invitationFailureMessage(AppLocalizations l10n, Failure failure) =>
    switch (failure) {
      ServerFailure(code: 'CONFLICT') => l10n.invitationAnswered,
      _ => inviteFailureMessage(l10n, failure),
    };
