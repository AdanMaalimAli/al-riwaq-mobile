import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

class ScheduleScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.scheduleTitle)),
      body: PlaceholderView(
        icon: Icons.calendar_today_outlined,
        label: context.l10n.scheduleEmpty,
      ),
    );
  }
}
