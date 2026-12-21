import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:al_riwaq/l10n/user_title.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final en = lookupAppLocalizations(const Locale('en'));
  final ar = lookupAppLocalizations(const Locale('ar'));

  test('every title, in English and Arabic', () {
    expect(en.titledName(UserTitle.ustadh, 'Ahmed'), 'Ustadh Ahmed');
    expect(en.titledName(UserTitle.ustadha, 'Hafsa'), 'Ustadha Hafsa');
    expect(en.titledName(UserTitle.sheikh, 'Ahmed'), 'Sheikh Ahmed');
    expect(en.titledName(UserTitle.shaykha, 'Hafsa'), 'Shaykha Hafsa');
    expect(
      ar.titledName(UserTitle.ustadh, 'Ahmed'),
      isolateRtl('الأستاذ Ahmed'),
    );
    expect(
      ar.titledName(UserTitle.ustadha, 'Hafsa'),
      isolateRtl('الأستاذة Hafsa'),
    );
    expect(ar.titledName(UserTitle.sheikh, 'Ahmed'), isolateRtl('الشيخ Ahmed'));
    expect(
      ar.titledName(UserTitle.shaykha, 'Hafsa'),
      isolateRtl('الشيخة Hafsa'),
    );
  });

  test('an Arabic name is isolated inside the title', () {
    expect(
      ar.titledName(UserTitle.ustadh, 'أحمد'),
      isolateRtl('الأستاذ ${isolateRtl('أحمد')}'),
    );
    expect(
      en.titledName(UserTitle.ustadh, 'أحمد'),
      'Ustadh ${isolateRtl('أحمد')}',
    );
    expect(en.titledName(null, 'أحمد'), isolateRtl('أحمد'));
  });

  test('no title: the name alone', () {
    expect(en.titledName(null, 'Ahmed'), 'Ahmed');
    expect(ar.titledName(null, 'Ahmed'), 'Ahmed');
  });
}
