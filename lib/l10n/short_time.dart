import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/widgets.dart';

/// When something happened, for lists: the time today, "Yesterday", else the
/// date. [today] is the Markaz date.
String shortTimeLabel(
  BuildContext context,
  DateTime at, {
  required String timezone,
  required DateTime today,
}) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final date = markazDate(at, timezone);
  if (date == today) {
    return MarkazTimeFormat(timezone: timezone, locale: locale).time(at);
  }
  if (date == addDays(today, -1)) return context.l10n.chatsYesterday;
  final format = MarkazDateFormat(locale);
  return date.year == today.year
      ? format.dayMonth(date)
      : format.shortDate(date);
}
