import 'package:al_riwaq/core/data/result.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/widgets/error_note.dart';
import 'package:al_riwaq/core/widgets/error_retry_view.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/features/people/providers/people.dart';
import 'package:al_riwaq/features/people/ui/child_picker.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The parent's children, to link and unlink.
Future<void> showParentSheet(BuildContext context, String parentId) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      backgroundColor: AppColors.surface,
      builder: (_) => _ParentSheet(parentId),
    );

class _ParentSheet extends ConsumerStatefulWidget {
  const new(this.parentId);

  final String parentId;

  @override
  ConsumerState<_ParentSheet> createState() => _ParentSheetState();
}

class _ParentSheetState extends ConsumerState<_ParentSheet> {
  bool _busy = false;
  Failure? _failure;

  Future<void> _change(
    Future<Failure?> Function(ParentsNotifier parents) send,
  ) async {
    setState(() {
      _busy = true;
      _failure = null;
    });
    final failure = await send(ref.read(parentsProvider.notifier));
    if (!mounted) return;
    setState(() {
      _busy = false;
      _failure = failure;
    });
  }

  Future<void> _unlink(String guardianId, String child) async {
    final l10n = context.l10n;
    final unlink = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.parentUnlinkTitle(bidiText(child))),
        content: Text(l10n.parentUnlinkBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            key: const Key('unlink-confirm'),
            style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.parentUnlink),
          ),
        ],
      ),
    );
    if (unlink != true || !mounted) return;
    await _change((parents) => parents.unlink(guardianId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parent = ref
        .watch(parentsProvider)
        .value
        ?.where((p) => p.id == widget.parentId)
        .firstOrNull;
    if (parent == null) return const SizedBox(height: 120);
    return SafeArea(
      child: SingleChildScrollView(
        key: const Key('parent-sheet'),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              bidiText(personName(parent.firstName, parent.lastName)),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              [parent.email, ?parent.phone].join('\n'),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 12),
            if (parent.childLinks.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(l10n.parentNoChildren),
              ),
            for (final link in parent.childLinks)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: InitialsAvatar(
                  firstName: link.student.firstName,
                  lastName: link.student.lastName,
                  size: 40,
                ),
                title: Text(
                  bidiText(
                    personName(link.student.firstName, link.student.lastName),
                  ),
                ),
                trailing: IconButton(
                  key: Key('unlink-${link.studentId}'),
                  tooltip: l10n.parentUnlink,
                  icon: const Icon(Icons.link_off),
                  onPressed: _busy
                      ? null
                      : () => _unlink(
                          link.id,
                          personName(
                            link.student.firstName,
                            link.student.lastName,
                          ),
                        ),
                ),
              ),
            const SizedBox(height: 12),
            if (_failure case final failure?)
              ErrorNote(failureMessage(l10n, failure)),
            ChildPicker(
              key: const Key('parent-link'),
              placeholder: l10n.parentLink,
              enabled: !_busy,
              exclude: {for (final link in parent.childLinks) link.studentId},
              onPicked: (s) => _change(
                (parents) => parents.link(parentId: parent.id, studentId: s.id),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
