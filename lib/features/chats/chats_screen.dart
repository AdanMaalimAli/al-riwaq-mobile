import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:material_ui/material_ui.dart';

class ChatsScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chats')),
      body: const PlaceholderView(
        icon: Icons.chat_bubble_outline,
        label: 'Conversations will appear here',
      ),
    );
  }
}
