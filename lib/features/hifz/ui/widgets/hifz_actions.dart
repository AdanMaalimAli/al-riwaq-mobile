import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_writer.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

enum _Action { edit, delete }

/// Wraps an entry: long-press offers Edit and Delete while it can be changed.
class HifzActions extends ConsumerWidget {
  const new({
    required this.record,
    required this.child,
    this.sessionId,
    super.key,
  });

  final HifzRecord record;
  final Widget child;

  /// The class it is shown in, if any.
  final String? sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!record.canEdit) return child;
    return Semantics(
      onLongPressHint: context.l10n.hifzActions,
      child: InkWell(
        onLongPress: () => _show(context, ref),
        borderRadius: BorderRadius.circular(12),
        child: child,
      ),
    );
  }

  Future<void> _show(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    // Read before waiting: deleting removes this widget.
    final writer = ref.read(hifzWriterProvider);
    final messenger = ScaffoldMessenger.of(context);
    final action = await showModalBottomSheet<_Action>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                hifzSummary(context, record),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ListTile(
              key: const Key('hifz-edit'),
              leading: const Icon(Icons.edit_outlined),
              title: Text(l10n.actionEdit),
              onTap: () => Navigator.of(context).pop(_Action.edit),
            ),
            ListTile(
              key: const Key('hifz-delete'),
              leading: const Icon(Icons.delete_outline),
              iconColor: AppColors.dangerText,
              textColor: AppColors.dangerText,
              title: Text(l10n.actionDelete),
              onTap: () => Navigator.of(context).pop(_Action.delete),
            ),
          ],
        ),
      ),
    );
    if (action == null || !context.mounted) return;
    if (action == _Action.edit) {
      await context.push(
        AppRoutes.editHifz(record.studentId, record.id, sessionId: sessionId),
      );
      return;
    }
    if (!await _confirmDelete(context)) return;
    final result = await writer.delete(record);
    final message = switch (result) {
      HifzWritten() => null,
      HifzQueued() => l10n.attendanceSavedOffline,
      HifzWriteFailed(:final failure) => l10n.join([
        l10n.hifzDeleteFailed,
        failureMessage(l10n, failure),
      ], separator: ' '),
    };
    if (message != null && messenger.mounted) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.hifzDeleteTitle),
        content: Text(hifzSummary(context, record)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            key: const Key('hifz-delete-confirm'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(64, 48),
              backgroundColor: AppColors.danger,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.actionDelete),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }
}
