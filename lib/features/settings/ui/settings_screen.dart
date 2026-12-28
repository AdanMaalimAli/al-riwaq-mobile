import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/more/ui/widgets/menu_card.dart';
import 'package:al_riwaq/features/settings/providers/app_version.dart';
import 'package:al_riwaq/features/settings/providers/language.dart';
import 'package:al_riwaq/features/settings/providers/notification_preferences.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Language, which notifications to get, and the app version.
class SettingsScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final language = ref.watch(languageProvider);
    return Scaffold(
      appBar: AppBar(title: WrappingTitle(l10n.moreSettings)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
        children: [
          SectionHeading(l10n.settingsLanguage),
          MenuCard(
            children: [
              for (final option in AppLanguage.values)
                ListTile(
                  key: Key('language-${option.name}'),
                  selected: option == language,
                  title: Text(switch (option) {
                    AppLanguage.device => l10n.settingsLanguageDevice,
                    AppLanguage.english => l10n.settingsLanguageEnglish,
                    AppLanguage.arabic => l10n.settingsLanguageArabic,
                  }),
                  trailing: option == language
                      ? const Icon(Icons.check, color: AppColors.emerald)
                      : null,
                  onTap: () => ref.read(languageProvider.notifier).set(option),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const _NotificationToggles(),
          MenuCard(
            children: [
              MenuRow(
                icon: Icons.info_outline,
                label: l10n.settingsVersion,
                note: ref.watch(appVersionProvider).value,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NotificationToggles extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;

    Future<void> toggle(NotificationPreference p, bool on) async {
      final messenger = ScaffoldMessenger.of(context);
      final failure = await ref
          .read(notificationPreferencesProvider.notifier)
          .toggle(p.type, on: on);
      if (failure == null) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            '${l10n.settingsSaveFailed} ${failureMessage(l10n, failure)}',
          ),
        ),
      );
    }

    final preferences = ref.watch(notificationPreferencesProvider);
    if (preferences.value case []) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeading(l10n.homeNotifications),
        preferences.when(
          loading: () => const SkeletonBox(height: 224, radius: 14),
          error: (error, _) => ErrorRetryView(
            error: error,
            onRetry: () => ref.invalidate(notificationPreferencesProvider),
          ),
          data: (preferences) => MenuCard(
            children: [
              for (final p in preferences)
                // A type this version doesn't know has no name to show.
                if (_label(l10n, p.type) case final label?)
                  SwitchListTile(
                    key: Key('notify-${p.type}'),
                    title: Text(label),
                    value: p.push,
                    onChanged: (on) => toggle(p, on),
                  ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  static String? _label(AppLocalizations l10n, String type) => switch (type) {
    'class.starting' => l10n.settingsNotifyStarting,
    'class.cancelled' => l10n.settingsNotifyCancelled,
    'message.new' => l10n.settingsNotifyMessage,
    'student.joined' => l10n.settingsNotifyJoined,
    _ => null,
  };
}
