import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/empty_state.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/skeleton.dart';
import 'package:al_riwaq/features/attendance/domain/attendance_rules.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_notifier.dart';
import 'package:al_riwaq/features/attendance/providers/attendance_sync.dart';
import 'package:al_riwaq/features/attendance/ui/widgets/attendance_student_row.dart';
import 'package:al_riwaq/features/attendance/ui/widgets/attendance_summary_chips.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Marks a session's attendance: P / A / L per student, a note on
/// long-press, and one save for all of it.
class AttendanceScreen extends ConsumerStatefulWidget {
  const new({required this.sessionId, super.key});

  final String sessionId;

  @override
  ConsumerState<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends ConsumerState<AttendanceScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = attendanceProvider(widget.sessionId);
    final attendance = ref.watch(provider);
    final queued = ref.watch(attendanceSyncProvider).contains(widget.sessionId);
    final data = attendance.hasError ? null : attendance.value;
    final dirty = data?.dirty ?? false;

    return PopScope(
      canPop: !dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _confirmDiscard(context) && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.attendanceTitle)),
        body: attendance.when(
          data: (state) => Column(
            children: [
              if (queued) const _OfflineBanner(),
              Expanded(child: _content(context, state)),
            ],
          ),
          loading: () => Semantics(
            label: l10n.attendanceLoading,
            child: const _AttendanceSkeleton(),
          ),
          error: (error, _) => ErrorRetryView(
            error: error,
            onRetry: () => ref.invalidate(provider),
          ),
        ),
        bottomNavigationBar: data != null && data.canEdit
            ? _SaveBar(state: data, onSave: () => _save(context))
            : null,
      ),
    );
  }

  Widget _content(BuildContext context, AttendanceState state) {
    final l10n = context.l10n;
    final notifier = ref.read(attendanceProvider(widget.sessionId).notifier);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = MarkazDateFormat(locale)
        .day(markazDate(state.detail.startsAt, state.timezone));
    final query = _query.trim().toLowerCase();
    final rows = query.isEmpty
        ? state.rows
        : state.rows
              .where((r) => r.name.toLowerCase().contains(query))
              .toList();

    return ListView(
      key: const Key('attendance-content'),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          l10n.join([state.detail.classGroup.displayName, date]),
          key: const Key('attendance-subtitle'),
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        AttendanceSummaryChips(summary: state.summary),
        if (state.readOnly case final reason?) ...[
          const SizedBox(height: 12),
          _ReadOnlyNotice(reason: reason),
        ],
        if (state.canEdit && state.rows.isNotEmpty) ...[
          const SizedBox(height: 4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('attendance-mark-all'),
              onPressed: state.saving ? null : notifier.markAllPresent,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.emerald,
                minimumSize: const Size(44, 44),
              ),
              icon: const Icon(Icons.done_all),
              label: Text(l10n.attendanceMarkAllPresent),
            ),
          ),
        ] else
          const SizedBox(height: 12),
        if (state.showSearch) ...[
          TextField(
            key: const Key('attendance-search'),
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: l10n.attendanceSearchHint,
              prefixIcon: const Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 12),
        ],
        if (state.rows.isEmpty)
          EmptyState(
            icon: Icons.group_outlined,
            label: l10n.attendanceNoStudents,
          )
        else if (rows.isEmpty)
          EmptyState(icon: Icons.search_off, label: l10n.attendanceNoMatches)
        else
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final (i, row) in rows.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  AttendanceStudentRow(
                    row: row,
                    enabled: state.canEdit && !state.saving,
                    onMark: (status) => notifier.mark(row.studentId, status),
                    onLongPress: () => _editNote(context, row),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _save(BuildContext context) async {
    final l10n = context.l10n;
    final result = await ref
        .read(attendanceProvider(widget.sessionId).notifier)
        .save();
    if (result case AttendanceSaveFailed(:final failure) when context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.join([
                l10n.attendanceSaveFailed,
                failureMessage(l10n, failure),
              ], separator: ' '),
            ),
          ),
        );
    }
  }

  Future<void> _editNote(BuildContext context, AttendanceRow row) async {
    final l10n = context.l10n;
    if (row.status == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.attendanceNoteNeedsMark)));
      return;
    }
    final note = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      builder: (context) => _NoteSheet(row: row),
    );
    if (note != null) {
      ref
          .read(attendanceProvider(widget.sessionId).notifier)
          .setNote(row.studentId, note);
    }
  }

  static Future<bool> _confirmDiscard(BuildContext context) async {
    final l10n = context.l10n;
    final discard = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.attendanceDiscardTitle),
        content: Text(l10n.attendanceDiscardBody),
        actions: [
          TextButton(
            key: const Key('attendance-keep-editing'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.attendanceKeepEditing),
          ),
          FilledButton(
            key: const Key('attendance-discard'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(64, 48),
              backgroundColor: AppColors.danger,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.attendanceDiscard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }
}

/// "Save attendance": enabled when something changed; "Saved" after a save.
class _SaveBar extends StatelessWidget {
  const new({required this.state, required this.onSave});

  final AttendanceState state;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saved = state.savedNow && !state.dirty;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: FilledButton(
            key: const Key('attendance-save'),
            onPressed: state.dirty && !state.saving ? onSave : null,
            child: state.saving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : saved
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check, size: 20),
                      const SizedBox(width: 8),
                      Flexible(child: Text(l10n.attendanceSaved)),
                    ],
                  )
                : Text(l10n.attendanceSave),
          ),
        ),
      ),
    );
  }
}

class _OfflineBanner extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const Key('attendance-offline'),
      width: double.infinity,
      color: AppColors.goldTint,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          const Icon(Icons.cloud_off_outlined, color: AppColors.goldDark),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.attendanceSavedOffline,
              style: const TextStyle(
                color: AppColors.goldDark,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadOnlyNotice extends StatelessWidget {
  const new({required this.reason});

  final AttendanceReadOnly reason;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      key: const Key('attendance-read-only'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.neutralBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lock_outline, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              switch (reason) {
                AttendanceReadOnly.cancelled =>
                  l10n.attendanceReadOnlyCancelled,
                AttendanceReadOnly.notYours => l10n.attendanceReadOnlyNotYours,
                AttendanceReadOnly.windowClosed =>
                  l10n.attendanceReadOnlyWindow(attendanceEditWindow.inDays),
              },
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Edits one student's note. Pops the new note ("" clears it), or null.
class _NoteSheet extends StatefulWidget {
  const new({required this.row});

  final AttendanceRow row;

  @override
  State<_NoteSheet> createState() => _NoteSheetState();
}

class _NoteSheetState extends State<_NoteSheet> {
  late final _controller = TextEditingController(text: widget.row.note);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.attendanceNoteTitle(bidiText(widget.row.name)),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              key: const Key('attendance-note-field'),
              controller: _controller,
              autofocus: true,
              maxLength: 500,
              minLines: 2,
              maxLines: 5,
              decoration: InputDecoration(hintText: l10n.attendanceNoteHint),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                if (widget.row.note != null) ...[
                  Expanded(
                    child: OutlinedButton(
                      key: const Key('attendance-note-clear'),
                      onPressed: () => Navigator.of(context).pop(''),
                      child: Text(l10n.attendanceNoteClear),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                Expanded(
                  child: FilledButton(
                    key: const Key('attendance-note-save'),
                    onPressed: () =>
                        Navigator.of(context).pop(_controller.text),
                    child: Text(l10n.attendanceNoteSave),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AttendanceSkeleton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: const Key('attendance-skeleton'),
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        const SkeletonBox(width: 220, height: 14),
        const SizedBox(height: 16),
        const Row(
          children: [
            SkeletonBox(width: 90, height: 30, radius: 15),
            SizedBox(width: 8),
            SkeletonBox(width: 90, height: 30, radius: 15),
            SizedBox(width: 8),
            SkeletonBox(width: 70, height: 30, radius: 15),
          ],
        ),
        const SizedBox(height: 24),
        for (var i = 0; i < 6; i++) ...const [
          SkeletonBox(height: 60, radius: 14),
          SizedBox(height: 8),
        ],
      ],
    );
  }
}
