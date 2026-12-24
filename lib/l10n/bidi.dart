import 'package:al_riwaq/l10n/gen/app_localizations.dart';
import 'package:intl/intl.dart';

// The layout stays left-to-right in Arabic (`mirrorLayoutForRtl`), so every
// paragraph is LTR. Inside an LTR paragraph, Arabic text whose ends are a
// number, Latin, a name or punctuation reads in the wrong order ("3 حصص"
// puts the 3 on the left). Wrapping it in a right-to-left isolate fixes the
// order while the text stays left-aligned. In a mirrored layout the marks
// change nothing.
//
// Every Arabic ARB value is wrapped (test/l10n_test.dart checks). Code that
// shows API text or joins strings goes through the helpers below.

/// RIGHT-TO-LEFT ISOLATE: starts a run that reads right to left.
const rli = '\u2067';

/// POP DIRECTIONAL ISOLATE: ends the run [rli] started.
const pdi = '\u2069';

/// [text] in a right-to-left isolate.
String isolateRtl(String text) => '$rli$text$pdi';

/// Text from the API (names, topics, notes, titles, places): isolated when
/// it is Arabic, unchanged otherwise. Use it wherever such text is shown,
/// alone or inside a translated string.
///
/// "Arabic" means its first letter is Arabic (or another right-to-left
/// script), the rule Unicode uses for a paragraph's direction. An English
/// note that quotes Arabic letters ("Throat letters: ء ه ع") stays as is.
String bidiText(String text) =>
    Bidi.startsWithRtl(text) ? isolateRtl(text) : text;

/// [bidiText] for text of several lines (chat messages): an isolate ends at
/// a line break, so each line gets its own.
String bidiLines(String text) => text.split('\n').map(bidiText).join('\n');

/// Removes the isolate marks, for comparing displayed text.
String stripBidiMarks(String text) =>
    text.replaceAll(rli, '').replaceAll(pdi, '');

extension BidiJoin on AppLocalizations {
  /// Joins already-translated [parts] for display ("4:30 PM · 5 students").
  /// In a right-to-left language the whole line is isolated, so the parts
  /// read in order from the right.
  String join(Iterable<String> parts, {String separator = ' · '}) {
    final line = parts.join(separator);
    return Bidi.isRtlLanguage(localeName) ? isolateRtl(line) : line;
  }
}
