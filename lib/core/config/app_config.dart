import 'package:flutter/services.dart' show appFlavor;
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppEnv { dev, staging, prod }

/// Build-time settings, read from `config/<flavor>.json` via
/// `--dart-define-from-file`. Values are compiled in, so never put secrets
/// in those files.
class AppConfig {
  const new({
    required this.env,
    required this.apiBaseUrl,
    required this.useMockData,
    this.clerkPublishableKey = '',
    this.sentryDsn = '',
  });

  /// Reads the compiled-in values and checks they match `--flavor`.
  factory fromEnvironment() => AppConfig.parse(
    env: const String.fromEnvironment('APP_ENV'),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
    useMockData: const bool.fromEnvironment('USE_MOCK_DATA'),
    // Empty unless the env file sets it.
    // ignore: avoid_redundant_argument_values
    clerkPublishableKey: const String.fromEnvironment('CLERK_PUBLISHABLE_KEY'),
    sentryDsn: const String.fromEnvironment('SENTRY_DSN'),
    // Analyzer sees appFlavor as null (no --flavor), so it calls this
    // redundant; at runtime it holds the flavor.
    // ignore: avoid_redundant_argument_values
    flavor: appFlavor,
  );

  /// Validation behind [AppConfig.fromEnvironment], separate so it can be
  /// tested without build flags.
  factory parse({
    required String env,
    required String apiBaseUrl,
    required bool useMockData,
    required String sentryDsn,
    String clerkPublishableKey = '',
    String? flavor,
  }) {
    final parsed = AppEnv.values.asNameMap()[env];
    if (parsed == null) {
      throw StateError(
        'APP_ENV is "$env". Run with '
        '--dart-define-from-file=config/<dev|staging|prod>.json',
      );
    }
    if (flavor != null && flavor != env) {
      throw StateError(
        'Flavor "$flavor" was run with config/$env.json. '
        'Use --dart-define-from-file=config/$flavor.json',
      );
    }
    if (apiBaseUrl.isEmpty) {
      throw StateError('API_BASE_URL is missing from config/$env.json');
    }
    if (!useMockData && clerkPublishableKey.isEmpty) {
      throw StateError(
        'CLERK_PUBLISHABLE_KEY is missing from the env file. It is needed '
        'when USE_MOCK_DATA is false.',
      );
    }
    return AppConfig(
      env: parsed,
      apiBaseUrl: apiBaseUrl,
      useMockData: useMockData,
      clerkPublishableKey: clerkPublishableKey,
      sentryDsn: sentryDsn,
    );
  }

  final AppEnv env;
  final String apiBaseUrl;

  /// Mock sign-in and data; false signs in with Clerk and calls the API.
  final bool useMockData;

  /// Which Clerk instance to sign in to. Public by design, not a secret.
  final String clerkPublishableKey;

  /// Sentry project DSN. Empty means error reporting is off.
  final String sentryDsn;

  bool get isProd => env == AppEnv.prod;

  /// Off in dev so local crashes don't land in Sentry.
  bool get sentryEnabled => env != AppEnv.dev && sentryDsn.isNotEmpty;
}

/// Overridden in `main()` with the validated config.
final appConfigProvider = Provider<AppConfig>(
  (ref) => throw UnimplementedError('appConfigProvider not overridden'),
);
