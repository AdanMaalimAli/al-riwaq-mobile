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

/// Asks for the 6-digit code; checks it once the last digit is typed. An
/// account with a second factor is asked twice.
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
          child: Stack(
            children: [
              _CodeBoxes(code: _code, length: _length),
              Positioned.fill(
                child: TextField(
                  key: const Key('code-field'),
                  controller: _code,
                  autofocus: true,
                  // Not disabled while checking: that would close the keyboard.
                  readOnly: busy,
                  keyboardType: TextInputType.number,
                  textDirection: TextDirection.ltr,
                  // The boxes under it show the digits.
                  showCursor: false,
                  style: const TextStyle(color: Colors.transparent),
                  decoration: const InputDecoration(
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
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

/// One box per digit; the next one to type is outlined.
class _CodeBoxes extends StatelessWidget {
  const new({required this.code, required this.length});

  final TextEditingController code;
  final int length;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ValueListenableBuilder(
      valueListenable: code,
      builder: (context, value, _) {
        final digits = value.text;
        return Row(
          textDirection: TextDirection.ltr,
          children: [
            for (var i = 0; i < length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i < digits.length
                        ? AppColors.successBg
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: i <= digits.length
                          ? AppColors.emerald
                          : AppColors.border,
                      width: i == digits.length ? 2 : 1,
                    ),
                  ),
                  child: Text(
                    i < digits.length ? digits[i] : '',
                    style: const TextStyle(
                      color: AppColors.emerald,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    ),
  );
}
