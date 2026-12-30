import 'package:al_riwaq/core/config/layout_direction.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const en = Locale('en');
const ar = Locale('ar');

extension PumpApp on WidgetTester {
  /// Renders [child] alone with providers and localizations, without the
  /// router or tab bar.
  Future<void> pumpLocalized(Widget child, {Locale locale = en}) async {
    await pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) =>
              AppLayoutDirection(child: child ?? const SizedBox.shrink()),
          home: child,
        ),
      ),
    );
    await pumpAndSettle();
  }
}

/// Text direction where [finder] sits.
TextDirection directionOf(WidgetTester tester, Finder finder) =>
    Directionality.of(tester.element(finder));

/// Fails if any text on screen is cut short (ellipsis or maxLines). Arabic
/// runs longer than English and must wrap instead. [except]: texts that may
/// be cut (previews of what someone wrote); the Markaz name in the top bar
/// always may.
void expectNoTruncatedText(WidgetTester tester, {Finder? except}) {
  final allowed = {
    for (final e
        in find.byKey(const Key('markaz-name'), skipOffstage: false).evaluate())
      ?e.findRenderObject(),
    for (final e in except?.evaluate() ?? const <Element>[])
      ?e.findRenderObject(),
  };
  final cut = [
    for (final p in tester.allRenderObjects.whereType<RenderParagraph>())
      if (p.didExceedMaxLines && !allowed.contains(p)) p.text.toPlainText(),
  ];
  expect(cut, isEmpty, reason: 'Truncated text');
}

/// Like `find.text`, ignoring the right-to-left isolate marks that wrap
/// Arabic text (`bidi.dart`): `findText('ابدأ الحصة')`.
Finder findText(String text) => find.byWidgetPredicate(
  (w) => switch (w) {
    Text(:final data?) => stripBidiMarks(data) == text,
    Text(:final textSpan?) => stripBidiMarks(textSpan.toPlainText()) == text,
    _ => false,
  },
  description: 'text "$text" (ignoring bidi marks)',
);
