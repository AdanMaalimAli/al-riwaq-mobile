import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:material_ui/material_ui.dart';

/// A label above an input (a label inside one is cut off when long).
class LabeledField extends StatelessWidget {
  const new({required this.label, required this.child, super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: SectionHeading(label)),
        Semantics(label: label, child: child),
      ],
    ),
  );
}
