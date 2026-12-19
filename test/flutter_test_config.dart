import 'dart:async';

import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// Runs before every test file (Flutter picks it up by name).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Tests have no network: use the default font instead of fetching Inter.
  GoogleFonts.config.allowRuntimeFetching = false;
  initTimeZones();
  // Goldens are generated on Windows and compared on Linux in CI, where
  // anti-aliasing differs by a few pixels. Allow 0.5%.
  if (goldenFileComparator case final LocalFileComparator local) {
    goldenFileComparator = _TolerantComparator(
      local.basedir.resolve('flutter_test_config.dart'),
    );
  }
  await testMain();
}

class _TolerantComparator extends LocalFileComparator {
  new(super.testFile);

  static const _tolerance = 0.005;

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );
    if (result.passed || result.diffPercent <= _tolerance) {
      result.dispose();
      return true;
    }
    final error = await generateFailureOutput(result, golden, basedir);
    result.dispose();
    throw FlutterError(error);
  }
}
