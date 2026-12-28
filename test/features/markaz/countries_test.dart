import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/features/markaz/domain/countries.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every country has a known time zone and a name', () {
    final zones = timezoneNames();
    for (final locale in const [Locale('en'), Locale('ar')]) {
      final l10n = lookupAppLocalizations(locale);
      final names = {for (final c in countries) l10n.countryName(c.code)};
      expect(names, hasLength(countries.length));
      expect(names, isNot(contains(l10n.countryName(''))));
    }
    for (final c in countries) {
      expect(zones, contains(c.timezone));
      expect(() => markazTime(DateTime.utc(2027), c.timezone), returnsNormally);
    }
  });
}
