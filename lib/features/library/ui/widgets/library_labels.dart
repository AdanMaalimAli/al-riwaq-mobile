import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

IconData libraryIcon(LibraryItemType type) => switch (type) {
  LibraryItemType.pdf => Icons.picture_as_pdf_outlined,
  LibraryItemType.audio => Icons.headphones_outlined,
  LibraryItemType.video => Icons.play_circle_outline,
  LibraryItemType.image => Icons.image_outlined,
  LibraryItemType.link => Icons.link,
};

String libraryTypeName(AppLocalizations l10n, LibraryItemType type) =>
    switch (type) {
      LibraryItemType.pdf => l10n.libraryPdf,
      LibraryItemType.audio => l10n.libraryAudio,
      LibraryItemType.video => l10n.libraryVideo,
      LibraryItemType.image => l10n.libraryImage,
      LibraryItemType.link => l10n.libraryLink,
    };

/// "PDF · 2 MB".
String libraryDetails(AppLocalizations l10n, LibraryItem item) => l10n.join([
  libraryTypeName(l10n, item.type),
  if (item.sizeBytes case final bytes?) _size(l10n, bytes),
]);

String _size(AppLocalizations l10n, int bytes) {
  const mb = 1024 * 1024;
  if (bytes < mb) return l10n.librarySizeKb('${(bytes / 1024).ceil()}');
  final value = (bytes / mb).toStringAsFixed(1);
  return l10n.librarySizeMb(
    value.endsWith('.0') ? value.substring(0, value.length - 2) : value,
  );
}
