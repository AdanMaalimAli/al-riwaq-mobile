import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Whether a right-to-left language (Arabic) mirrors the layout.
///
/// false (decided Dec 2026): Arabic translates the words only. The layout
/// stays left-to-right as in English, so icons, the tab bar, arrows and the
/// week strip don't move. true: the normal RTL mirror.
///
/// This is the one switch for it. Tests change it by overriding
/// [mirrorLayoutForRtlProvider].
const mirrorLayoutForRtl = false;

final mirrorLayoutForRtlProvider = Provider<bool>((ref) => mirrorLayoutForRtl);

/// Applies [mirrorLayoutForRtlProvider] to the whole app. Used as
/// `MaterialApp.builder`, so it sits under the localizations (which set
/// RTL for Arabic) and above every route, dialog and sheet.
class AppLayoutDirection extends ConsumerWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(mirrorLayoutForRtlProvider)) return child;
    return Directionality(textDirection: TextDirection.ltr, child: child);
  }
}
