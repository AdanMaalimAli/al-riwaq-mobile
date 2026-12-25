import 'package:al_riwaq/core/data/mock/mock_db.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/app_overrides.dart';
import '../../../helpers/golden.dart';
import '../../../helpers/open_route.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late MockDb db;

  setUp(() => db = MockDb.seed(now: mondayNow));

  testWidgets('lists items, filters by type, opens the viewer', (tester) async {
    await tester.openRoute(AppRoutes.library, mockOverrides(db));
    expect(find.text('Izhar chart'), findsOneWidget);
    expect(find.text('PDF · 2 MB'), findsOneWidget);
    expect(find.text('PDF · 400 KB'), findsOneWidget);
    expect(find.text('Audio · 8 MB'), findsOneWidget);
    await expectLater(
      find.byType(AlRiwaqApp),
      matchesGoldenFile(golden('library')),
    );

    await tester.tapKey('library-filter-audio');
    expect(find.text('Izhar chart'), findsNothing);
    expect(find.text('Idgham recitation examples'), findsOneWidget);

    await tester.tapKey('library-library_tajweed_2');
    expect(find.byKey(const Key('library-viewer')), findsOneWidget);
    expect(find.text('Opening files is coming soon'), findsOneWidget);
    expect(
      find.text('Listen and repeat: with and without ghunnah.'),
      findsOneWidget,
    );
  });

  testWidgets('empty', (tester) async {
    db.library.clear();
    await tester.openRoute(AppRoutes.library, mockOverrides(db));
    expect(find.text('No items in the library'), findsOneWidget);
  });

  testWidgets('an unknown item shows the error', (tester) async {
    await tester.openRoute(AppRoutes.libraryItem('nope'), mockOverrides(db));
    expect(find.text('Try again'), findsOneWidget);
  });

  testWidgets('Arabic', (tester) async {
    await tester.openRoute(AppRoutes.library, mockOverrides(db), locale: ar);
    expect(findText('المكتبة الرقمية'), findsOneWidget);
    expectNoTruncatedText(tester);
  });
}
