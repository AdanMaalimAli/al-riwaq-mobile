import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/me/providers/me_provider.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Says why the Markaz is read-only or closed to the caller; nothing when it
/// is neither.
class RestrictionBanner extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final text = switch (ref.watch(meProvider).value?.restriction) {
      null => null,
      MarkazRestriction.markazPending => l10n.bannerPending,
      MarkazRestriction.markazSuspended => l10n.bannerSuspended,
      MarkazRestriction.subscriptionPastDue => l10n.bannerPastDue,
    };
    if (text == null) return const SizedBox.shrink();
    return Semantics(
      container: true,
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: AppColors.dangerBg,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.dangerText),
        ),
      ),
    );
  }
}
