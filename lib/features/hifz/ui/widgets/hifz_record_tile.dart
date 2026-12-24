import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/hifz/providers/hifz_updates.dart';
import 'package:al_riwaq/features/hifz/ui/hifz_labels.dart';
import 'package:al_riwaq/features/hifz/ui/widgets/hifz_actions.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// One entry: "Sabaq · An-Naba 1–16 · Good", then mistakes and the note.
class HifzRecordTile extends StatelessWidget {
  const new({required this.record, super.key});

  final HifzRecord record;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const secondary = TextStyle(color: AppColors.textSecondary, fontSize: 13);
    return HifzActions(
      key: Key('hifz-${record.id}'),
      record: record,
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              hifzSummary(context, record),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (record.mistakes case final mistakes?)
              Text(l10n.hifzMistakesCount(mistakes), style: secondary),
            if (record.notes case final notes?)
              Text(bidiText(notes), style: secondary),
            if (isPendingHifz(record))
              Text(l10n.attendanceSavedOffline, style: secondary),
          ],
        ),
      ),
    );
  }
}
