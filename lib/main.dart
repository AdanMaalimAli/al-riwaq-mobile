import 'package:al_riwaq/core/api/api_overrides.dart';
import 'package:al_riwaq/core/app_scope.dart';
import 'package:al_riwaq/core/config/app_config.dart';
import 'package:al_riwaq/core/config/layout_direction.dart';
import 'package:al_riwaq/core/data/local/app_database.dart';
import 'package:al_riwaq/core/data/local/device_settings.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_theme.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/assessments/providers/assessment_sync.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/auth/data/auth_repository.dart';
import 'package:al_riwaq/features/auth/data/clerk_auth_repository.dart';
import 'package:al_riwaq/features/chats/providers/chat_live.dart';
import 'package:al_riwaq/features/chats/providers/chat_sync.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_sync.dart';
import 'package:al_riwaq/features/notifications/providers/unread_notifications.dart';
import 'package:al_riwaq/features/settings/providers/language.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  // Fails fast if the env file is missing or doesn't match --flavor.
  final config = AppConfig.fromEnvironment();
  initTimeZones();
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks([
      'Inter',
    ], await rootBundle.loadString('assets/fonts/inter/LICENSE.txt'));
  });
  await runWithErrorReporting(config, () async {
    WidgetsFlutterBinding.ensureInitialized();
    // Read before the first frame, so the app opens in the chosen language.
    final database = AppDatabase.onDevice();
    final settings = await DeviceSettings.load(database);
    // Outlives AppScope restarts: it holds the session.
    final auth = config.useMockData
        ? null
        : await ClerkAuthRepository.start(config.clerkPublishableKey);
    runApp(
      AppScope(
        overrides: [
          appConfigProvider.overrideWithValue(config),
          appDatabaseProvider.overrideWithValue(database),
          deviceSettingsProvider.overrideWithValue(settings),
          if (auth != null) ...apiOverrides(auth),
        ],
        child: const AlRiwaqApp(),
      ),
    );
  });
}

class AlRiwaqApp extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authRepositoryProvider);
    if (auth.isSignedIn && auth.activeMarkazId != null) _keepInSync(ref);
    ref.listen(sessionEndedProvider, (_, ended) {
      if (ended.hasValue) AppScope.of(context).restart();
    });
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: ref.watch(routerProvider),
      locale: ref.watch(languageProvider).locale,
      // Arabic translates the words; the layout stays LTR unless
      // mirrorLayoutForRtl is on.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        // Screens with a dark header set their own.
        value: SystemUiOverlayStyle.dark,
        child: AppLayoutDirection(child: child ?? const SizedBox.shrink()),
      ),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }

  static void _keepInSync(WidgetRef ref) => ref
    // Send what was saved offline (on start, on resume, every 30 s).
    ..listen(attendanceSyncProvider, (_, _) {})
    ..listen(assessmentSyncProvider, (_, _) {})
    ..listen(hifzSyncProvider, (_, _) {})
    ..listen(chatSyncProvider, (_, _) {})
    // Loaded at startup, so Home's bell doesn't wait for Home.
    ..listen(unreadNotificationsProvider, (_, _) {})
    // Incoming messages, for the badges on every screen.
    ..listen(chatLiveProvider, (_, _) {});
}
