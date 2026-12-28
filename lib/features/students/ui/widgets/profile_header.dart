import 'package:al_riwaq/core/theme/app_colors.dart';
import 'package:al_riwaq/core/time/markaz_time.dart';
import 'package:al_riwaq/core/time/time_format.dart';
import 'package:al_riwaq/core/widgets/initials_avatar.dart';
import 'package:al_riwaq/features/classes/domain/class_group_name.dart';
import 'package:al_riwaq/features/students/domain/student_list_item.dart';
import 'package:al_riwaq/features/students/providers/student_profile_notifier.dart';
import 'package:al_riwaq/l10n/bidi.dart';
import 'package:al_riwaq/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Initials, name, each class with its joined month, and the parent buttons.
class ProfileHeader extends StatelessWidget {
  const new({
    required this.state,
    required this.onMessage,
    required this.onCall,
    super.key,
  });

  final StudentProfileState state;

  /// Null hides the button (no parent linked).
  final VoidCallback? onMessage;

  /// Null hides the button (no parent with a phone number).
  final VoidCallback? onCall;

  static final _buttonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(
      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final student = state.student;
    final dates = MarkazDateFormat(
      Localizations.localeOf(context).toLanguageTag(),
    );
    return Column(
      children: [
        Row(
          children: [
            InitialsAvatar(
              firstName: student.firstName,
              lastName: student.lastName,
              size: 64,
              onDark: true,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bidiText(personName(student.firstName, student.lastName)),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  for (final e in student.enrollments) ...[
                    const SizedBox(height: 4),
                    Text(
                      l10n.join([
                        e.classGroup.displayName,
                        l10n.studentJoined(
                          dates.shortMonth(
                            markazDate(e.enrolledAt, state.timezone),
                          ),
                        ),
                      ]),
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (onMessage != null || onCall != null) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              if (onMessage != null)
                Expanded(
                  child: FilledButton.icon(
                    key: const Key('student-message-parent'),
                    onPressed: onMessage,
                    style: _buttonStyle.copyWith(
                      backgroundColor: WidgetStateProperty.all(AppColors.gold),
                      foregroundColor: WidgetStateProperty.all(
                        AppColors.deepGreen,
                      ),
                    ),
                    icon: const Icon(Icons.chat_bubble_outline, size: 18),
                    label: Text(
                      l10n.studentMessageParent,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              if (onMessage != null && onCall != null)
                const SizedBox(width: 12),
              if (onCall != null)
                Expanded(
                  child: OutlinedButton.icon(
                    key: const Key('student-call-parent'),
                    onPressed: onCall,
                    style: _buttonStyle.copyWith(
                      foregroundColor: WidgetStateProperty.all(Colors.white),
                      side: WidgetStateProperty.all(
                        const BorderSide(color: Colors.white54),
                      ),
                    ),
                    icon: const Icon(Icons.call_outlined, size: 18),
                    label: Text(
                      l10n.studentCallParent,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
