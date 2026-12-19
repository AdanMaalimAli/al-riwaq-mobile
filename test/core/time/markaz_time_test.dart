import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DateTime day(int m, int d) => DateTime.utc(2026, m, d);

  test('markazDate uses the Markaz calendar', () {
    // 21:30 UTC Monday is 00:30 Tuesday in Nairobi (UTC+3).
    expect(
      markazDate(DateTime.utc(2026, 12, 14, 21, 30), 'Africa/Nairobi'),
      day(12, 15),
    );
  });

  test('addDays crosses months and years', () {
    expect(addDays(day(12, 28), 7), DateTime.utc(2027, 1, 4));
    expect(addDays(day(12, 1), -1), day(11, 30));
  });

  test('startOfWeek for Monday and Sunday starts', () {
    expect(startOfWeek(day(12, 14), DateTime.monday), day(12, 14));
    expect(startOfWeek(day(12, 20), DateTime.monday), day(12, 14));
    expect(startOfWeek(day(12, 16), DateTime.sunday), day(12, 13));
    expect(startOfWeek(day(12, 13), DateTime.sunday), day(12, 13));
  });

  test('markazDayStart is local midnight in UTC', () {
    expect(
      markazDayStart('Africa/Nairobi', day(12, 14)),
      DateTime.utc(2026, 12, 13, 21),
    );
  });
}
