import 'package:timezone/data/latest_10y.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _initialized = false;

/// Loads the IANA timezone database. Call once before using [markazTime]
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
