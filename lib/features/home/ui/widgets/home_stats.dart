import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Three tiles: classes today, students, to assess.
class HomeStats extends StatelessWidget {
  const new({
    required this.classesToday,
    required this.students,
    required this.toAssess,
    super.key,
  });

  final int classesToday;
  final int students;
  final int toAssess;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StatRow(
      children: [
        StatTile(
          icon: Icons.calendar_today_outlined,
          value: classesToday,
          label: l10n.homeStatClassesToday,
        ),
        StatTile(
          icon: Icons.people_outline,
          value: students,
          label: l10n.homeStatStudents,
        ),
        StatTile(
          icon: Icons.grading_outlined,
          value: toAssess,
          label: l10n.homeStatToAssess,
          highlighted: toAssess > 0,
        ),
      ],
    );
  }
}
