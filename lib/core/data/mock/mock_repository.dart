import 'dart:async';

import 'package:al_riwaq/core/data/result.dart';

/// Shared behaviour of every `Mock…Repository`: a fake network delay, and
/// errors turned into [Result]s exactly like the API repositories will.
abstract class MockRepository {
  const new({this.latency = defaultLatency});

  static const defaultLatency = Duration(milliseconds: 350);

  final Duration latency;

  Future<Result<T>> run<T>(FutureOr<T> Function() body) => guard(() async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    return await body();
  });
}

/// A page of `items`, with an opaque cursor like the API's.
typedef MockPage<T> = ({List<T> items, String? nextCursor});

/// Cursor pagination over an in-memory list. The cursor is the next offset.
MockPage<T> paginate<T>(List<T> all, {String? cursor, int limit = 20}) {
  if (limit < 1 || limit > 100) {
    throw validationFailure('limit must be between 1 and 100');
  }
  final start = cursor == null ? 0 : int.tryParse(cursor);
  if (start == null || start < 0 || start > all.length) {
    throw validationFailure('cursor is invalid');
  }
  final end = (start + limit).clamp(0, all.length);
  return (
    items: all.sublist(start, end),
    nextCursor: end < all.length ? '$end' : null,
  );
}

/// The API's 400 `VALIDATION_FAILED`.
ServerFailure validationFailure(String message) =>
    ServerFailure(code: 'VALIDATION_FAILED', message: message, statusCode: 400);

/// The API's 409 `CONFLICT`.
ServerFailure conflictFailure(String message) =>
    ServerFailure(code: 'CONFLICT', message: message, statusCode: 409);
