import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/busy_button.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/page_heading.dart';
import 'package:al_riwaq/features/auth/providers/session_controller.dart';
import 'package:al_riwaq/features/markaz/providers/start_notifier.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// After signing in without an active Markaz: opens theirs, or
/// says there is none yet.
class StartScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    ref.listen(startProvider, (_, start) {
      if (start.value == StartState.ready) AppScope.of(context).restart();
    });
    return Scaffold(
      appBar: AppBar(
        actions: [
          TextButton(
            key: const Key('start-sign-out'),
            style: TextButton.styleFrom(foregroundColor: AppColors.emerald),
            onPressed: () async {
              final app = AppScope.of(context);
              await ref.read(sessionControllerProvider).signOut();
              app.restart();
            },
            child: Text(l10n.signOut),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: AsyncBody(
        value: ref.watch(startProvider),
        loadingLabel: l10n.startLoading,
        onRetry: () => ref.invalidate(startProvider),
        builder: (_) => const _NoMarkaz(),
      ),
    );
  }
}

class _NoMarkaz extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: PageHeading(l10n.startTitle),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              EmptyState(icon: Icons.mosque_outlined, label: l10n.startNone),
              const SizedBox(height: 16),
              BusyButton(
                key: const Key('start-check-again'),
                label: l10n.startCheckAgain,
                busy: ref.watch(startProvider).isLoading,
                onPressed: () => ref.invalidate(startProvider),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
