import 'dart:async';

import 'package:al_riwaq/core/time/markaz_time.dart';

/// Runs before every test file (Flutter picks it up by name).
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  initTimeZones();
  await testMain();
}
