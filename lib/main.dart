import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/config/layout_direction.dart';
import 'package:al_riwaq/core/data/retry.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_theme.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/chats/providers/chat_live.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:al_riwaq/l10n/debug_locale.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  // Fails fast if the env file is missing or doesn't match --flavor.
  final config = AppConfig.fromEnvironment();
  initTimeZones();
  await runWithErrorReporting(
    config,
    () => runApp(
      ProviderScope(
        retry: appRetry,
        overrides: [appConfigProvider.overrideWithValue(config)],
        child: const AlRiwaqApp(),
      ),
    ),
  );
}

class AlRiwaqApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Send what was saved offline (on start, on resume, every 30 s).
    ref
      ..listen(attendanceSyncProvider, (_, _) {})
      ..listen(assessmentSyncProvider, (_, _) {})
      ..listen(hifzSyncProvider, (_, _) {})
      ..listen(chatSyncProvider, (_, _) {})
      // Incoming messages, for the badges on every screen.
      ..listen(chatLiveProvider, (_, _) {});
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: ref.watch(routerProvider),
      locale: ref.watch(debugLocaleProvider),
      // Arabic translates the words; the layout stays LTR unless
      // mirrorLayoutForRtl is on.
      builder: (context, child) =>
          AppLayoutDirection(child: child ?? const SizedBox.shrink()),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
