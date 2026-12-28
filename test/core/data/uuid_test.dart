import 'package:al_riwaq/core/data/uuid.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('is a version 4 UUID, as the API requires, and differs each time', () {
    final ids = {for (var i = 0; i < 200; i++) newUuid()};
    expect(ids, hasLength(200));
    final pattern = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );
    expect(ids, everyElement(matches(pattern)));
  });
}
