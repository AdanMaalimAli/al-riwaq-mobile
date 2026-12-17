import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Forced app locale for layout testing. `null` follows the device language.
/// Only the debug switch on More writes it, and only in debug builds.
class DebugLocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  void set(Locale? locale) {
    if (kDebugMode) state = locale;
  }
}

final debugLocaleProvider = NotifierProvider<DebugLocaleNotifier, Locale?>(
  DebugLocaleNotifier.new,
);
