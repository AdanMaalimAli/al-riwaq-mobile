import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/error_note.dart';
import 'package:al_riwaq/features/auth/providers/sign_in_notifier.dart';
import 'package:al_riwaq/features/auth/ui/auth_messages.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Layout shared by the sign-in steps: heading, fields, the error, buttons.
class AuthForm extends ConsumerWidget {
  const new({
    required this.title,
    required this.fields,
    required this.actions,
    super.key,
  });

  final String title;
  final List<Widget> fields;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failure = ref.watch(signInProvider.select((s) => s.failure));
    return AutofillGroup(
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          24,
          16,
          24 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ...fields,
          if (failure != null) ErrorNote(authMessage(context.l10n, failure)),
          ...actions,
        ],
      ),
    );
  }
}

/// An envelope, and a tick once [text] looks like an address.
InputDecoration emailDecoration(String text) => InputDecoration(
  prefixIcon: const Icon(Icons.mail_outline),
  suffixIcon: RegExp(r'^\S+@\S+\.\S{2,}$').hasMatch(text.trim())
      ? const Icon(Icons.check_circle, color: AppColors.success)
      : null,
);
