import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/data/uuid.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/confirm_discard.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/error_note.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/core/widgets/option_grid.dart';
import 'package:al_riwaq/features/people/providers/people.dart';
import 'package:al_riwaq/features/people/ui/child_picker.dart';
import 'package:al_riwaq/features/people/ui/people_labels.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Invites a tutor, student or parent by email. Pops with true when sent.
class InviteScreen extends ConsumerStatefulWidget {
  const new({this.role = InvitedRole.tutor, super.key});

  /// Chosen at first.
  final InvitedRole role;

  @override
  ConsumerState<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends ConsumerState<InviteScreen> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _email = TextEditingController();
  late InvitedRole _role = widget.role;
  Student? _child;
  bool _busy = false;
  Failure? _failure;

  /// What was sent last and its key: the same again never invites twice.
  (InvitationCreate, String)? _attempt;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  bool get _dirty => _email.text.trim().isNotEmpty || _child != null;

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    final body = InvitationCreate(
      email: _email.text.trim(),
      role: _role,
      studentId: _role == InvitedRole.parent ? _child?.id : null,
    );
    final key = switch (_attempt) {
      (final sent, final key) when sent == body => key,
      _ => newUuid(),
    };
    _attempt = (body, key);
    setState(() {
      _busy = true;
      _failure = null;
    });
    final failure = await ref
        .read(invitationsProvider.notifier)
        .invite(body, key: key);
    if (!mounted) return;
    if (failure == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.inviteSent(body.email))),
      );
      Navigator.of(context).pop(true);
      return;
    }
    setState(() {
      _busy = false;
      _failure = failure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Kept alive while sending, also when opened without the list.
    ref.listen(invitationsProvider, (_, _) {});
    return Scaffold(
      appBar: DetailAppBar(title: l10n.inviteTitle),
      body: PopScope(
        canPop: !_dirty,
        onPopInvokedWithResult: (didPop, _) async {
          if (didPop || _busy) return;
          final navigator = Navigator.of(context);
          if (await confirmDiscard(context, body: l10n.inviteDiscard)) {
            navigator.pop();
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LabeledField(
                label: l10n.inviteRole,
                child: OptionGrid<InvitedRole>(
                  columns: 3,
                  selected: _role,
                  onSelect: _busy ? null : (r) => setState(() => _role = r),
                  options: [
                    for (final r in InvitedRole.values)
                      (
                        value: r,
                        label: l10n.peopleRole(r.name),
                        key: Key('invite-role-${r.name}'),
                        semantics: null,
                      ),
                  ],
                ),
              ),
              LabeledField(
                label: l10n.inviteEmail,
                child: TextField(
                  key: const Key('invite-email'),
                  controller: _email,
                  enabled: !_busy,
                  maxLength: 254,
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  decoration: const InputDecoration(counterText: ''),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              if (_role == InvitedRole.parent)
                LabeledField(
                  label: l10n.inviteChild,
                  child: ChildPicker(
                    key: const Key('invite-child'),
                    placeholder: l10n.assessmentChooseStudent,
                    selected: _child,
                    enabled: !_busy,
                    onPicked: (s) => setState(() => _child = s),
                  ),
                ),
              if (_failure case final failure?)
                ErrorNote(inviteFailureMessage(l10n, failure)),
              BusyButton(
                key: const Key('invite-send'),
                label: l10n.inviteSend,
                busy: _busy,
                onPressed: _emailPattern.hasMatch(_email.text.trim())
                    ? _send
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
