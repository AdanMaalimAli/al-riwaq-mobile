import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/features/assessments/ui/assessment_labels.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/widgets.dart';

String hifzTypeLabel(AppLocalizations l10n, HifzType type) => switch (type) {
  HifzType.newPassage => l10n.hifzNew,
  HifzType.recentRevision => l10n.hifzRecent,
  HifzType.oldRevision => l10n.hifzOld,
};

String hifzTypeShort(AppLocalizations l10n, HifzType type) => switch (type) {
  HifzType.newPassage => l10n.hifzNewShort,
  HifzType.recentRevision => l10n.hifzRecentShort,
  HifzType.oldRevision => l10n.hifzOldShort,
};

/// "Sabaq · An-Naba 1–16 · Good".
String hifzSummary(BuildContext context, HifzRecord r) {
  final l10n = context.l10n;
  final language = Localizations.localeOf(context).languageCode;
  return l10n.join([
    hifzTypeShort(l10n, r.type),
    bidiText(passageLabel(r.surah, r.ayahFrom, r.ayahTo, language)),
    if (r.quality case final quality?) gradeLabel(l10n, quality),
  ]);
}
