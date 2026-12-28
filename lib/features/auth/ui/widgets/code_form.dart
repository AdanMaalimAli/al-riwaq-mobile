import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:al_riwaq/features/auth/providers/sign_in_notifier.dart';
import 'package:al_riwaq/features/auth/ui/widgets/auth_form.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Asks for the 6-digit code; checks it once the last digit is typed. Signing
/// up may ask twice: for the email, then for the phone number.
class CodeForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<CodeForm> createState() => _CodeFormState();
}

class _CodeFormState extends ConsumerState<CodeForm> {
  static const _length = 6;

  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_code.text.length != _length) return;
    await ref.read(signInProvider.notifier).submitCode(_code.text);
  }

  Future<void> _resend() async {
    final messenger = ScaffoldMessenger.of(context);
    final text = context.l10n.codeResent;
    if (await ref.read(signInProvider.notifier).resendCode()) {
      messenger.showSnackBar(SnackBar(content: Text(text)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // A wrong code, or the next one to enter: start with an empty field.
    ref.listen(signInProvider, (before, now) {
      final refused = now.failure != null && now.failure is! NetworkFailure;
      if (now.code != before?.code || refused) _code.clear();
    });
    final SignInState(:busy, :code) = ref.watch(signInProvider);
    if (code == null) return const SizedBox.shrink();
    return AuthForm(
      title: l10n.codeTitle,
      fields: [
        Text(
          switch (code.channel) {
            CodeChannel.email => l10n.codeSentEmail,
            CodeChannel.phone => l10n.codeSentPhone,
            CodeChannel.authenticatorApp => l10n.codeAuthenticator,
          },
          style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
        if (code.sentTo case final sentTo?) ...[
          const SizedBox(height: 4),
          Text(
            sentTo,
            textDirection: TextDirection.ltr,
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 20),
        LabeledField(
          label: l10n.codeTitle,
          child: TextField(
            key: const Key('code-field'),
            controller: _code,
            autofocus: true,
            // Not disabled while checking: that would close the keyboard.
            readOnly: busy,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.ltr,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, letterSpacing: 8),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(_length),
            ],
            autofillHints: const [AutofillHints.oneTimeCode],
            onChanged: (_) async {
              setState(() {});
              await _verify();
            },
          ),
        ),
      ],
      actions: [
        BusyButton(
          key: const Key('code-verify'),
          label: l10n.codeVerify,
          busy: busy,
          onPressed: _code.text.length == _length ? _verify : null,
        ),
        const SizedBox(height: 12),
        if (code.channel != CodeChannel.authenticatorApp)
          TextButton(
            key: const Key('code-resend'),
            onPressed: busy ? null : _resend,
            child: Text(l10n.codeResend, textAlign: TextAlign.center),
          ),
        TextButton(
          key: const Key('code-back'),
          onPressed: busy ? null : ref.read(signInProvider.notifier).back,
          child: Text(l10n.actionBack, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}
