import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Stub until build step 8 (new assessment).
class NewAssessmentScreen extends StatelessWidget {
  const new({this.sessionId, super.key});

  /// The class it's for, when opened from one.
  final String? sessionId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.newAssessmentTitle)),
      body: PlaceholderView(
        icon: Icons.grading_outlined,
        label: context.l10n.screenComingSoon,
      ),
    );
  }
}
