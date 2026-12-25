import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// After signing out. Stands in for the sign-in screen (step 12).
class SignedOutScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: AppColors.deepGreen,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Text(
                l10n.appTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.gold,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.signedOutTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.surface, fontSize: 16),
              ),
              const Spacer(),
              FilledButton(
                key: const Key('sign-in'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.gold,
                  foregroundColor: AppColors.deepGreen,
                ),
                onPressed: () async {
                  final app = AppScope.of(context);
                  await ref.read(authRepositoryProvider).signIn();
                  app.restart();
                },
                child: Text(l10n.signIn),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
