import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:al_riwaq/features/more/ui/widgets/menu_card.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Common questions, and the way to the support form.
class HelpScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final faq = [
      (l10n.helpQ1, l10n.helpA1),
      (l10n.helpQ2, l10n.helpA2),
      (l10n.helpQ3, l10n.helpA3),
      (l10n.helpQ4, l10n.helpA4),
      (l10n.helpQ5, l10n.helpA5),
    ];
    return Scaffold(
      appBar: AppBar(title: WrappingTitle(l10n.moreHelp)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          SectionHeading(l10n.helpFaq),
          MenuCard(
            children: [
              for (final (i, (question, answer)) in faq.indexed)
                ExpansionTile(
                  key: Key('faq-${i + 1}'),
                  shape: const Border(),
                  title: Text(
                    question,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  expandedAlignment: AlignmentDirectional.centerStart.resolve(
                    Directionality.of(context),
                  ),
                  children: [
                    Text(
                      answer,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 20),
          FilledButton(
            key: const Key('help-contact'),
            onPressed: () => context.push(AppRoutes.contactSupport),
            child: Text(l10n.helpContact),
          ),
        ],
      ),
    );
  }
}
