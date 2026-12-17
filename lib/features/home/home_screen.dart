import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Assalamu alaikum')),
      body: const PlaceholderView(
        icon: Icons.home_outlined,
        label: "Today's classes will appear here",
      ),
    );
  }
}
