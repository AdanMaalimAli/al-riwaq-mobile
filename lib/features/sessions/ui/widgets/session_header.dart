import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/status_chip.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/sessions/providers/session_detail_notifier.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Status, "Course · Group", date and time, mode, and the cover or
/// cancellation notice when they apply.
class SessionHeader extends StatelessWidget {
  const new({
    required this.state,
    required this.timeFormat,
    required this.dateFormat,
    super.key,
  });

  final SessionDetailState state;
  final MarkazTimeFormat timeFormat;
  final MarkazDateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = state.detail;
    final (chipLabel, chipStyle) = switch (d.status) {
      ClassStatus.scheduled => (
        l10n.sessionScheduled,
        StatusChipStyle.outlined,
      ),
      ClassStatus.live => (l10n.sessionLive, StatusChipStyle.success),
      ClassStatus.done => (l10n.sessionDone, StatusChipStyle.neutral),
      ClassStatus.cancelled => (l10n.sessionCancelled, StatusChipStyle.danger),
    };
    final date = dateFormat.day(markazDate(d.startsAt, state.timezone));
    final mode = switch (d.mode) {
      ClassMode.online => l10n.classModeOnline,
      ClassMode.inPerson => l10n.classModeInPerson,
    };
    final place = d.mode == ClassMode.inPerson ? d.location : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip(
            key: const Key('session-status'),
            label: chipLabel,
            style: chipStyle,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          d.classGroup.displayName,
          key: const Key('session-title'),
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        _InfoRow(
          icon: Icons.calendar_today_outlined,
          text: l10n.join([date, timeFormat.range(d.startsAt, d.endsAt)]),
        ),
        const SizedBox(height: 6),
        _InfoRow(
          icon: d.mode == ClassMode.online
              ? Icons.videocam_outlined
              : Icons.place_outlined,
          text: place == null ? mode : l10n.join([mode, bidiText(place)]),
        ),
        if (state.cover case final cover?) ...[
          const SizedBox(height: 14),
          _Notice(
            key: const Key('session-cover'),
            icon: Icons.swap_horiz,
            text: switch (cover.viewer) {
              CoverViewer.substitute => l10n.sessionCoveringFor(
                bidiText(cover.classTutorName),
              ),
              CoverViewer.classTutor => l10n.sessionCoveredBy(
                bidiText(cover.substituteName),
              ),
              CoverViewer.other => l10n.sessionCoverOther(
                bidiText(cover.substituteName),
                bidiText(cover.classTutorName),
              ),
            },
            background: AppColors.goldTint,
            foreground: AppColors.goldDark,
          ),
        ],
        if (d.status == ClassStatus.cancelled) ...[
          const SizedBox(height: 14),
          _Notice(
            key: const Key('session-cancel-reason'),
            icon: Icons.event_busy_outlined,
            text: switch (d.cancelReason) {
              final reason? when reason.trim().isNotEmpty =>
                l10n.sessionCancelledReason(bidiText(reason)),
              _ => l10n.sessionCancelledNoReason,
            },
            background: AppColors.dangerBg,
            foreground: AppColors.dangerText,
          ),
        ],
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const new({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}

class _Notice extends StatelessWidget {
  const new({
    required this.icon,
    required this.text,
    required this.background,
    required this.foreground,
    super.key,
  });

  final IconData icon;
  final String text;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: foreground,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
