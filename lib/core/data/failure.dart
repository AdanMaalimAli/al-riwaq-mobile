/// Why a repository call failed. Sealed, so a `switch` over it must handle
/// every case (the compiler checks).
///
/// Failures carry no UI text: widgets map them to localized messages
/// (see `ErrorRetryView`). Implements [Exception] so a provider can throw one
/// and Riverpod surfaces it as `AsyncValue.error`.
sealed class Failure implements Exception {
  const new();
}

/// No connection, DNS failure or timeout. Usually worth retrying.
final class NetworkFailure extends Failure {
  const new();
}

/// 401: the Clerk session is missing or expired. Sign in again.
final class UnauthorizedFailure extends Failure {
  const new();
}

/// 403: the API says this role can't do this.
final class ForbiddenFailure extends Failure {
  const new();
}

/// 404: the record doesn't exist or isn't visible to this user.
final class NotFoundFailure extends Failure {
  const new();
}

/// Any other API error, from the `{ error: { code, message } }` envelope.
final class ServerFailure extends Failure {
  const new({required this.code, this.message, this.statusCode});

  final String code;
  final String? message;
  final int? statusCode;

  @override
  String toString() => 'ServerFailure($statusCode $code: $message)';
}

/// A bug or something nobody planned for. Reported to Sentry by `guard`.
final class UnexpectedFailure extends Failure {
  const new(this.error, [this.stackTrace]);

  final Object error;
  final StackTrace? stackTrace;

  @override
  String toString() => 'UnexpectedFailure($error)';
}
