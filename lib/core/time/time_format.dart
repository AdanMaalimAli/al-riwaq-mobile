import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:intl/intl.dart';

/// Formats UTC instants as wall-clock times in the Markaz timezone, in the
/// app's locale (Arabic gets ص/م). Digits are always Western (0–9), to match
/// counts and stats: Arabic date data defaults to Arabic-Indic digits while
/// Arabic number formats default to Western, which mixed both on one line.
class MarkazTimeFormat {
  new({required this.timezone, required String locale})
    : _time = DateFormat.jm(locale)..useNativeDigits = false,
      _hourMinute = DateFormat('h:mm', locale)..useNativeDigits = false,
      _period = DateFormat('a', locale);

  final String timezone;
  final DateFormat _time;
  final DateFormat _hourMinute;
  final DateFormat _period;

  /// "4:30 PM".
  String time(DateTime utc) => _time.format(markazTime(utc, timezone));

  /// "4:30 PM – 5:15 PM".
  String range(DateTime startUtc, DateTime endUtc) =>
      '${time(startUtc)} – ${time(endUtc)}';

  /// "4:30", for a time column with the period underneath.
  String hourMinute(DateTime utc) =>
      _hourMinute.format(markazTime(utc, timezone));

  /// "PM".
  String period(DateTime utc) => _period.format(markazTime(utc, timezone));
}

/// Formats Markaz calendar dates (from `markazDate`) in the app's locale,
/// with Western digits like [MarkazTimeFormat].
class MarkazDateFormat {
  new(String locale)
    : _month = DateFormat.yMMMM(locale)..useNativeDigits = false,
      _day = DateFormat('EEEE d MMM', locale)..useNativeDigits = false,
      _full = DateFormat.yMMMMEEEEd(locale)..useNativeDigits = false,
      _weekday = DateFormat.E(locale),
      _dayNumber = DateFormat.d(locale)..useNativeDigits = false;

  final DateFormat _month;
  final DateFormat _day;
  final DateFormat _full;
  final DateFormat _weekday;
  final DateFormat _dayNumber;

  /// "December 2026".
  String month(DateTime date) => _month.format(date);

  /// "Monday 14 Dec".
  String day(DateTime date) => _day.format(date);

  /// "Monday, December 14, 2026", for screen readers.
  String full(DateTime date) => _full.format(date);

  /// "Mon".
  String weekday(DateTime date) => _weekday.format(date);

  /// "14".
  String dayNumber(DateTime date) => _dayNumber.format(date);
}
