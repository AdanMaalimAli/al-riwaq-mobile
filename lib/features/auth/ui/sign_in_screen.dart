import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/brand_mark.dart';
import 'package:al_riwaq/core/widgets/motion.dart';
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
                _Brand(compact: MediaQuery.viewInsetsOf(context).bottom > 0),
                Expanded(
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                    child: ColoredBox(
                      color: AppColors.background,
                      child: EaseIn(
                        replay: stage,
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Logo, name and tagline; only the name while the keyboard needs the room.
class _Brand extends StatelessWidget {
  const new({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          compact ? 10 : 28,
          16,
          compact ? 14 : 26,
        ),
        child: Column(
          children: [
            if (!compact) ...[const BrandMark(), const SizedBox(height: 14)],
            Text(
              l10n.appTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: compact ? 20 : 28,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (!compact) ...[
              const SizedBox(height: 4),
              Text(
                l10n.signInTagline,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.goldLight,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
