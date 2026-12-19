import 'package:al_riwaq/core/data/mock/mock_repository.dart';
import 'package:al_riwaq/core/data/result.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/mock_data.dart';

class _Probe extends MockRepository {
  const new({super.latency});
}

void main() {
  group('MockRepository.run', () {
    test('waits for the latency before answering', () async {
      final watch = Stopwatch()..start();
      final result = await const _Probe(latency: Duration(milliseconds: 40))
          .run(() => 1);
      expect(ok(result), 1);
      expect(watch.elapsedMilliseconds, greaterThanOrEqualTo(40));
    });

    test('has a small default latency', () {
      expect(MockRepository.defaultLatency, greaterThan(Duration.zero));
      expect(
        MockRepository.defaultLatency,
        lessThanOrEqualTo(const Duration(seconds: 1)),
      );
    });

    test('turns thrown failures into Err', () async {
      final result = await const _Probe(latency: Duration.zero)
          .run<int>(() => throw const NotFoundFailure());
      expect(err(result), isA<NotFoundFailure>());
    });
  });

  group('paginate', () {
    final items = List.generate(5, (i) => i);

    test('pages with an opaque cursor until null', () {
      final first = paginate(items, limit: 2);
      expect(first.items, [0, 1]);
      final second = paginate(items, cursor: first.nextCursor, limit: 2);
      expect(second.items, [2, 3]);
      final last = paginate(items, cursor: second.nextCursor, limit: 2);
      expect(last.items, [4]);
      expect(last.nextCursor, isNull);
    });

    test('rejects a bad limit or cursor with VALIDATION_FAILED', () {
      expect(
        () => paginate(items, limit: 0),
        throwsA(isServerFailure('VALIDATION_FAILED')),
      );
      expect(
        () => paginate(items, limit: 101),
        throwsA(isServerFailure('VALIDATION_FAILED')),
      );
      expect(
        () => paginate(items, cursor: 'abc'),
        throwsA(isServerFailure('VALIDATION_FAILED')),
      );
    });
  });
}
