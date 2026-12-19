import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Stub until build step 5 (class detail, start/end class).
class ClassDetailScreen extends StatelessWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.classDetailTitle)),
      body: PlaceholderView(
        icon: Icons.class_outlined,
        label: context.l10n.screenComingSoon,
      ),
    );
  }
}
