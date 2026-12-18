import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/observability/error_reporting.dart';

export 'package:al_riwaq/core/data/failure.dart';

/// What every repository method returns: [Ok] with a value or [Err] with a
/// [Failure]. Like a TypeScript `{ ok: true, value } | { ok: false, error }`
/// union; read it with a `switch`:
///
/// ```dart
/// switch (await repo.getClass(id)) {
///   case Ok(:final value): ...
///   case Err(:final failure): ...
/// }
/// ```
sealed class Result<T> {
  const new();

  /// The value, or throws the [Failure]. Use inside Riverpod providers so the
  /// failure becomes `AsyncValue.error`.
  T getOrThrow() => switch (this) {
    Ok(:final value) => value,
    Err(:final failure) => throw failure,
  };

  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Ok(:final value) => Ok(transform(value)),
    Err(:final failure) => Err(failure),
  };
}

final class Ok<T> extends Result<T> {
  const new(this.value);

  final T value;
}

final class Err<T> extends Result<T> {
  const new(this.failure);

  final Failure failure;
}

/// Runs [body] and wraps the outcome. A thrown [Failure] becomes [Err] as is;
/// anything else becomes [UnexpectedFailure] and is reported to Sentry.
Future<Result<T>> guard<T>(Future<T> Function() body) async {
  try {
    return Ok(await body());
  } on Failure catch (failure) {
    return Err(failure);
  } on Object catch (error, stackTrace) {
    await reportError(error, stackTrace);
    return Err(UnexpectedFailure(error, stackTrace));
  }
}
