import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/placeholder_view.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Stub: owners add classes here (owner tools, phase 2).
class NewSessionScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DetailAppBar(title: context.l10n.scheduleAddClass),
      body: PlaceholderView(
        icon: Icons.event_outlined,
        label: context.l10n.screenComingSoon,
      ),
    );
  }
}
