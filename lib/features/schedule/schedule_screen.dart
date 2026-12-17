import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

class ScheduleScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Schedule')),
      body: const PlaceholderView(
        icon: Icons.calendar_today_outlined,
        label: 'Your timetable will appear here',
      ),
    );
  }
}
