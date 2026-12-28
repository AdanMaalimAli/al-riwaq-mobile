import 'package:al_riwaq/features/auth/domain/auth_step.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('phone numbers become international, emails stay as typed', () {
    for (final (typed, expected) in [
      (' ahmed@example.com ', 'ahmed@example.com'),
      ('0712 345 678', '+254712345678'),
      ('0112-345-678', '+254112345678'),
      ('254712345678', '+254712345678'),
      ('00252 61 2345678', '+252612345678'),
      ('+252 61 2345678', '+252612345678'),
      // Not known to be Kenyan: Clerk answers that it needs a country code.
      ('612345678', '612345678'),
    ]) {
      expect(normalizeIdentifier(typed), expected, reason: typed);
    }
  });
}
