import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

class MoreScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('More')),
      body: const PlaceholderView(
        icon: Icons.menu,
        label: 'Profile, library and settings',
      ),
    );
  }
}
