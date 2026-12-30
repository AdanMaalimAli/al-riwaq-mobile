import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/router/app_router.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/async_body.dart';
import 'package:al_riwaq/core/widgets/detail_app_bar.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/section_heading.dart';
import 'package:al_riwaq/core/widgets/stat_tile.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/search/providers/search.dart';
import 'package:al_riwaq/features/students/ui/widgets/student_card.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Finds classes, students and sessions by name.
class SearchScreen extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Also keeps the query alive while the screen is open.
    ref.watch(searchQueryProvider);
    final query = ref.read(searchQueryProvider.notifier);
    return Scaffold(
      appBar: DetailAppBar(
        field: ValueListenableBuilder(
          valueListenable: _text,
          builder: (context, value, _) => TextField(
            key: const Key('search-field'),
            controller: _text,
            autofocus: true,
            onChanged: query.search,
            textInputAction: TextInputAction.search,
            // The API's limit for `q`.
            inputFormatters: [LengthLimitingTextInputFormatter(100)],
            decoration: InputDecoration(
              hintText: l10n.search,
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      key: const Key('search-clear'),
                      tooltip: l10n.studentsSearchClear,
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _text.clear();
                        query.clear();
                      },
                    ),
            ),
          ),
        ),
        actions: const [SizedBox(width: 12)],
      ),
      body: AsyncBody(
        value: ref.watch(searchResultsProvider),
        loadingLabel: l10n.searchLoading,
        onRetry: () => ref
          ..invalidate(searchSourceProvider)
          ..invalidate(searchResultsProvider),
        builder: (results) => switch (results) {
          null => const SizedBox.shrink(),
          SearchResults(isEmpty: true) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              EmptyState(icon: Icons.search_off, label: l10n.searchNoResults),
            ],
          ),
          final results => _Results(results: results),
        },
      ),
    );
  }
}

class _Results extends StatelessWidget {
  const new({required this.results});

  final SearchResults results;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final times = MarkazTimeFormat(timezone: results.timezone, locale: locale);
    final dates = MarkazDateFormat(locale);
    return ListView(
      key: const Key('search-results'),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        ..._section(l10n.searchClasses, [
          for (final c in results.classes)
            _Row(
              key: Key('search-class-${c.id}'),
              icon: Icons.menu_book_outlined,
              title: c.displayName,
              subtitle: l10n.studentCount(c.studentCount),
              onTap: () => context.push(AppRoutes.classGroup(c.id)),
            ),
        ]),
        ..._section(l10n.homeStatStudents, [
          for (final s in results.students)
            StudentCard(
              item: s,
              onTap: () => context.push(AppRoutes.studentProfile(s.student.id)),
            ),
        ]),
        ..._section(l10n.searchSessions, [
          for (final s in results.sessions)
            _Row(
              key: Key('search-session-${s.id}'),
              icon: Icons.calendar_today_outlined,
              title: s.classGroup.displayName,
              subtitle: l10n.join([
                dates.day(markazDate(s.startsAt, results.timezone)),
                times.range(s.startsAt, s.endsAt),
                if (s.topic case final topic? when topic.isNotEmpty)
                  bidiText(topic),
              ]),
              cancelled: s.status == ClassStatus.cancelled,
              onTap: () => context.push(AppRoutes.classDetail(s.id)),
            ),
        ]),
      ],
    );
  }

  static List<Widget> _section(String title, List<Widget> rows) => [
    if (rows.isNotEmpty) ...[
      const SizedBox(height: 8),
      SectionHeading(title),
      for (final row in rows) ...[row, const SizedBox(height: 10)],
    ],
  ];
}

class _Row extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.cancelled = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool cancelled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      leading: IconBadge(icon: icon, size: 40),
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.text,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
          if (cancelled) ...[
            const SizedBox(height: 6),
            StatusChip(
              label: context.l10n.sessionCancelled,
              style: StatusChipStyle.danger,
            ),
          ],
        ],
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    ),
  );
}
