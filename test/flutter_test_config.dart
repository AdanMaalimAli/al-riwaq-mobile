import 'dart:async';

import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:google_fonts/google_fonts.dart';

/// Runs before every test file (Flutter picks it up by name).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Tests have no network: use the default font instead of fetching Inter.
  GoogleFonts.config.allowRuntimeFetching = false;
  initTimeZones();
  await testMain();
}
