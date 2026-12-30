import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:al_riwaq/features/more/ui/widgets/profile_card.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks which Markaz to open and restarts the app in it. Refused while
/// something is queued: it belongs to the current one. [onBusy] is called
/// around the waiting.
Future<void> switchMarkaz(
  BuildContext context,
  WidgetRef ref,
  MeResponse me, {
  ValueChanged<bool>? onBusy,
}) async {
  final id = await showMarkazSheet(context, me);
  if (id == null || id == me.activeMarkaz?.id || !context.mounted) return;
  final session = ref.read(sessionControllerProvider);
  final app = AppScope.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final l10n = context.l10n;
  void refuse(String message) {
    onBusy?.call(false);
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  onBusy?.call(true);
  final unsynced = await session.flush();
  if (!context.mounted) return;
  if (unsynced > 0) return refuse(l10n.moreSwitchBlocked(unsynced));
  final result = await session.switchMarkaz(id);
  switch (result) {
    case Ok():
      app.restart();
    case Err(:final failure):
      if (context.mounted) refuse(failureMessage(l10n, failure));
  }
}
