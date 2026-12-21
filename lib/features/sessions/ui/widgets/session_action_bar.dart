import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/features/sessions/providers/session_detail_notifier.dart';
import 'package:al_riwaq/features/sessions/ui/widgets/elapsed_time.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// The sticky bottom of the class screen, by status: Start class, End class
/// with the elapsed time (and the meeting link), or Class ended with a
/// summary. Null when there is nothing to show (cancelled, or a class the
/// viewer can't start).
Widget? sessionActionBar({
  required SessionDetailState state,
  required MarkazTimeFormat timeFormat,
  required VoidCallback onStart,
  required VoidCallback onEnd,
  required ValueChanged<Uri> onOpenMeeting,
}) {
  final d = state.detail;
  final children = switch (d.status) {
    ClassStatus.scheduled when state.canStart => [
      _PrimaryButton(
        key: const Key('session-start'),
        label: (l10n) => l10n.sessionStart,
        pending: state.pending,
        onPressed: state.canStartNow ? onStart : null,
      ),
      if (!state.canStartNow && !state.pending)
        _Hint(
          key: const Key('session-start-hint'),
          text: (l10n) =>
              l10n.sessionStartOpensAt(timeFormat.time(state.startOpensAt)),
        ),
    ],
    ClassStatus.live => [
      ElapsedTime(
        key: const Key('session-elapsed'),
        since: d.startedAt ?? d.startsAt,
        builder: (context, elapsed) => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox.square(
              dimension: 8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              context.l10n.sessionElapsed(elapsed),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
      if (state.meetingUrl case final url?)
        Builder(
          builder: (context) => OutlinedButton.icon(
            key: const Key('session-meeting'),
            onPressed: () => onOpenMeeting(url),
            icon: const Icon(Icons.videocam_outlined),
            label: Text(context.l10n.sessionOpenMeeting),
          ),
        ),
      if (d.canManage)
        _PrimaryButton(
          key: const Key('session-end'),
          label: (l10n) => l10n.sessionEnd,
          pending: state.pending,
          onPressed: state.canEnd ? onEnd : null,
        ),
    ],
    ClassStatus.done => [
      _Hint(
        key: const Key('session-summary'),
        text: (l10n) => l10n.join([
          if ((d.startedAt, d.endedAt) case (final s?, final e?)) ...[
            timeFormat.range(s, e),
            l10n.durationMinutes(e.difference(s).inMinutes),
          ],
          if (state.attendance case final a?)
            if (a.taken)
              l10n.sessionAttendanceSummary(a.attended, a.total)
            else
              l10n.sessionAttendanceNotTaken,
        ]),
      ),
      Builder(
        builder: (context) => FilledButton.icon(
          key: const Key('session-ended'),
          onPressed: null,
          icon: const Icon(Icons.check),
          label: Text(context.l10n.sessionEnded),
        ),
      ),
    ],
    _ => const <Widget>[],
  };
  if (children.isEmpty) return null;

  return DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0) const SizedBox(height: 10),
              child,
            ],
          ],
        ),
      ),
    ),
  );
}

class _PrimaryButton extends StatelessWidget {
  const new({
    required this.label,
    required this.pending,
    required this.onPressed,
    super.key,
  });

  final String Function(AppLocalizations l10n) label;
  final bool pending;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: pending ? null : onPressed,
      child: pending
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(label(context.l10n)),
    );
  }
}

class _Hint extends StatelessWidget {
  const new({required this.text, super.key});

  final String Function(AppLocalizations l10n) text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text(context.l10n),
      textAlign: TextAlign.center,
      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
    );
  }
}
