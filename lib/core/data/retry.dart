import 'package:al_riwaq/core/data/failure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Riverpod's automatic retry for failed providers, used by the app's
/// ProviderScope. Only a [NetworkFailure] is retried (up to 3 times, with
/// backoff); everything else shows the error state and its Retry button at
/// once, since retrying a 401/403/404 can't help.
Duration? appRetry(int retryCount, Object error) => error is NetworkFailure
    ? ProviderContainer.defaultRetry(retryCount, error, maxRetries: 3)
    : null;
