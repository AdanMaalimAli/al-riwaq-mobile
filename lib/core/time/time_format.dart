import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:intl/intl.dart';

/// Formats UTC instants as wall-clock times in the Markaz timezone, in the
/// app's locale (Arabic gets ص/م). Digits are always Western (0–9), to match
/// counts and stats: Arabic date data defaults to Arabic-Indic digits while
/// Arabic number formats default to Western, which mixed both on one line.
/// In a right-to-left language, times with a period and ranges are
/// isolated right to left (see `bidi.dart`).
class MarkazTimeFormat {
  new({required this.timezone, required String locale})
    : _rtl = Bidi.isRtlLanguage(locale),
      _time = DateFormat.jm(locale)..useNativeDigits = false,
      _hourMinute = DateFormat('h:mm', locale)..useNativeDigits = false,
      _period = DateFormat('a', locale);

  final String timezone;
  final bool _rtl;
  final DateFormat _time;
  final DateFormat _hourMinute;
  final DateFormat _period;

  /// "4:30 PM".
  String time(DateTime utc) =>
      _isolate(_time.format(markazTime(utc, timezone)));

  /// "4:30 PM – 5:15 PM".
  String range(DateTime startUtc, DateTime endUtc) =>
      _isolate('${time(startUtc)} – ${time(endUtc)}');

  /// "4:30", for a time column with the period underneath.
  String hourMinute(DateTime utc) =>
      _hourMinute.format(markazTime(utc, timezone));

  /// "PM".
  String period(DateTime utc) => _period.format(markazTime(utc, timezone));

  String _isolate(String text) => _rtl ? isolateRtl(text) : text;
}

/// Formats Markaz calendar dates (from `markazDate`) in the app's locale,
/// with Western digits like [MarkazTimeFormat]. In a right-to-left language
/// the dates with words are isolated right to left.
class MarkazDateFormat {
  new(String locale)
    : _rtl = Bidi.isRtlLanguage(locale),
      _month = DateFormat.yMMMM(locale)..useNativeDigits = false,
      _day = DateFormat('EEEE d MMM', locale)..useNativeDigits = false,
      _dayLongMonth = DateFormat('EEEE d MMMM', locale)
        ..useNativeDigits = false,
      _shortMonth = DateFormat.yMMM(locale)..useNativeDigits = false,
      _shortDate = DateFormat('d MMM y', locale)..useNativeDigits = false,
      _dayMonth = DateFormat('d MMM', locale)..useNativeDigits = false,
      _full = DateFormat.yMMMMEEEEd(locale)..useNativeDigits = false,
      _weekday = DateFormat.E(locale),
      _weekdayName = DateFormat.EEEE(locale),
      _dayNumber = DateFormat.d(locale)..useNativeDigits = false;

  final bool _rtl;
  final DateFormat _month;
  final DateFormat _day;
  final DateFormat _dayLongMonth;
  final DateFormat _shortMonth;
  final DateFormat _shortDate;
  final DateFormat _dayMonth;
  final DateFormat _full;
  final DateFormat _weekday;
  final DateFormat _weekdayName;
  final DateFormat _dayNumber;

  /// "December 2026".
  String month(DateTime date) => _isolate(_month.format(date));

  /// "Monday 14 Dec".
  String day(DateTime date) => _isolate(_day.format(date));

  /// "Monday 14 December".
  String dayLongMonth(DateTime date) => _isolate(_dayLongMonth.format(date));

  /// "Dec 2026".
  String shortMonth(DateTime date) => _isolate(_shortMonth.format(date));

  /// "14 Dec 2026".
  String shortDate(DateTime date) => _isolate(_shortDate.format(date));

  /// "14 Dec".
  String dayMonth(DateTime date) => _isolate(_dayMonth.format(date));

  /// "Monday, December 14, 2026", for screen readers.
  String full(DateTime date) => _isolate(_full.format(date));

  /// "Mon".
  String weekday(DateTime date) => _isolate(_weekday.format(date));

  /// "Monday".
  String weekdayName(DateTime date) => _isolate(_weekdayName.format(date));

  /// "14".
  String dayNumber(DateTime date) => _dayNumber.format(date);

  String _isolate(String text) => _rtl ? isolateRtl(text) : text;
}
