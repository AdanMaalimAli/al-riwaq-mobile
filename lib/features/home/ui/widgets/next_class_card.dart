import 'package:al_riwaq/core/api/api_models.dart';
import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Emerald card for the live or next class, with Start class / Attendance.
class NextClassCard extends StatelessWidget {
  const new({
    required this.session,
    required this.isLive,
    required this.minutesUntil,
    required this.timeFormat,
    required this.onStart,
    required this.onAttendance,
    super.key,
  });

  final ClassSession session;
  final bool isLive;

  /// Minutes until it starts; ignored when [isLive].
  final int? minutesUntil;
  final MarkazTimeFormat timeFormat;
  final VoidCallback onStart;
  final VoidCallback onAttendance;

  String _label(AppLocalizations l10n) {
    if (isLive) return l10n.homeLiveNow;
    final minutes = minutesUntil ?? 0;
    if (minutes <= 0) return l10n.homeNextClassNow;
    if (minutes < 60) return l10n.homeNextClassInMinutes(minutes);
    return l10n.homeNextClassInHours(minutes ~/ 60, minutes % 60);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final details = l10n.join([
      timeFormat.range(session.startsAt, session.endsAt),
      l10n.studentCount(session.classGroup.studentCount),
      if (session.topic case final topic? when topic.isNotEmpty)
        bidiText(topic),
    ]);

    return Container(
      key: const Key('home-next-class'),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.emerald,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _label(l10n),
                  style: const TextStyle(
                    color: AppColors.goldLight,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              _ModePill(mode: session.mode),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            session.classGroup.displayName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            details,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: onStart,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.deepGreen,
                  ),
                  child: Text(
                    isLive ? l10n.homeOpenClass : l10n.homeStartClass,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: onAttendance,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                  ),
                  child: Text(l10n.homeAttendance),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ModePill extends StatelessWidget {
  const new({required this.mode});

  final ClassMode mode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.emeraldLight,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        switch (mode) {
          ClassMode.online => l10n.classModeOnline,
          ClassMode.inPerson => l10n.classModeInPerson,
        },
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
