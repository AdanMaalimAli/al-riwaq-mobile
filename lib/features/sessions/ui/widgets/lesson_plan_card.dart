import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The session's topic, then its lesson notes and material, or "No lesson
/// linked".
class LessonPlanCard extends StatelessWidget {
  const new({required this.topic, required this.lesson, super.key});

  final String? topic;
  final LessonDetail? lesson;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lesson = this.lesson;
    final notes = lesson?.content;
    final material = lesson?.libraryItem;
    return Card(
      key: const Key('session-lesson'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.sessionLessonPlan,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (topic case final topic?) ...[
              const SizedBox(height: 6),
              Text(
                bidiText(topic),
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 6),
            if (lesson == null)
              Text(
                l10n.sessionNoLesson,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
              )
            else ...[
              if (notes != null && notes.trim().isNotEmpty)
                Text(
                  bidiText(notes),
                  style: const TextStyle(color: AppColors.text, fontSize: 14),
                ),
              if (material != null) ...[
                const SizedBox(height: 12),
                _Material(item: material),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _Material extends StatelessWidget {
  const new({required this.item});

  final LibraryItemSummary item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (icon, type) = switch (item.type) {
      LibraryItemType.pdf => (Icons.picture_as_pdf_outlined, l10n.libraryPdf),
      LibraryItemType.audio => (Icons.headphones_outlined, l10n.libraryAudio),
      LibraryItemType.video => (Icons.movie_outlined, l10n.libraryVideo),
      LibraryItemType.image => (Icons.image_outlined, l10n.libraryImage),
      LibraryItemType.link => (Icons.link, l10n.libraryLink),
    };
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.emerald),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              bidiText(item.title),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            type,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
