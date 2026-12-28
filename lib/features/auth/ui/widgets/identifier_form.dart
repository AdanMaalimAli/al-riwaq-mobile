import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/features/auth/providers/sign_in_notifier.dart';
import 'package:al_riwaq/features/auth/ui/widgets/auth_form.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// First step: the email or phone number to send a code to.
class IdentifierForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<IdentifierForm> createState() => _IdentifierFormState();
}

class _IdentifierFormState extends ConsumerState<IdentifierForm> {
  final _identifier = TextEditingController();

  @override
  void dispose() {
    _identifier.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_identifier.text.trim().isEmpty) return;
    await ref.read(signInProvider.notifier).signIn(_identifier.text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final busy = ref.watch(signInProvider.select((s) => s.busy));
    return AuthForm(
      title: l10n.signIn,
      fields: [
        Text(
          l10n.signInHint,
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        const SizedBox(height: 20),
        LabeledField(
          label: l10n.signInIdentifier,
          child: TextField(
            key: const Key('sign-in-identifier'),
            controller: _identifier,
            enabled: !busy,
            keyboardType: TextInputType.emailAddress,
            // Addresses and numbers read left to right in Arabic too.
            textDirection: TextDirection.ltr,
            autofillHints: const [
              AutofillHints.email,
              AutofillHints.telephoneNumber,
            ],
            autocorrect: false,
            textInputAction: TextInputAction.done,
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _send(),
          ),
        ),
      ],
      actions: [
        BusyButton(
          key: const Key('sign-in-continue'),
          label: l10n.signInContinue,
          busy: busy,
          onPressed: _identifier.text.trim().isEmpty ? null : _send,
        ),
        const SizedBox(height: 12),
        TextButton(
          key: const Key('open-sign-up'),
          onPressed: busy ? null : ref.read(signInProvider.notifier).openSignUp,
          child: Text(l10n.signInNew, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}
