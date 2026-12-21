import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final ar = lookupAppLocalizations(const Locale('ar'));

  test('bidiText isolates API text whose first letter is Arabic', () {
    expect(bidiText('Yusuf Ali'), 'Yusuf Ali');
    expect(bidiText('يوسف علي'), '\u2067يوسف علي\u2069');
    expect(bidiText('12 سورة الملك'), '\u206712 سورة الملك\u2069');
    expect(bidiText('تجويد · Group A'), '\u2067تجويد · Group A\u2069');
    // English that quotes Arabic letters stays left to right.
    expect(bidiText('Throat letters: ء ه ع.'), 'Throat letters: ء ه ع.');
  });

  test('join isolates the whole line in Arabic only', () {
    expect(en.join(['4:30 PM', '5 students']), '4:30 PM · 5 students');
    expect(ar.join(['a', 'b']), '\u2067a · b\u2069');
    expect(ar.join(['a', 'b'], separator: ' '), '\u2067a b\u2069');
  });

  test('stripBidiMarks removes the marks', () {
    expect(
      stripBidiMarks(isolateRtl('${isolateRtl('3 حصص')} · x')),
      '3 حصص · x',
    );
  });

  // Why: in a left-to-right paragraph, "3 حصص" puts the 3 on the left (read
  // last in Arabic); isolated, it sits on the right where it belongs.
  test('an isolated Arabic line keeps its number on the right in LTR', () {
    double xOf(String text, int index) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: const TextStyle(fontSize: 10)),
        textDirection: TextDirection.ltr,
      )..layout();
      return painter
          .getBoxesForSelection(
            TextSelection(baseOffset: index, extentOffset: index + 1),
          )
          .single
          .left;
    }

    const plain = '3 حصص';
    expect(xOf(plain, 0), lessThan(xOf(plain, 2)));
    final isolated = isolateRtl(plain);
    expect(xOf(isolated, 1), greaterThan(xOf(isolated, 3)));
  });
}
