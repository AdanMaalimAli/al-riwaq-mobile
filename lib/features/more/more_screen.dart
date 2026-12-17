import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:al_riwaq/l10n/debug_locale.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class MoreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.moreTitle)),
      body: Column(
        children: [
          Expanded(
            child: PlaceholderView(
              icon: Icons.menu,
              label: context.l10n.moreEmpty,
            ),
          ),
          // Compiled out of release builds: kDebugMode is a const false there.
          if (kDebugMode) const _DebugArabicSwitch(),
        ],
      ),
    );
  }
}

class _DebugArabicSwitch extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isArabic = ref.watch(debugLocaleProvider)?.languageCode == 'ar';
    return SafeArea(
      top: false,
      child: SwitchListTile(
        secondary: const Icon(Icons.translate),
        title: Text(context.l10n.debugArabicSwitch),
        value: isArabic,
        onChanged: (on) => ref
            .read(debugLocaleProvider.notifier)
            .set(on ? const Locale('ar') : const Locale('en')),
      ),
    );
  }
}
