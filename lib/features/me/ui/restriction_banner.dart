import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/status_banner.dart';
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
    final restriction = ref.watch(meProvider).value?.restriction;
    if (restriction == null) return const SizedBox.shrink();
    return StatusBanner(
      icon: Icons.lock_outline,
      text: restrictionMessage(context.l10n, restriction),
    );
  }
}
