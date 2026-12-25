import 'dart:async';

import 'package:al_riwaq/core/config/app_config.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Starts Sentry when [AppConfig.sentryEnabled] (never in dev, never without
/// a DSN), then calls [appRunner]. Sentry also catches uncaught Flutter and
/// Dart errors once started.
Future<void> runWithErrorReporting(
  AppConfig config,
  FutureOr<void> Function() appRunner,
) async {
  if (!config.sentryEnabled) {
    await appRunner();
    return;
  }
  await SentryFlutter.init((options) {
    options
      ..dsn = config.sentryDsn
      ..environment = config.env.name
      // Students include children: never attach IPs, cookies or user data.
      ..sendDefaultPii = false
      ..tracesSampleRate = config.isProd ? 0.1 : 1.0;
  }, appRunner: appRunner);
}

/// Reports a caught error. Does nothing while Sentry is off (dev, tests).
Future<void> reportError(Object error, StackTrace? stackTrace) async {
  await Sentry.captureException(error, stackTrace: stackTrace);
}
