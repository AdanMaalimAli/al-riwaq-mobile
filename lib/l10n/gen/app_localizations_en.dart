// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-Riwaq';

  @override
  String get tabHome => 'Home';

  @override
  String get tabSchedule => 'Schedule';

  @override
  String get tabStudents => 'Students';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabMore => 'More';

  @override
  String get homeGreeting => 'Assalamu alaikum,';

  @override
  String get scheduleTitle => 'Schedule';

  @override
  String get scheduleToday => 'Today';

  @override
  String scheduleTodayDate(String date) {
    return 'Today · $date';
  }

  @override
  String get schedulePreviousWeek => 'Previous week';

  @override
  String get scheduleNextWeek => 'Next week';

  @override
  String get scheduleAddClass => 'Add class';

  @override
  String get scheduleNoClasses => 'No classes on this day';

  @override
  String get scheduleLoading => 'Loading schedule';

  @override
  String scheduleDayHasClasses(String date) {
    return '$date, has classes';
  }

  @override
  String scheduleClassCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString classes',
      one: '1 class',
      zero: 'No classes',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '${hoursString}h';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '${hoursString}h ${minutesString}m';
  }

  @override
  String sessionInMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'IN $minutesString MIN';
  }

  @override
  String sessionInHours(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'IN ${hoursString}H ${minutesString}M';
  }

  @override
  String get sessionNow => 'NOW';

  @override
  String get studentsTitle => 'My students';

  @override
  String get studentsEmpty => 'Students in your classes will appear here';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get chatsEmpty => 'Conversations will appear here';

  @override
  String get moreTitle => 'More';

  @override
  String get moreEmpty => 'Profile, library and settings';

  @override
  String get debugArabicSwitch => 'Arabic';

  @override
  String get errorNetwork => 'Can\'t reach Al-Riwaq. Check your connection.';

  @override
  String get errorUnauthorized => 'Your session has ended. Sign in again.';

  @override
  String get errorForbidden => 'You don\'t have access to this.';

  @override
  String get errorNotFound => 'This item no longer exists.';

  @override
  String get errorServer =>
      'The server couldn\'t complete this. Try again shortly.';

  @override
  String get errorUnexpected => 'Something went wrong.';

  @override
  String get errorRetry => 'Try again';

  @override
  String userTitleUstadh(String name) {
    return 'Ustadh $name';
  }

  @override
  String userTitleUstadha(String name) {
    return 'Ustadha $name';
  }

  @override
  String userTitleSheikh(String name) {
    return 'Sheikh $name';
  }

  @override
  String userTitleShaykha(String name) {
    return 'Shaykha $name';
  }

  @override
  String get homeNotifications => 'Notifications';

  @override
  String homeNextClassInMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'NEXT CLASS · IN $minutesString MIN';
  }

  @override
  String homeNextClassInHours(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return 'NEXT CLASS · IN $hoursString H $minutesString MIN';
  }

  @override
  String get homeNextClassNow => 'NEXT CLASS · NOW';

  @override
  String get homeLiveNow => 'LIVE NOW';

  @override
  String get classModeOnline => 'Online';

  @override
  String get classModeInPerson => 'In person';

  @override
  String studentCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString students',
      one: '1 student',
      zero: 'No students',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '$minutesString min';
  }

  @override
  String get homeStartClass => 'Start class';

  @override
  String get homeOpenClass => 'Open class';

  @override
  String get homeAttendance => 'Attendance';

  @override
  String get homeStatClassesToday => 'Classes today';

  @override
  String get homeStatStudents => 'Students';

  @override
  String get homeStatToAssess => 'To assess';

  @override
  String get homeTodaySchedule => 'Today\'s schedule';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNoClassesToday => 'No classes today';

  @override
  String get homeQuickActions => 'Quick actions';

  @override
  String get homeLoading => 'Loading';

  @override
  String get sessionDone => 'Done';

  @override
  String get sessionNext => 'Next';

  @override
  String get sessionLater => 'Later';

  @override
  String get sessionLive => 'Live';

  @override
  String get sessionCancelled => 'Cancelled';

  @override
  String get sessionNotStarted => 'Not started';

  @override
  String get quickAttendance => 'Attendance';

  @override
  String get quickParents => 'Parents';

  @override
  String get classDetailTitle => 'Class';

  @override
  String get attendanceTitle => 'Attendance';

  @override
  String get screenComingSoon => 'This screen is coming soon';

  @override
  String get sessionScheduled => 'Scheduled';

  @override
  String sessionCoveringFor(String name) {
    return 'You\'re covering for $name';
  }

  @override
  String sessionCoveredBy(String name) {
    return '$name is covering this class';
  }

  @override
  String sessionCoverOther(String substitute, String tutor) {
    return '$substitute is covering for $tutor';
  }

  @override
  String sessionCancelledReason(String reason) {
    return 'Cancelled: $reason';
  }

  @override
  String get sessionCancelledNoReason => 'This class was cancelled.';

  @override
  String get sessionLessonPlan => 'Lesson plan';

  @override
  String get sessionNoLesson => 'No lesson linked';

  @override
  String get libraryPdf => 'PDF';

  @override
  String get libraryAudio => 'Audio';

  @override
  String get libraryVideo => 'Video';

  @override
  String get libraryImage => 'Image';

  @override
  String get libraryLink => 'Link';

  @override
  String get sessionStudents => 'Students';

  @override
  String get sessionNewAssessment => 'New assessment';

  @override
  String get sessionWhiteboard => 'Whiteboard';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get sessionStart => 'Start class';

  @override
  String get sessionEnd => 'End class';

  @override
  String get sessionEnded => 'Class ended';

  @override
  String sessionStartOpensAt(String time) {
    return 'You can start from $time';
  }

  @override
  String sessionElapsed(String time) {
    return 'Live · $time';
  }

  @override
  String get sessionOpenMeeting => 'Open meeting link';

  @override
  String get sessionOpenLinkFailed => 'Couldn\'t open the link.';

  @override
  String get sessionEndConfirmTitle => 'End class?';

  @override
  String get sessionEndConfirmBody =>
      'The class will be marked as ended for everyone.';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get sessionStartFailed => 'Couldn\'t start the class.';

  @override
  String get sessionEndFailed => 'Couldn\'t end the class.';

  @override
  String sessionAttendanceSummary(int attended, int total) {
    final intl.NumberFormat attendedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attendedString = attendedNumberFormat.format(attended);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$attendedString of $totalString attended';
  }

  @override
  String get sessionAttendanceNotTaken => 'Attendance not taken';

  @override
  String get sessionLoading => 'Loading class';

  @override
  String get newAssessmentTitle => 'New assessment';

  @override
  String get attendanceLoading => 'Loading attendance';

  @override
  String get attendancePresent => 'Present';

  @override
  String get attendanceAbsent => 'Absent';

  @override
  String get attendanceLate => 'Late';

  @override
  String attendanceCountPresent(int count) {
    return 'Present $count';
  }

  @override
  String attendanceCountAbsent(int count) {
    return 'Absent $count';
  }

  @override
  String attendanceCountLate(int count) {
    return 'Late $count';
  }

  @override
  String attendanceCountNotMarked(int count) {
    return 'Not marked $count';
  }

  @override
  String attendanceCountExcused(int count) {
    return 'Excused $count';
  }

  @override
  String get attendanceToggleP => 'P';

  @override
  String get attendanceToggleA => 'A';

  @override
  String get attendanceToggleL => 'L';

  @override
  String get attendanceMarkAllPresent => 'Mark all present';

  @override
  String get attendanceSearchHint => 'Search students';

  @override
  String get attendanceNoMatches => 'No students match';

  @override
  String get attendanceNoStudents => 'No students in this class';

  @override
  String get attendanceSave => 'Save attendance';

  @override
  String get attendanceSaved => 'Saved';

  @override
  String get attendanceSavedOffline => 'Saved offline, will sync';

  @override
  String get attendanceSaveFailed => 'Couldn\'t save attendance.';

  @override
  String get attendanceReadOnlyCancelled =>
      'This class was cancelled, so attendance can\'t be marked.';

  @override
  String get attendanceReadOnlyNotYours =>
      'View only: the tutor teaching this class or an owner marks attendance.';

  @override
  String attendanceReadOnlyWindow(int days) {
    return 'View only: attendance can be changed up to $days days after the class.';
  }

  @override
  String attendanceNoteTitle(String name) {
    return 'Note for $name';
  }

  @override
  String get attendanceNoteHint => 'e.g. Joined 10 minutes late';

  @override
  String get attendanceNoteSave => 'Save note';

  @override
  String get attendanceNoteClear => 'Clear';

  @override
  String get attendanceNoteNeedsMark =>
      'Mark the student first, then add a note.';

  @override
  String get attendanceAddNote => 'add a note';

  @override
  String get attendanceDiscardTitle => 'Discard changes?';

  @override
  String get attendanceDiscardBody =>
      'Your attendance changes haven\'t been saved.';

  @override
  String get attendanceKeepEditing => 'Keep editing';

  @override
  String get attendanceDiscard => 'Discard';
}
