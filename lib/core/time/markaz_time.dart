import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _initialized = false;

/// Loads the IANA timezone database, with every name the API accepts (the
/// smaller sets lack Africa/Mogadishu and others). Call once before using [markazTime]
/// (main() and the test config do).
void initTimeZones() {
  if (_initialized) return;
  tzdata.initializeTimeZones();
  _initialized = true;
}

/// [utc] as wall-clock time in the Markaz [timezone] (e.g. Africa/Nairobi).
tz.TZDateTime markazTime(DateTime utc, String timezone) =>
    tz.TZDateTime.from(utc, tz.getLocation(timezone));

/// The UTC instant of a wall-clock time in the Markaz [timezone].
DateTime markazToUtc(
  String timezone,
  int year,
  int month,
  int day, [
  int hour = 0,
  int minute = 0,
]) => tz.TZDateTime(
  tz.getLocation(timezone),
  year,
  month,
  day,
  hour,
  minute,
).toUtc();

/// The Markaz calendar date of [utc], as a date-only `DateTime.utc(y, m, d)`.
/// Date-only values are compared and stepped as plain dates: never convert
/// them to local time.
DateTime markazDate(DateTime utc, String timezone) {
  final t = markazTime(utc, timezone);
  return DateTime.utc(t.year, t.month, t.day);
}

/// "2026-12-14", how the API sends a calendar date.
String isoDate(DateTime date) => date.toIso8601String().substring(0, 10);

/// The calendar date of [iso] ("2026-12-14"), as from [markazDate].
DateTime parseIsoDate(String iso) => DateTime.parse('${iso}T00:00:00Z');

/// [date] moved by [days] calendar days.
DateTime addDays(DateTime date, int days) =>
    DateTime.utc(date.year, date.month, date.day + days);

/// The first day of [date]'s week, for weeks starting on [firstWeekday]
/// (`DateTime.monday` … `DateTime.sunday`).
DateTime startOfWeek(DateTime date, int firstWeekday) =>
    addDays(date, -((date.weekday - firstWeekday) % 7));

/// The UTC instant [date] begins in the Markaz [timezone].
DateTime markazDayStart(String timezone, DateTime date) =>
    markazToUtc(timezone, date.year, date.month, date.day);

/// Every time zone named after a city ("Africa/Nairobi"), sorted.
List<String> timezoneNames() => [
  for (final name in tz.timeZoneDatabase.locations.keys)
    if (name.contains('/') && !name.startsWith('Etc/')) name,
]..sort();
