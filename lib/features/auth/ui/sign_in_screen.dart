import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/auth/providers/sign_in_notifier.dart';
import 'package:al_riwaq/features/auth/ui/widgets/code_form.dart';
import 'package:al_riwaq/features/auth/ui/widgets/identifier_form.dart';
import 'package:al_riwaq/features/auth/ui/widgets/sign_up_form.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Sign in with a one-time code, or create an account.
class SignInScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final stage = ref.watch(signInProvider.select((s) => s.stage));
    ref.listen(signInProvider.select((s) => s.stage), (_, stage) {
      if (stage == SignInStage.signedIn) AppScope.of(context).restart();
    });
    return PopScope(
      canPop: stage == SignInStage.identifier,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) ref.read(signInProvider.notifier).back();
      },
      // Light status bar icons on the dark header.
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: AppColors.deepGreen,
          body: SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 32, 16, 28),
                  child: Column(
                    children: [
                      Text(
                        l10n.appTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.signInTagline,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.goldLight,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    child: ColoredBox(
                      color: AppColors.background,
                      child: IndexedStack(
                        // Keeps what was typed when going back.
                        index: switch (stage) {
                          SignInStage.identifier => 0,
                          SignInStage.signUp => 1,
                          SignInStage.code || SignInStage.signedIn => 2,
                        },
                        children: [
                          const IdentifierForm(),
                          const SignUpForm(),
                          if (stage == SignInStage.code ||
                              stage == SignInStage.signedIn)
                            const CodeForm()
                          else
                            const SizedBox.shrink(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
