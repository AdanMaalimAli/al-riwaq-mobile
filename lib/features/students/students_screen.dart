import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

class StudentsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My students')),
      body: const PlaceholderView(
        icon: Icons.people_outline,
        label: 'Students in your classes will appear here',
      ),
    );
  }
}
