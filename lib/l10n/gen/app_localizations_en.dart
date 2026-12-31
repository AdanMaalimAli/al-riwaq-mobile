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
  String homeGreeting(String name) {
    return 'Assalamu alaikum, $name';
  }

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
  String get actionBack => 'Back';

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

  @override
  String get studentsLoading => 'Loading students';

  @override
  String get studentsSearchHint => 'Search by name';

  @override
  String get studentsSearchClear => 'Clear search';

  @override
  String get studentsNoMatches => 'No students match';

  @override
  String get studentsFilterAll => 'All';

  @override
  String get studentsLoadMoreFailed => 'Couldn\'t load more students.';

  @override
  String studentJuz(int juz) {
    return 'Juz $juz';
  }

  @override
  String studentPercent(int percent) {
    return '$percent%';
  }

  @override
  String studentPercentComplete(int percent) {
    return '$percent% complete';
  }

  @override
  String get studentNoProgress => 'No progress yet';

  @override
  String get studentProfileTitle => 'Student';

  @override
  String get studentProfileLoading => 'Loading student';

  @override
  String studentJoined(String month) {
    return 'Joined $month';
  }

  @override
  String get studentMessageParent => 'Message parent';

  @override
  String get studentCallParent => 'Call parent';

  @override
  String get studentCallFailed => 'Couldn\'t open the phone app.';

  @override
  String get studentProgress => 'Progress';

  @override
  String get studentCurrentPosition => 'Current position';

  @override
  String studentSurahAyah(String surah, int ayah) {
    return '$surah, ayah $ayah';
  }

  @override
  String get studentJuzCompleted => 'Juz completed';

  @override
  String get studentAttendance30Days => 'Attendance, last 30 days';

  @override
  String get studentNoAttendance => 'No attendance in the last 30 days';

  @override
  String get studentRecentAssessments => 'Recent assessments';

  @override
  String get studentAssessmentsTitle => 'Assessments';

  @override
  String get studentNoAssessments => 'No assessments yet';

  @override
  String get studentParent => 'Parent';

  @override
  String get studentNoParent => 'No parent linked';

  @override
  String get relationFather => 'Father';

  @override
  String get relationMother => 'Mother';

  @override
  String get relationGuardian => 'Guardian';

  @override
  String get gradeExcellent => 'Excellent';

  @override
  String get gradeGood => 'Good';

  @override
  String get gradeNeedsWork => 'Needs work';

  @override
  String get assessmentRecitation => 'Recitation';

  @override
  String get assessmentMemorisation => 'Memorisation';

  @override
  String get assessmentWritten => 'Written';

  @override
  String get assessmentOral => 'Oral';

  @override
  String get quickAssess => 'Assess';

  @override
  String get assessmentTitle => 'Assessment';

  @override
  String get assessmentEditTitle => 'Edit assessment';

  @override
  String get assessmentLoading => 'Loading assessment';

  @override
  String get assessmentStudent => 'Student';

  @override
  String get assessmentChooseStudent => 'Choose a student';

  @override
  String get assessmentType => 'Type';

  @override
  String get assessmentPassage => 'Surah and ayah';

  @override
  String get assessmentChooseSurah => 'Choose a surah';

  @override
  String get assessmentSearchSurah => 'Search by name or number';

  @override
  String get assessmentNoSurah => 'No surah';

  @override
  String get assessmentNoSurahMatches => 'No surahs match';

  @override
  String get assessmentAyahFrom => 'From ayah';

  @override
  String get assessmentAyahTo => 'To ayah';

  @override
  String assessmentAyahRange(int count) {
    return 'Enter 1 to $count';
  }

  @override
  String get assessmentAyahNeedsFrom => 'Enter the first ayah';

  @override
  String get assessmentAyahOrder => 'Must not be before the first ayah';

  @override
  String get assessmentCriteria => 'Ratings, 1 to 5';

  @override
  String get criterionTajweed => 'Tajweed';

  @override
  String get criterionMakharij => 'Makharij';

  @override
  String get criterionFluency => 'Fluency';

  @override
  String get criterionAccuracy => 'Memorisation accuracy';

  @override
  String criterionRating(String criterion, int score) {
    return '$criterion, $score of 5';
  }

  @override
  String get assessmentGrade => 'Overall grade';

  @override
  String get assessmentNotes => 'Notes';

  @override
  String get assessmentShare => 'Share with parent';

  @override
  String get assessmentSave => 'Save assessment';

  @override
  String get assessmentSaveFailed => 'Couldn\'t save the assessment.';

  @override
  String get assessmentReadOnly =>
      'View only: the student\'s class tutor or an owner can edit this.';

  @override
  String get assessmentDiscardBody => 'This assessment hasn\'t been saved.';

  @override
  String get hifzTool => 'Hifz';

  @override
  String get hifzLog => 'Hifz log';

  @override
  String get hifzNothingToday => 'Nothing recorded today';

  @override
  String get hifzAdd => 'Add Hifz entry';

  @override
  String hifzAddFor(String name) {
    return 'Add Hifz entry for $name';
  }

  @override
  String get hifzEditTitle => 'Edit Hifz entry';

  @override
  String get hifzLoading => 'Loading Hifz log';

  @override
  String get hifzNew => 'New (sabaq)';

  @override
  String get hifzRecent => 'Recent revision (sabqi)';

  @override
  String get hifzOld => 'Old revision (manzil)';

  @override
  String get hifzNewShort => 'Sabaq';

  @override
  String get hifzRecentShort => 'Sabqi';

  @override
  String get hifzOldShort => 'Manzil';

  @override
  String get hifzDate => 'Date';

  @override
  String get hifzToday => 'Today';

  @override
  String get hifzMistakes => 'Mistakes';

  @override
  String hifzMistakesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mistakes',
      one: '1 mistake',
      zero: 'No mistakes',
    );
    return '$_temp0';
  }

  @override
  String get hifzMistakesLess => 'One mistake less';

  @override
  String get hifzMistakesMore => 'One mistake more';

  @override
  String get hifzQuality => 'Quality';

  @override
  String get hifzNote => 'Note (optional)';

  @override
  String get hifzSave => 'Save';

  @override
  String get hifzSaveAnother => 'Save & add another';

  @override
  String get hifzSaveFailed => 'Couldn\'t save the entry.';

  @override
  String get hifzDeleteFailed => 'Couldn\'t delete the entry.';

  @override
  String get hifzEmpty => 'No Hifz entries';

  @override
  String get hifzLoadMoreFailed => 'Couldn\'t load more entries.';

  @override
  String get hifzActions => 'edit or delete';

  @override
  String get hifzNoStudents => 'No students in this class';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDelete => 'Delete';

  @override
  String get hifzDeleteTitle => 'Delete this entry?';

  @override
  String get hifzDiscardBody => 'This entry hasn\'t been saved.';

  @override
  String hifzReadOnlyWindow(int days) {
    return 'This class was more than $days days ago, so entries can\'t be added or changed.';
  }

  @override
  String get hifzReadOnlyFuture =>
      'Entries can be added on the day of the class.';

  @override
  String get chatsParents => 'Parents';

  @override
  String get chatsGroups => 'Groups';

  @override
  String get chatsSearchHint => 'Search chats';

  @override
  String get chatsNoMatches => 'No chats found';

  @override
  String get chatsLoading => 'Loading chats';

  @override
  String get chatsLoadMoreFailed => 'Couldn\'t load more chats.';

  @override
  String chatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread messages',
      one: '1 unread message',
    );
    return '$_temp0';
  }

  @override
  String get chatsNoMessages => 'No messages yet';

  @override
  String get chatsYesterday => 'Yesterday';

  @override
  String chatPreview(String name, String text) {
    return '$name: $text';
  }

  @override
  String get chatYou => 'You';

  @override
  String get chatDeleted => 'Message deleted';

  @override
  String get chatAttachment => 'Attachment';

  @override
  String get chatInputHint => 'Message';

  @override
  String get chatSend => 'Send';

  @override
  String get chatStatusPending => 'Waiting to be sent';

  @override
  String get chatStatusSent => 'Sent';

  @override
  String get chatStatusRead => 'Read';

  @override
  String get chatSendFailed => 'Couldn\'t send the message.';

  @override
  String get chatOpenFailed => 'Couldn\'t open the chat.';

  @override
  String get chatLoadMoreFailed => 'Couldn\'t load older messages.';

  @override
  String get chatChooseParent => 'Message which parent?';

  @override
  String get moreTutor => 'Tutor';

  @override
  String get moreOwner => 'Owner';

  @override
  String get moreSwitchMarkaz => 'Switch Markaz';

  @override
  String moreSwitchBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items haven\'t been sent yet.',
      one: '1 item hasn\'t been sent yet.',
    );
    return '$_temp0 Connect to the internet, then switch.';
  }

  @override
  String get moreMyClasses => 'My classes';

  @override
  String get moreLibrary => 'Digital Library';

  @override
  String get moreSettings => 'Settings';

  @override
  String get moreHelp => 'Help & Support';

  @override
  String get moreSubscription => 'Subscription';

  @override
  String get moreReports => 'Reports';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutUnsyncedTitle => 'Unsent items will be deleted';

  @override
  String signOutUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items saved on this device haven\'t been sent yet.',
      one: '1 item saved on this device hasn\'t been sent yet.',
    );
    return '$_temp0 If you sign out now, you lose them. Connect to the internet first to keep them.';
  }

  @override
  String get signOutAnyway => 'Delete and sign out';

  @override
  String get signIn => 'Sign in';

  @override
  String get classesEmpty => 'No classes yet';

  @override
  String get classesLoading => 'Loading classes';

  @override
  String get classSchedule => 'Weekly schedule';

  @override
  String get classNoSchedule => 'No weekly times';

  @override
  String get libraryEmpty => 'No items in the library';

  @override
  String get libraryLoading => 'Loading library';

  @override
  String get libraryLoadMoreFailed => 'Couldn\'t load more items.';

  @override
  String librarySizeMb(String size) {
    return '$size MB';
  }

  @override
  String librarySizeKb(String size) {
    return '$size KB';
  }

  @override
  String get libraryViewerSoon => 'Opening files is coming soon';

  @override
  String notificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread notifications',
      one: '1 unread notification',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMarkAll => 'Mark all read';

  @override
  String get notificationsEmpty => 'No notifications';

  @override
  String get notificationsLoading => 'Loading notifications';

  @override
  String get notificationsLoadMoreFailed =>
      'Couldn\'t load more notifications.';

  @override
  String get notificationUnread => 'Unread';

  @override
  String get notificationsReadFailed => 'Couldn\'t mark them as read.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageDevice => 'Follow device';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguageArabic => 'العربية';

  @override
  String get settingsNotifyStarting => 'Class starting soon';

  @override
  String get settingsNotifyCancelled => 'Class cancelled';

  @override
  String get settingsNotifyMessage => 'New messages';

  @override
  String get settingsNotifyJoined => 'Student joins a class';

  @override
  String get settingsSaveFailed => 'Couldn\'t save the setting.';

  @override
  String get settingsVersion => 'App version';

  @override
  String get helpFaq => 'Common questions';

  @override
  String get helpQ1 => 'How do I start a class?';

  @override
  String get helpA1 =>
      'Open the class from Home or Schedule and tap Start class. The button works from 15 minutes before the start.';

  @override
  String get helpQ2 => 'What happens when I am offline?';

  @override
  String get helpA2 =>
      'Attendance, assessments, Hifz entries and messages are saved on this device and sent when you are back online.';

  @override
  String get helpQ3 => 'Can I correct attendance or a Hifz entry?';

  @override
  String get helpA3 =>
      'Yes, for 7 days. Open the class to change attendance. Press and hold a Hifz entry to edit or delete it.';

  @override
  String get helpQ4 => 'Why can\'t I message a student?';

  @override
  String get helpA4 =>
      'To protect children, tutors reach students in class group chats, and families through the parents.';

  @override
  String get helpQ5 => 'Who can add students or classes?';

  @override
  String get helpA5 => 'The owner of your Markaz.';

  @override
  String get helpContact => 'Contact support';

  @override
  String get supportSubject => 'Subject';

  @override
  String get supportMessage => 'Message';

  @override
  String get supportSend => 'Send';

  @override
  String get supportSent => 'Sent. We will reply by email.';

  @override
  String get supportFailed => 'Couldn\'t send the message.';

  @override
  String get supportDiscard => 'Your message hasn\'t been sent.';

  @override
  String get bannerPending => 'This Markaz is waiting for approval.';

  @override
  String get bannerSuspended => 'This Markaz is suspended.';

  @override
  String get bannerPastDue =>
      'The subscription is overdue. You can view everything, but not make changes.';

  @override
  String get signInTagline => 'Teach your Markaz from anywhere';

  @override
  String get signInHint => 'We send you a one-time code. No password needed.';

  @override
  String get signInIdentifier => 'Email';

  @override
  String get signInContinue => 'Continue';

  @override
  String get signInNew => 'New here? Create an account';

  @override
  String get signInHaveAccount => 'I already have an account';

  @override
  String get signUpTitle => 'Create an account';

  @override
  String get signUpFirstName => 'First name';

  @override
  String get signUpLastName => 'Last name';

  @override
  String get signUpEmail => 'Email';

  @override
  String get signUpPassword => 'Password';

  @override
  String signUpPasswordHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'At least $count characters',
      one: 'At least $count character',
    );
    return '$_temp0';
  }

  @override
  String get codeTitle => 'Enter the code';

  @override
  String get codeSentEmail => 'We sent a 6-digit code to this email:';

  @override
  String get codeSentPhone => 'We sent a 6-digit code to this number:';

  @override
  String get codeAuthenticator =>
      'Enter the 6-digit code from your authenticator app.';

  @override
  String get codeVerify => 'Verify';

  @override
  String get codeResend => 'Send a new code';

  @override
  String get codeResent => 'A new code is on its way';

  @override
  String get authNoAccount =>
      'No account uses this email. Check it, or create an account.';

  @override
  String get authAccountExists =>
      'An account with this email already exists. Sign in instead.';

  @override
  String get authInvalid => 'Check the email address.';

  @override
  String get authCodeWrong => 'That code is not right. Check it and try again.';

  @override
  String get authCodeExpired => 'This code no longer works. Send a new one.';

  @override
  String get authPasswordLeaked =>
      'This password has appeared in a data leak. Choose a different one.';

  @override
  String get authPasswordWeak =>
      'Choose a longer password that is harder to guess.';

  @override
  String get authTooMany =>
      'Too many tries. Wait a few minutes, then try again.';

  @override
  String get startTitle => 'No Markaz yet';

  @override
  String get startNone =>
      'Your Markaz appears here once it has been set up for your email.';

  @override
  String get startCheckAgain => 'Check again';

  @override
  String get startLoading => 'Opening your Markaz';

  @override
  String get ownerToday => 'TODAY';

  @override
  String get ownerYourMarkaz => 'Your Markaz';

  @override
  String get ownerTodayClasses => 'Today\'s classes';

  @override
  String get ownerTutors => 'Tutors';

  @override
  String get ownerCourses => 'Courses';

  @override
  String get ownerClasses => 'Classes';

  @override
  String get ownerPlan => 'Your plan';

  @override
  String get ownerPlanActive => 'Active';

  @override
  String get ownerPlanPastDue => 'Payment overdue';

  @override
  String get ownerPlanCancelled => 'Cancelled';

  @override
  String get ownerTrialEnded => 'Trial ended';

  @override
  String ownerTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left in trial',
      one: '1 day left in trial',
      zero: 'Trial ends today',
    );
    return '$_temp0';
  }

  @override
  String ownerInvitations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitations not answered yet',
      one: '1 invitation not answered yet',
    );
    return '$_temp0';
  }

  @override
  String ownerAttendance(int attended, int marked) {
    return '$attended of $marked attended in the last 30 days';
  }

  @override
  String ownerPercent(int percent) {
    return '$percent%';
  }

  @override
  String ownerUsage(int used, int max) {
    return '$used of $max';
  }

  @override
  String get courseNew => 'New course';

  @override
  String get courseEdit => 'Course';

  @override
  String get coursesActive => 'Active';

  @override
  String get coursesArchived => 'Archived';

  @override
  String get coursesLoading => 'Loading courses';

  @override
  String get coursesEmpty => 'No courses yet';

  @override
  String get coursesArchivedEmpty => 'No archived courses';

  @override
  String get courseTitle => 'Name';

  @override
  String get courseSubject => 'Subject';

  @override
  String get courseLevel => 'Level (optional)';

  @override
  String get courseCapacity => 'Students per class (optional)';

  @override
  String get courseNoLimit => 'No limit';

  @override
  String courseCapacityRange(int max) {
    return 'Enter a number from 1 to $max.';
  }

  @override
  String get courseDescription => 'Description (optional)';

  @override
  String get courseCreate => 'Create course';

  @override
  String get courseSave => 'Save';

  @override
  String get courseDiscard => 'The course hasn\'t been saved.';

  @override
  String get courseArchive => 'Archive course';

  @override
  String get courseRestore => 'Make active again';

  @override
  String get courseArchiveTitle => 'Archive this course?';

  @override
  String get courseArchiveBody =>
      'It gets no new classes. Its current classes go on.';

  @override
  String get coursePlanLimit =>
      'Your plan has no room for another active course. Archive one first.';

  @override
  String courseCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'hifz': 'Hifz',
      'tajweed': 'Tajweed',
      'arabic': 'Arabic',
      'qaida': 'Qaida',
      'fiqh': 'Fiqh',
      'aqidah': 'Aqidah',
      'seerah': 'Seerah',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String get search => 'Search';

  @override
  String get searchLoading => 'Searching';

  @override
  String get searchNoResults => 'No results';

  @override
  String get searchClasses => 'Classes';

  @override
  String get searchSessions => 'Sessions';

  @override
  String get profile => 'Profile';

  @override
  String get offlineBanner =>
      'Offline. Your work is saved on this device and sends later.';

  @override
  String get environmentDev => 'Dev';

  @override
  String get environmentStaging => 'Staging';

  @override
  String get peopleTitle => 'People';

  @override
  String get peopleParents => 'Parents';

  @override
  String get peopleInvitations => 'Invitations';

  @override
  String get peopleLoading => 'Loading people';

  @override
  String get peopleNoTutors => 'No tutors yet';

  @override
  String get peopleNoParents => 'No parents yet';

  @override
  String get peopleNoInvitations => 'No open invitations';

  @override
  String peopleRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'tutor': 'Tutor',
      'student': 'Student',
      'parent': 'Parent',
      'other': 'Owner',
    });
    return '$_temp0';
  }

  @override
  String get inviteTitle => 'Invite someone';

  @override
  String get inviteRole => 'Invite as';

  @override
  String get inviteEmail => 'Email';

  @override
  String get inviteChild => 'Their child (optional)';

  @override
  String get inviteSend => 'Send invitation';

  @override
  String inviteSent(String email) {
    return 'Invitation sent to $email';
  }

  @override
  String get inviteDiscard => 'The invitation hasn\'t been sent.';

  @override
  String get inviteConflict =>
      'This person is already a member or has an open invitation.';

  @override
  String get invitePlanLimit => 'Your plan has no room for another tutor.';

  @override
  String get inviteEmailInvalid => 'Check the email address.';

  @override
  String invitationExpires(String date) {
    return 'Expires $date';
  }

  @override
  String invitationExpired(String date) {
    return 'Expired $date';
  }

  @override
  String get invitationActions => 'Invitation options';

  @override
  String get invitationResend => 'Send again';

  @override
  String get invitationRevoke => 'Revoke';

  @override
  String get invitationRevokeTitle => 'Revoke this invitation?';

  @override
  String get invitationRevokeBody => 'The link in the email stops working.';

  @override
  String get invitationRevoked => 'Invitation revoked';

  @override
  String get invitationAnswered => 'This invitation is no longer open.';

  @override
  String get parentNoChildren => 'No child linked';

  @override
  String get parentLink => 'Link a student';

  @override
  String get parentUnlink => 'Unlink';

  @override
  String parentUnlinkTitle(String name) {
    return 'Unlink $name?';
  }

  @override
  String get parentUnlinkBody =>
      'This parent will no longer see the student, and tutors will no longer see them as a contact.';
}
