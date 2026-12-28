import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/labeled_field.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:al_riwaq/features/auth/providers/sign_in_notifier.dart';
import 'package:al_riwaq/features/auth/ui/widgets/auth_form.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Name and email, plus a password if Clerk requires one.
class SignUpForm extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends ConsumerState<SignUpForm> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    for (final c in [_firstName, _lastName, _email, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _isComplete(SignUpFields fields) => [
    _firstName,
    _lastName,
    _email,
    if (fields.password) _password,
  ].every((c) => c.text.trim().isNotEmpty);

  void _send(SignUpFields fields) => ref.read(signInProvider.notifier).signUp((
    firstName: _firstName.text.trim(),
    lastName: _lastName.text.trim(),
    email: _email.text.trim(),
    password: fields.password ? _password.text : null,
  ));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final SignInState(:busy, :fields) = ref.watch(signInProvider);

    Widget field(
      String key,
      String label,
      TextEditingController controller, {
      required String autofill,
      TextInputType? keyboard,
      bool name = false,
      InputDecoration? decoration,
      bool obscure = false,
    }) => LabeledField(
      label: label,
      child: TextField(
        key: Key(key),
        controller: controller,
        enabled: !busy,
        keyboardType: keyboard,
        textCapitalization: name
            ? TextCapitalization.words
            : TextCapitalization.none,
        // Names may be Arabic; the rest reads left to right.
        textDirection: name ? null : TextDirection.ltr,
        autocorrect: false,
        obscureText: obscure,
        autofillHints: [autofill],
        textInputAction: TextInputAction.next,
        decoration: decoration ?? const InputDecoration(),
        onChanged: (_) => setState(() {}),
      ),
    );

    return AuthForm(
      title: l10n.signUpTitle,
      fields: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: field(
                'sign-up-first-name',
                l10n.signUpFirstName,
                _firstName,
                autofill: AutofillHints.givenName,
                name: true,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: field(
                'sign-up-last-name',
                l10n.signUpLastName,
                _lastName,
                autofill: AutofillHints.familyName,
                name: true,
              ),
            ),
          ],
        ),
        field(
          'sign-up-email',
          l10n.signUpEmail,
          _email,
          autofill: AutofillHints.email,
          decoration: emailDecoration(_email.text),
          keyboard: TextInputType.emailAddress,
        ),
        if (fields.password) ...[
          field(
            'sign-up-password',
            l10n.signUpPassword,
            _password,
            autofill: AutofillHints.newPassword,
            obscure: !_showPassword,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(
                  _showPassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onPressed: () => setState(() => _showPassword = !_showPassword),
              ),
            ),
          ),
          _PasswordLength(
            length: _password.text.length,
            minimum: fields.passwordLength,
          ),
        ],
      ],
      actions: [
        BusyButton(
          key: const Key('sign-up-continue'),
          label: l10n.signInContinue,
          busy: busy,
          onPressed: _isComplete(fields) ? () => _send(fields) : null,
        ),
        const SizedBox(height: 12),
        TextButton(
          key: const Key('sign-up-back'),
          onPressed: busy ? null : ref.read(signInProvider.notifier).back,
          child: Text(l10n.signInHaveAccount, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

/// Fills up while typing; green with a tick once long enough.
class _PasswordLength extends StatelessWidget {
  const new({required this.length, required this.minimum});

  final int length;
  final int minimum;

  @override
  Widget build(BuildContext context) {
    final enough = length >= minimum;
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        children: [
          AnimatedBar(
            value: length / minimum,
            color: enough ? AppColors.success : AppColors.gold,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                enough ? Icons.check_circle : Icons.circle_outlined,
                size: 18,
                color: enough ? AppColors.success : AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  context.l10n.signUpPasswordHelp(minimum),
                  style: TextStyle(
                    color: enough ? AppColors.emerald : AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
