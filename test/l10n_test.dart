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
}
