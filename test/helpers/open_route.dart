import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app_overrides.dart';

extension OpenRoute on WidgetTester {
  /// The whole app on a phone screen, with [route] pushed over Home.
  Future<void> openRoute(
    String route,
    List<Override> overrides, {
    Locale? locale,
  }) async {
    usePhoneSize();
    await pumpFullApp(overrides, locale: locale);
    appContainer.read(routerProvider).push<void>(route).ignore();
    await pumpAndSettle();
  }

  ProviderContainer get appContainer =>
      ProviderScope.containerOf(element(find.byType(AlRiwaqApp)));

  /// Scrolls to the widget with [key], taps it and waits.
  Future<void> tapKey(String key) async {
    final finder = find.byKey(Key(key));
    await ensureVisible(finder);
    await pumpAndSettle();
    await tap(finder);
    await pumpAndSettle();
  }
}
