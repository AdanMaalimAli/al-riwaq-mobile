import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:material_ui/material_ui.dart';

/// Opens a tall sheet with a search field over a list. [search] returns the
/// matches for the typed text; [tile] draws one and calls its callback when
/// picked. [leading] sits above the matches while nothing is typed.
Future<T?> showSearchSheet<T, I>(
  BuildContext context, {
  required String title,
  required String hint,
  required String noMatches,
  required List<I> Function(String query) search,
  required Widget Function(I item, ValueChanged<T> pick) tile,
  Widget Function(ValueChanged<T> pick)? leading,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  backgroundColor: AppColors.surface,
  builder: (context) {
    var query = '';
    void pick(T value) => Navigator.of(context).pop(value);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: FractionallySizedBox(
        heightFactor: 0.85,
        child: StatefulBuilder(
          builder: (context, setState) {
            final items = search(query);
            final top = query.trim().isEmpty ? leading : null;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        key: const Key('sheet-search'),
                        onChanged: (v) => setState(() => query = v),
                        decoration: InputDecoration(
                          hintText: hint,
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    children: [
                      ?top?.call(pick),
                      if (items.isEmpty)
                        EmptyState(icon: Icons.search_off, label: noMatches),
                      for (final item in items) tile(item, pick),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  },
);
