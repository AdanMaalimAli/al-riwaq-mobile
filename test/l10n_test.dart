import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Set<String> _messageKeys(String path) {
  final json =
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  return json.keys.where((k) => !k.startsWith('@')).toSet();
}

void main() {
  test('Arabic ARB translates every English key and nothing extra', () {
    final en = _messageKeys('lib/l10n/arb/app_en.arb');
    final ar = _messageKeys('lib/l10n/arb/app_ar.arb');

    expect(en.difference(ar), isEmpty, reason: 'missing in app_ar.arb');
    expect(ar.difference(en), isEmpty, reason: 'unknown keys in app_ar.arb');
  });

  test('every Arabic value is isolated right to left', () {
    final ar = jsonDecode(
      File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final unwrapped = [
      for (final MapEntry(:key, :value) in ar.entries)
        if (!key.startsWith('@'))
          if (value is! String ||
              !value.startsWith('\u2067') ||
              !value.endsWith('\u2069'))
            key,
    ];
    expect(
      unwrapped,
      isEmpty,
      reason: r'wrap these app_ar.arb values in \u2067…\u2069 (see lib/l10n/bidi.dart)',
    );
  });
}
