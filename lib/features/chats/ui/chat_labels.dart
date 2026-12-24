import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/features/chats/providers/conversation_notifier.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The person, or "Course · Group" for a class chat.
String conversationName(Conversation c) =>
    c.classGroup?.displayName ??
    bidiText(personName(c.otherUser?.firstName, c.otherUser?.lastName));

/// What to show for a message: its text, or what stands in for it.
String messageText(
  AppLocalizations l10n, {
  required String? body,
  required bool deleted,
}) => deleted
    ? l10n.chatDeleted
    : body == null
    ? l10n.chatAttachment
    : bidiLines(body);

/// Clock, one tick or two.
class DeliveryIcon extends StatelessWidget {
  const new({
    required this.status,
    required this.color,
    this.size = 16,
    super.key,
  });

  final DeliveryStatus status;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Icon(
      switch (status) {
        DeliveryStatus.pending => Icons.schedule,
        DeliveryStatus.sent => Icons.done,
        DeliveryStatus.read => Icons.done_all,
      },
      size: size,
      color: color,
      semanticLabel: switch (status) {
        DeliveryStatus.pending => l10n.chatStatusPending,
        DeliveryStatus.sent => l10n.chatStatusSent,
        DeliveryStatus.read => l10n.chatStatusRead,
      },
    );
  }
}
