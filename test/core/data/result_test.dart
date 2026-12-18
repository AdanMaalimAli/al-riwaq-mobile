import 'package:al_riwaq/core/data/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('guard', () {
    test('wraps a value in Ok', () async {
      final result = await guard(() async => 42);
      expect(result, isA<Ok<int>>().having((r) => r.value, 'value', 42));
    });

    test('passes a thrown Failure through as Err', () async {
      final result = await guard<int>(
        () async => throw const NotFoundFailure(),
      );
      expect(
        result,
        isA<Err<int>>().having(
          (r) => r.failure,
          'failure',
          isA<NotFoundFailure>(),
        ),
      );
    });

    test('turns any other error into UnexpectedFailure', () async {
      final result = await guard<int>(() async => throw StateError('bug'));
      expect(
        result,
        isA<Err<int>>().having(
          (r) => r.failure,
          'failure',
          isA<UnexpectedFailure>().having(
            (f) => f.error,
            'error',
            isStateError,
          ),
        ),
      );
    });
  });

  group('Result', () {
    test('getOrThrow returns the value or throws the failure', () {
      expect(const Ok(1).getOrThrow(), 1);
      expect(
        () => const Err<int>(NetworkFailure()).getOrThrow(),
        throwsA(isA<NetworkFailure>()),
      );
    });

    test('map transforms Ok and keeps Err', () {
      expect(
        const Ok(2).map((v) => v * 2),
        isA<Ok<int>>().having((r) => r.value, 'value', 4),
      );
      const failure = ForbiddenFailure();
      expect(
        const Err<int>(failure).map((v) => v * 2),
        isA<Err<int>>().having((r) => r.failure, 'failure', same(failure)),
      );
    });
  });
}
