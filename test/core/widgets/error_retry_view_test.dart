import 'package:al_riwaq/core/data/failure.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

void main() {
  const cases = <Object, String>{
    NetworkFailure(): "Can't reach Al-Riwaq. Check your connection.",
    UnauthorizedFailure(): 'Your session has ended. Sign in again.',
    ForbiddenFailure(): "You don't have access to this.",
    NotFoundFailure(): 'This item no longer exists.',
    ServerFailure(code: 'INTERNAL'):
        "The server couldn't complete this. "
        'Try again shortly.',
    'some string error': 'Something went wrong.',
  };

  for (final MapEntry(key: error, value: message) in cases.entries) {
    testWidgets('shows a localized message for ${error.runtimeType}', (
      tester,
    ) async {
      await tester.pumpLocalized(
        Scaffold(
          body: ErrorRetryView(error: error, onRetry: () {}),
        ),
      );
      expect(find.text(message), findsOneWidget);
    });
  }

  testWidgets('never shows raw exception text', (tester) async {
    await tester.pumpLocalized(
      Scaffold(
        body: ErrorRetryView(
          error: const ServerFailure(code: 'DB_DOWN', message: 'pg timeout'),
          onRetry: () {},
        ),
      ),
    );
    expect(find.textContaining('pg timeout'), findsNothing);
    expect(find.textContaining('DB_DOWN'), findsNothing);
  });

  testWidgets('Try again calls onRetry', (tester) async {
    var retries = 0;
    await tester.pumpLocalized(
      Scaffold(
        body: ErrorRetryView(
          error: const NetworkFailure(),
          onRetry: () => retries++,
        ),
      ),
    );

    await tester.tap(find.text('Try again'));
    expect(retries, 1);
  });

  testWidgets('renders in Arabic', (tester) async {
    await tester.pumpLocalized(
      Scaffold(
        body: ErrorRetryView(error: const NetworkFailure(), onRetry: () {}),
      ),
      locale: ar,
    );
    expect(find.text('حاول مرة أخرى'), findsOneWidget);
  });
}
