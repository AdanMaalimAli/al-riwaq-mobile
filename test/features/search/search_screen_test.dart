import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/features/search/providers/search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/app_overrides.dart';
import '../../helpers/golden.dart';
import '../../helpers/open_route.dart';
import '../../helpers/pump_app.dart';

Finder key(String k) => find.byKey(Key(k));

void main() {
  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(key('search-field'), text);
    await tester.pump(SearchQuery.debounce);
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, {Locale? locale}) => tester.openRoute(
    AppRoutes.search,
    mockOverrides(MockDb.seed(now: mondayNow)),
    locale: locale,
  );

  test('every word must match, in any field', () {
    expect(matchesSearch('hifz  group a', ['Hifz Juz 30', 'Group A']), isTrue);
    expect(matchesSearch('hifz b', ['Tajweed', 'Group B', null]), isFalse);
  });

  testWidgets('finds classes and their sessions, and opens a class', (
    tester,
  ) async {
    await open(tester);
    expect(key('search-results'), findsNothing);
    await search(tester, 'tajweed');
    expect(find.text('Classes'), findsOneWidget);
    expect(find.text('Sessions'), findsOneWidget);
    // Today's class at 16:30 is the first one coming.
    expect(
      key('search-session-session_class_tajweed_a_20261214'),
      findsOneWidget,
    );
    await tester.tap(find.text('Tajweed Level 2 · Group A').first);
    await tester.pumpAndSettle();
    expect(key('search-field'), findsNothing);
  });

  testWidgets('finds students; clearing empties the results', (tester) async {
    await open(tester);
    await search(tester, 'yusuf');
    expect(find.text('Yusuf Ali'), findsOneWidget);
    expect(find.text('Classes'), findsNothing);
    await tester.tapKey('search-clear');
    expect(find.text('Yusuf Ali'), findsNothing);
  });

  testWidgets('says when nothing matches', (tester) async {
    await open(tester);
    await search(tester, 'zzz');
    expect(find.text('No results'), findsOneWidget);
  });

  for (final locale in [en, ar]) {
    testWidgets('golden, ${locale.languageCode}', (tester) async {
      await open(tester, locale: locale);
      await search(tester, 'tajweed');
      expectNoTruncatedText(tester);
      // The cursor blinks.
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile(golden('search_${locale.languageCode}')),
      );
    });
  }
}
