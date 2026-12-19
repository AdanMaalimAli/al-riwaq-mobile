import 'package:al_riwaq/core/data/result.dart';

/// Follows `nextCursor` until the list ends and returns every item, or the
/// first failure.
Future<Result<List<T>>> collectPages<T>(
  Future<Result<(List<T>, String?)>> Function(String? cursor) fetchPage,
) async {
  final all = <T>[];
  String? cursor;
  do {
    switch (await fetchPage(cursor)) {
      case Err(:final failure):
        return Err(failure);
      case Ok(value: (final items, final next)):
        all.addAll(items);
        cursor = next;
    }
  } while (cursor != null);
  return Ok(all);
}
