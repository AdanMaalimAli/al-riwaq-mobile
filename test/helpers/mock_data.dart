import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:flutter_test/flutter_test.dart';

/// Wednesday 16 Dec 2026, 13:00 in Nairobi. The seeded week is
/// Mon 14 – Sun 20 Dec; Monday's 3 and Tuesday's 2 sessions are DONE.
final seedNow = DateTime.utc(2026, 12, 16, 10);

MockDb seededDb() => MockDb.seed(now: seedNow);

/// The value of an [Ok], or fails the test.
T ok<T>(Result<T> result) => switch (result) {
  Ok(:final value) => value,
  Err(:final failure) => fail('expected Ok, got $failure'),
};

/// The failure of an [Err], or fails the test.
Failure err<T>(Result<T> result) => switch (result) {
  Ok(:final value) => fail('expected Err, got $value'),
  Err(:final failure) => failure,
};

/// Matches a [ServerFailure] with [code].
Matcher isServerFailure(String code) =>
    isA<ServerFailure>().having((f) => f.code, 'code', code);
