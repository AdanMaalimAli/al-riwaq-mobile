import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/confirm_discard.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:al_riwaq/features/support/data/support_repository.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// A subject and a message to Al-Riwaq support.
class ContactSupportScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<ContactSupportScreen> createState() =>
      _ContactSupportScreenState();
}

class _ContactSupportScreenState extends ConsumerState<ContactSupportScreen> {
  final _subject = TextEditingController();
  final _message = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  bool get _dirty =>
      _subject.text.trim().isNotEmpty || _message.text.trim().isNotEmpty;
  bool get _complete =>
      _subject.text.trim().isNotEmpty && _message.text.trim().isNotEmpty;

  Future<void> _send() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _sending = true);
    final result = await ref
        .read(supportRepositoryProvider)
        .createTicket(
          SupportTicketCreate(
            subject: _subject.text.trim(),
            body: _message.text.trim(),
          ),
        );
    if (!mounted) return;
    switch (result) {
      case Ok():
        messenger.showSnackBar(SnackBar(content: Text(l10n.supportSent)));
        Navigator.of(context).pop();
      case Err(:final failure):
        setState(() => _sending = false);
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              '${l10n.supportFailed} ${failureMessage(l10n, failure)}',
            ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop || _sending) return;
        final navigator = Navigator.of(context);
        if (await confirmDiscard(context, body: l10n.supportDiscard)) {
          navigator.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: WrappingTitle(l10n.helpContact)),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            SectionHeading(l10n.supportSubject),
            Semantics(
              label: l10n.supportSubject,
              child: TextField(
                key: const Key('support-subject'),
                controller: _subject,
                enabled: !_sending,
                maxLength: 200,
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(counterText: ''),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 16),
            SectionHeading(l10n.supportMessage),
            Semantics(
              label: l10n.supportMessage,
              child: TextField(
                key: const Key('support-message'),
                controller: _message,
                enabled: !_sending,
                maxLength: 4000,
                minLines: 5,
                maxLines: 10,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(counterText: ''),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              key: const Key('support-send'),
              onPressed: _complete && !_sending ? _send : null,
              child: Text(l10n.supportSend),
            ),
          ],
        ),
      ),
    );
  }
}
