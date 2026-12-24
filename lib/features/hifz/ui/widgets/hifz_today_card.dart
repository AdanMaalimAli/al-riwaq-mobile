import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/hifz/ui/widgets/hifz_record_tile.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// "Hifz log" on the profile: today's entries, "See all" and +.
class HifzTodayCard extends StatelessWidget {
  const new({required this.studentId, required this.records, super.key});

  final String studentId;
  final List<HifzRecord> records;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Card(
      key: const Key('hifz-card'),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16, end: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.hifzLog,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  key: const Key('hifz-see-all'),
                  onPressed: () =>
                      context.push(AppRoutes.studentHifz(studentId)),
                  style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
                  child: Text(l10n.homeSeeAll),
                ),
                IconButton(
                  key: const Key('hifz-add'),
                  tooltip: l10n.hifzAdd,
                  color: AppColors.emerald,
                  icon: const Icon(Icons.add),
                  onPressed: () => context.push(AppRoutes.newHifz(studentId)),
                ),
              ],
            ),
          ),
          if (records.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                l10n.hifzNothingToday,
                style: const TextStyle(color: AppColors.text, fontSize: 14),
              ),
            ),
          for (final r in records) HifzRecordTile(record: r),
          if (records.isNotEmpty) const SizedBox(height: 6),
        ],
      ),
    );
  }
}
