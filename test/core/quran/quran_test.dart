import 'package:al_riwaq/core/quran/quran.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('juzOf respects boundaries inside and between surahs', () {
    expect(juzOf(1, 1), 1);
    expect(juzOf(2, 141), 1);
    expect(juzOf(2, 142), 2);
    expect(juzOf(9, 92), 10);
    expect(juzOf(9, 93), 11);
    expect(juzOf(66, 12), 28);
    expect(juzOf(67, 1), 29);
    expect(juzOf(77, 50), 29);
    expect(juzOf(114, 6), 30);
  });

  test('ayah counts add up to 6236', () {
    expect([for (var s = 1; s <= 114; s++) ayahCount(s)].length, 114);
    expect(
      [for (var s = 1; s <= 114; s++) ayahCount(s)].reduce((a, b) => a + b),
      6236,
    );
    expect(ayahCount(2), 286);
    expect(ayahCount(67), 30);
    expect(ayahCount(114), 6);
  });

  test('surah search by number, name and Arabic', () {
    expect(searchSurahs('67'), [67]);
    expect(searchSurahs('al mulk'), [67]);
    expect(searchSurahs('naziat'), [79]);
    expect(searchSurahs('الاخلاص'), [112]);
    expect(searchSurahs(''), hasLength(114));
  });

  test('names line up with surah numbers in both languages', () {
    expect(surahName(1, 'en'), 'Al-Fatihah');
    expect(surahName(36, 'en'), 'Ya-Sin');
    expect(surahName(67, 'en'), 'Al-Mulk');
    expect(surahName(114, 'en'), 'An-Nas');
    expect(surahName(1, 'ar'), 'الفاتحة');
    expect(surahName(36, 'ar'), 'يس');
    expect(surahName(67, 'ar'), 'الملك');
    expect(surahName(114, 'ar'), 'الناس');
  });
}
