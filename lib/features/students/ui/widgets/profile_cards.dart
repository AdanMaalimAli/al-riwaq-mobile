import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/quran/quran.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

const _titleStyle = TextStyle(
  color: AppColors.textSecondary,
  fontSize: 13,
  fontWeight: FontWeight.w600,
);
const _strongStyle = TextStyle(
  color: AppColors.text,
  fontSize: 15,
  fontWeight: FontWeight.w600,
);

class _ProfileCard extends StatelessWidget {
  const new({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: _titleStyle),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    ),
  );
}

/// [label] on the leading side, [value] on the other; both wrap.
class _LabelValue extends StatelessWidget {
  const new({
    required this.label,
    required this.value,
    this.labelStyle = const TextStyle(
      color: AppColors.textSecondary,
      fontSize: 13,
    ),
    this.valueStyle = const TextStyle(
      color: AppColors.text,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    ),
  });

  final String label;
  final String value;
  final TextStyle labelStyle;
  final TextStyle valueStyle;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: Text(label, style: labelStyle)),
      const SizedBox(width: 12),
      Expanded(
        child: Text(value, textAlign: TextAlign.end, style: valueStyle),
      ),
    ],
  );
}

/// Per course: percent bar and, for memorisation, the current position and
/// juz completed.
class ProgressCard extends StatelessWidget {
  const new({required this.progress, super.key});

  final List<StudentProgress> progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    return _ProfileCard(
      title: l10n.studentProgress,
      children: [
        if (progress.isEmpty) Text(l10n.studentNoProgress, style: _strongStyle),
        for (final (i, p) in progress.indexed) ...[
          if (i > 0) const Divider(height: 32),
          _LabelValue(
            label: bidiText(p.course.title),
            value: l10n.studentPercent(p.percent),
            labelStyle: _strongStyle,
            valueStyle: _strongStyle.copyWith(color: AppColors.goldDark),
          ),
          const SizedBox(height: 8),
          // The percent is already read out above.
          ExcludeSemantics(
            child: LinearProgressIndicator(
              value: p.percent / 100,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
              color: AppColors.emerald,
              backgroundColor: AppColors.neutralBg,
            ),
          ),
          if (p.currentSurah case final surah?) ...[
            const SizedBox(height: 12),
            _LabelValue(
              label: l10n.studentCurrentPosition,
              value: switch (p.currentAyah) {
                final ayah? => l10n.studentSurahAyah(
                  bidiText(surahName(surah, language)),
                  ayah,
                ),
                null => bidiText(surahName(surah, language)),
              },
            ),
            const SizedBox(height: 6),
            _LabelValue(
              label: l10n.studentJuzCompleted,
              value: '${p.juzCompleted}',
            ),
          ],
        ],
      ],
    );
  }
}

/// Attendance rate of the last 30 days, with the counts behind it.
class AttendanceCard extends StatelessWidget {
  const new({
    required this.rate,
    required this.attended,
    required this.total,
    super.key,
  });

  /// Null when no class was marked.
  final int? rate;
  final int attended;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ProfileCard(
      title: l10n.studentAttendance30Days,
      children: [
        if (rate case final rate?)
          _LabelValue(
            label: l10n.studentPercent(rate),
            value: l10n.sessionAttendanceSummary(attended, total),
            labelStyle: const TextStyle(
              color: AppColors.text,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          )
        else
          Text(l10n.studentNoAttendance, style: _strongStyle),
      ],
    );
  }
}

/// Each linked parent and their relation to the student.
class ParentCard extends StatelessWidget {
  const new({required this.guardians, super.key});

  final List<Guardian> guardians;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _ProfileCard(
      title: l10n.studentParent,
      children: [
        if (guardians.isEmpty) Text(l10n.studentNoParent, style: _strongStyle),
        for (final (i, g) in guardians.indexed) ...[
          if (i > 0) const SizedBox(height: 8),
          _LabelValue(
            label: bidiText(personName(g.parent.firstName, g.parent.lastName)),
            value: _relation(l10n, g.relation),
            labelStyle: _strongStyle,
          ),
        ],
      ],
    );
  }

  /// `Guardian.relation` is free text; the usual values are translated.
  static String _relation(AppLocalizations l10n, String? relation) =>
      switch (relation?.trim().toLowerCase()) {
        null => '',
        'father' => l10n.relationFather,
        'mother' => l10n.relationMother,
        'guardian' => l10n.relationGuardian,
        _ => bidiText(relation!),
      };
}
