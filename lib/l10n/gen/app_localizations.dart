import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// App name shown in the task switcher.
  ///
  /// In en, this message translates to:
  /// **'Al-Riwaq'**
  String get appTitle;

  /// Bottom tab label.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// Bottom tab label.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get tabSchedule;

  /// Bottom tab label.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get tabStudents;

  /// Bottom tab label.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get tabChats;

  /// Bottom tab label.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// Islamic greeting at the top of Home, with the title and first name.
  ///
  /// In en, this message translates to:
  /// **'Assalamu alaikum, {name}'**
  String homeGreeting(String name);

  /// Schedule screen title.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get scheduleTitle;

  /// Button that jumps the schedule to today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get scheduleToday;

  /// Day header when the selected day is today. {date} is like 'Monday 14 Dec'.
  ///
  /// In en, this message translates to:
  /// **'Today · {date}'**
  String scheduleTodayDate(String date);

  /// Arrow button label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get schedulePreviousWeek;

  /// Arrow button label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get scheduleNextWeek;

  /// Owner-only + button, and the title of its screen.
  ///
  /// In en, this message translates to:
  /// **'Add class'**
  String get scheduleAddClass;

  /// Empty state for a day without sessions.
  ///
  /// In en, this message translates to:
  /// **'No classes on this day'**
  String get scheduleNoClasses;

  /// Screen-reader label while the schedule loads.
  ///
  /// In en, this message translates to:
  /// **'Loading schedule'**
  String get scheduleLoading;

  /// Screen-reader label of a week-strip day with sessions.
  ///
  /// In en, this message translates to:
  /// **'{date}, has classes'**
  String scheduleDayHasClasses(String date);

  /// Number of classes on the selected day.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No classes} =1{1 class} other{{count} classes}}'**
  String scheduleClassCount(int count);

  /// Total teaching time, whole hours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String durationHours(int hours);

  /// Total teaching time, e.g. 3h 40m.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationHoursMinutes(int hours, int minutes);

  /// Pill on the next session, under an hour away.
  ///
  /// In en, this message translates to:
  /// **'IN {minutes} MIN'**
  String sessionInMinutes(int minutes);

  /// Pill on the next session, an hour or more away.
  ///
  /// In en, this message translates to:
  /// **'IN {hours}H {minutes}M'**
  String sessionInHours(int hours, int minutes);

  /// Pill on the next session once its start time has come.
  ///
  /// In en, this message translates to:
  /// **'NOW'**
  String get sessionNow;

  /// Students screen title.
  ///
  /// In en, this message translates to:
  /// **'My students'**
  String get studentsTitle;

  /// Placeholder on Students.
  ///
  /// In en, this message translates to:
  /// **'Students in your classes will appear here'**
  String get studentsEmpty;

  /// Chats screen title.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatsTitle;

  /// Placeholder on Chats.
  ///
  /// In en, this message translates to:
  /// **'Conversations will appear here'**
  String get chatsEmpty;

  /// More screen title.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No connection or timeout.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach Al-Riwaq. Check your connection.'**
  String get errorNetwork;

  /// 401 from the API.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Sign in again.'**
  String get errorUnauthorized;

  /// 403: role not allowed.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this.'**
  String get errorForbidden;

  /// 404.
  ///
  /// In en, this message translates to:
  /// **'This item no longer exists.'**
  String get errorNotFound;

  /// Other API error.
  ///
  /// In en, this message translates to:
  /// **'The server couldn\'t complete this. Try again shortly.'**
  String get errorServer;

  /// Unexpected error or bug.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get errorUnexpected;

  /// Button under an error message.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get errorRetry;

  /// A man's name with the title Ustadh (teacher). {name} is the first name.
  ///
  /// In en, this message translates to:
  /// **'Ustadh {name}'**
  String userTitleUstadh(String name);

  /// A woman's name with the title Ustadha (teacher).
  ///
  /// In en, this message translates to:
  /// **'Ustadha {name}'**
  String userTitleUstadha(String name);

  /// A man's name with the title Sheikh.
  ///
  /// In en, this message translates to:
  /// **'Sheikh {name}'**
  String userTitleSheikh(String name);

  /// A woman's name with the title Shaykha.
  ///
  /// In en, this message translates to:
  /// **'Shaykha {name}'**
  String userTitleShaykha(String name);

  /// Bell icon label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get homeNotifications;

  /// Label on the next-class card, under an hour away.
  ///
  /// In en, this message translates to:
  /// **'NEXT CLASS · IN {minutes} MIN'**
  String homeNextClassInMinutes(int minutes);

  /// Label on the next-class card, an hour or more away.
  ///
  /// In en, this message translates to:
  /// **'NEXT CLASS · IN {hours} H {minutes} MIN'**
  String homeNextClassInHours(int hours, int minutes);

  /// Label on the next-class card when it starts now or should have started.
  ///
  /// In en, this message translates to:
  /// **'NEXT CLASS · NOW'**
  String get homeNextClassNow;

  /// Label on the next-class card when the class is live.
  ///
  /// In en, this message translates to:
  /// **'LIVE NOW'**
  String get homeLiveNow;

  /// ClassMode ONLINE.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get classModeOnline;

  /// ClassMode IN_PERSON.
  ///
  /// In en, this message translates to:
  /// **'In person'**
  String get classModeInPerson;

  /// Number of students in a class.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No students} =1{1 student} other{{count} students}}'**
  String studentCount(int count);

  /// Class length.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// Button on the next-class card (class not started).
  ///
  /// In en, this message translates to:
  /// **'Start class'**
  String get homeStartClass;

  /// Button on the next-class card (class is live).
  ///
  /// In en, this message translates to:
  /// **'Open class'**
  String get homeOpenClass;

  /// Button on the next-class card.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get homeAttendance;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Classes today'**
  String get homeStatClassesToday;

  /// Stat tile label.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get homeStatStudents;

  /// Stat tile: students in today's classes not assessed in the last 7 days.
  ///
  /// In en, this message translates to:
  /// **'To assess'**
  String get homeStatToAssess;

  /// Section title.
  ///
  /// In en, this message translates to:
  /// **'Today\'s schedule'**
  String get homeTodaySchedule;

  /// Opens the Schedule tab.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// Empty state when today has no sessions.
  ///
  /// In en, this message translates to:
  /// **'No classes today'**
  String get homeNoClassesToday;

  /// Section title.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get homeQuickActions;

  /// Screen reader label for the loading skeleton.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get homeLoading;

  /// Status chip: session ended.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get sessionDone;

  /// Status chip: the next session today.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sessionNext;

  /// Status chip: later today.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get sessionLater;

  /// Status chip: class in progress.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get sessionLive;

  /// Status chip: cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get sessionCancelled;

  /// Status chip: time has passed but the class was never started.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get sessionNotStarted;

  /// Quick action.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get quickAttendance;

  /// Quick action: chats with parents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get quickParents;

  /// Class detail screen title.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get classDetailTitle;

  /// Attendance screen title.
  ///
  /// In en, this message translates to:
  /// **'Attendance'**
  String get attendanceTitle;

  /// Body of screens not built yet.
  ///
  /// In en, this message translates to:
  /// **'This screen is coming soon'**
  String get screenComingSoon;

  /// Status chip on the class screen.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get sessionScheduled;

  /// Cover label when the viewer is the substitute. {name} is the class's own tutor.
  ///
  /// In en, this message translates to:
  /// **'You\'re covering for {name}'**
  String sessionCoveringFor(String name);

  /// Cover label for the class's own tutor. {name} is the substitute.
  ///
  /// In en, this message translates to:
  /// **'{name} is covering this class'**
  String sessionCoveredBy(String name);

  /// Cover label for anyone else (an owner).
  ///
  /// In en, this message translates to:
  /// **'{substitute} is covering for {tutor}'**
  String sessionCoverOther(String substitute, String tutor);

  /// Why a class was cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled: {reason}'**
  String sessionCancelledReason(String reason);

  /// A cancelled class with no reason given.
  ///
  /// In en, this message translates to:
  /// **'This class was cancelled.'**
  String get sessionCancelledNoReason;

  /// Card title on the class screen.
  ///
  /// In en, this message translates to:
  /// **'Lesson plan'**
  String get sessionLessonPlan;

  /// Lesson plan card when the session has no lesson.
  ///
  /// In en, this message translates to:
  /// **'No lesson linked'**
  String get sessionNoLesson;

  /// Library filter and type.
  ///
  /// In en, this message translates to:
  /// **'PDF'**
  String get libraryPdf;

  /// Library filter and type.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get libraryAudio;

  /// Library type.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get libraryVideo;

  /// Library type.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get libraryImage;

  /// Library type.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get libraryLink;

  /// Enrolled students card and sheet title.
  ///
  /// In en, this message translates to:
  /// **'Students'**
  String get sessionStudents;

  /// Class tool tile.
  ///
  /// In en, this message translates to:
  /// **'New assessment'**
  String get sessionNewAssessment;

  /// Class tool tile.
  ///
  /// In en, this message translates to:
  /// **'Whiteboard'**
  String get sessionWhiteboard;

  /// Under a feature that isn't available yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// Bottom button, class not started.
  ///
  /// In en, this message translates to:
  /// **'Start class'**
  String get sessionStart;

  /// Bottom button while live, and the confirm button.
  ///
  /// In en, this message translates to:
  /// **'End class'**
  String get sessionEnd;

  /// Bottom button (disabled) after the class.
  ///
  /// In en, this message translates to:
  /// **'Class ended'**
  String get sessionEnded;

  /// Under a disabled Start class button. {time} is like 4:15 PM.
  ///
  /// In en, this message translates to:
  /// **'You can start from {time}'**
  String sessionStartOpensAt(String time);

  /// Elapsed time while live, e.g. Live · 12:05.
  ///
  /// In en, this message translates to:
  /// **'Live · {time}'**
  String sessionElapsed(String time);

  /// Button for online classes while live.
  ///
  /// In en, this message translates to:
  /// **'Open meeting link'**
  String get sessionOpenMeeting;

  /// Snackbar when the meeting link can't be opened.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link.'**
  String get sessionOpenLinkFailed;

  /// Confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'End class?'**
  String get sessionEndConfirmTitle;

  /// Confirm dialog text.
  ///
  /// In en, this message translates to:
  /// **'The class will be marked as ended for everyone.'**
  String get sessionEndConfirmBody;

  /// Button that returns to the previous step.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get actionBack;

  /// Dismisses a dialog without doing anything.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// Snackbar prefix when starting fails; the reason follows.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the class.'**
  String get sessionStartFailed;

  /// Snackbar prefix when ending fails; the reason follows.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t end the class.'**
  String get sessionEndFailed;

  /// After the class: present or late out of enrolled.
  ///
  /// In en, this message translates to:
  /// **'{attended} of {total} attended'**
  String sessionAttendanceSummary(int attended, int total);

  /// After the class, when no attendance was saved.
  ///
  /// In en, this message translates to:
  /// **'Attendance not taken'**
  String get sessionAttendanceNotTaken;

  /// Screen-reader label while the class screen loads.
  ///
  /// In en, this message translates to:
  /// **'Loading class'**
  String get sessionLoading;

  /// Title of the new assessment screen.
  ///
  /// In en, this message translates to:
  /// **'New assessment'**
  String get newAssessmentTitle;

  /// Screen reader label while attendance loads.
  ///
  /// In en, this message translates to:
  /// **'Loading attendance'**
  String get attendanceLoading;

  /// Attendance status; also the P toggle label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Present'**
  String get attendancePresent;

  /// Attendance status; also the A toggle label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get attendanceAbsent;

  /// Attendance status; also the L toggle label for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get attendanceLate;

  /// Summary chip.
  ///
  /// In en, this message translates to:
  /// **'Present {count}'**
  String attendanceCountPresent(int count);

  /// Summary chip.
  ///
  /// In en, this message translates to:
  /// **'Absent {count}'**
  String attendanceCountAbsent(int count);

  /// Summary chip.
  ///
  /// In en, this message translates to:
  /// **'Late {count}'**
  String attendanceCountLate(int count);

  /// Summary chip: students with no mark yet.
  ///
  /// In en, this message translates to:
  /// **'Not marked {count}'**
  String attendanceCountNotMarked(int count);

  /// Summary chip, shown only when someone is EXCUSED (set on the web).
  ///
  /// In en, this message translates to:
  /// **'Excused {count}'**
  String attendanceCountExcused(int count);

  /// One-letter toggle for Present.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get attendanceToggleP;

  /// One-letter toggle for Absent.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get attendanceToggleA;

  /// One-letter toggle for Late.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get attendanceToggleL;

  /// Button that marks every student present.
  ///
  /// In en, this message translates to:
  /// **'Mark all present'**
  String get attendanceMarkAllPresent;

  /// Search field, shown for classes over 15 students.
  ///
  /// In en, this message translates to:
  /// **'Search students'**
  String get attendanceSearchHint;

  /// Search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No students match'**
  String get attendanceNoMatches;

  /// Empty roster.
  ///
  /// In en, this message translates to:
  /// **'No students in this class'**
  String get attendanceNoStudents;

  /// Sticky save button.
  ///
  /// In en, this message translates to:
  /// **'Save attendance'**
  String get attendanceSave;

  /// Save button after a successful save, with a check icon.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get attendanceSaved;

  /// Banner while attendance is queued on the device.
  ///
  /// In en, this message translates to:
  /// **'Saved offline, will sync'**
  String get attendanceSavedOffline;

  /// Snackbar prefix when saving fails; the reason follows.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save attendance.'**
  String get attendanceSaveFailed;

  /// Read-only notice.
  ///
  /// In en, this message translates to:
  /// **'This class was cancelled, so attendance can\'t be marked.'**
  String get attendanceReadOnlyCancelled;

  /// Read-only notice for someone who can see but not mark.
  ///
  /// In en, this message translates to:
  /// **'View only: the tutor teaching this class or an owner marks attendance.'**
  String get attendanceReadOnlyNotYours;

  /// Read-only notice once the edit window has passed.
  ///
  /// In en, this message translates to:
  /// **'View only: attendance can be changed up to {days} days after the class.'**
  String attendanceReadOnlyWindow(int days);

  /// Title of the note sheet (long-press a student).
  ///
  /// In en, this message translates to:
  /// **'Note for {name}'**
  String attendanceNoteTitle(String name);

  /// Placeholder in the note field.
  ///
  /// In en, this message translates to:
  /// **'e.g. Joined 10 minutes late'**
  String get attendanceNoteHint;

  /// Keeps the note (saved with the attendance).
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get attendanceNoteSave;

  /// Removes the note.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get attendanceNoteClear;

  /// Snackbar when long-pressing an unmarked student.
  ///
  /// In en, this message translates to:
  /// **'Mark the student first, then add a note.'**
  String get attendanceNoteNeedsMark;

  /// Screen reader hint for long-press on a student row.
  ///
  /// In en, this message translates to:
  /// **'add a note'**
  String get attendanceAddNote;

  /// Dialog when leaving with unsaved attendance.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get attendanceDiscardTitle;

  /// Dialog body.
  ///
  /// In en, this message translates to:
  /// **'Your attendance changes haven\'t been saved.'**
  String get attendanceDiscardBody;

  /// Dialog button: stay.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get attendanceKeepEditing;

  /// Dialog button: leave without saving.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get attendanceDiscard;

  /// Screen reader label while the Students list loads.
  ///
  /// In en, this message translates to:
  /// **'Loading students'**
  String get studentsLoading;

  /// Search field on Students.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get studentsSearchHint;

  /// Tooltip of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get studentsSearchClear;

  /// Search or course filter found nothing.
  ///
  /// In en, this message translates to:
  /// **'No students match'**
  String get studentsNoMatches;

  /// Filter chip: every course.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get studentsFilterAll;

  /// Under the list when the next page failed; followed by a Try again button.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more students.'**
  String get studentsLoadMoreFailed;

  /// Part of the Qur'an (1-30) the student is in.
  ///
  /// In en, this message translates to:
  /// **'Juz {juz}'**
  String studentJuz(int juz);

  /// Progress or attendance percent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String studentPercent(int percent);

  /// Progress line of a course without memorisation.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String studentPercentComplete(int percent);

  /// Student without a progress record.
  ///
  /// In en, this message translates to:
  /// **'No progress yet'**
  String get studentNoProgress;

  /// Student profile screen title.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get studentProfileTitle;

  /// Screen reader label while a profile loads.
  ///
  /// In en, this message translates to:
  /// **'Loading student'**
  String get studentProfileLoading;

  /// After the class name on the profile. {month} is e.g. "Mar 2026".
  ///
  /// In en, this message translates to:
  /// **'Joined {month}'**
  String studentJoined(String month);

  /// Button: opens Chats.
  ///
  /// In en, this message translates to:
  /// **'Message parent'**
  String get studentMessageParent;

  /// Button: opens the phone dialer.
  ///
  /// In en, this message translates to:
  /// **'Call parent'**
  String get studentCallParent;

  /// Snackbar when the dialer cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the phone app.'**
  String get studentCallFailed;

  /// Profile card title.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get studentProgress;

  /// Label for the surah and ayah the student has reached.
  ///
  /// In en, this message translates to:
  /// **'Current position'**
  String get studentCurrentPosition;

  /// Position in the Qur'an. {surah} is the surah name.
  ///
  /// In en, this message translates to:
  /// **'{surah}, ayah {ayah}'**
  String studentSurahAyah(String surah, int ayah);

  /// Label for the number of parts of the Qur'an memorised.
  ///
  /// In en, this message translates to:
  /// **'Juz completed'**
  String get studentJuzCompleted;

  /// Profile card title.
  ///
  /// In en, this message translates to:
  /// **'Attendance, last 30 days'**
  String get studentAttendance30Days;

  /// Attendance card without marked classes.
  ///
  /// In en, this message translates to:
  /// **'No attendance in the last 30 days'**
  String get studentNoAttendance;

  /// Profile section title.
  ///
  /// In en, this message translates to:
  /// **'Recent assessments'**
  String get studentRecentAssessments;

  /// Screen listing all assessments of one student.
  ///
  /// In en, this message translates to:
  /// **'Assessments'**
  String get studentAssessmentsTitle;

  /// Empty assessments.
  ///
  /// In en, this message translates to:
  /// **'No assessments yet'**
  String get studentNoAssessments;

  /// Profile card title.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get studentParent;

  /// Profile of a student without a parent account.
  ///
  /// In en, this message translates to:
  /// **'No parent linked'**
  String get studentNoParent;

  /// Relation of the parent to the student.
  ///
  /// In en, this message translates to:
  /// **'Father'**
  String get relationFather;

  /// Relation of the parent to the student.
  ///
  /// In en, this message translates to:
  /// **'Mother'**
  String get relationMother;

  /// Relation of the parent to the student.
  ///
  /// In en, this message translates to:
  /// **'Guardian'**
  String get relationGuardian;

  /// Assessment grade.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get gradeExcellent;

  /// Assessment grade.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get gradeGood;

  /// Assessment grade.
  ///
  /// In en, this message translates to:
  /// **'Needs work'**
  String get gradeNeedsWork;

  /// Assessment type; shown when it has no title.
  ///
  /// In en, this message translates to:
  /// **'Recitation'**
  String get assessmentRecitation;

  /// Assessment type.
  ///
  /// In en, this message translates to:
  /// **'Memorisation'**
  String get assessmentMemorisation;

  /// Assessment type.
  ///
  /// In en, this message translates to:
  /// **'Written'**
  String get assessmentWritten;

  /// Assessment type.
  ///
  /// In en, this message translates to:
  /// **'Oral'**
  String get assessmentOral;

  /// Quick action: new assessment.
  ///
  /// In en, this message translates to:
  /// **'Assess'**
  String get quickAssess;

  /// Screen title when the assessment is view only.
  ///
  /// In en, this message translates to:
  /// **'Assessment'**
  String get assessmentTitle;

  /// Screen title when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit assessment'**
  String get assessmentEditTitle;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading assessment'**
  String get assessmentLoading;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Student'**
  String get assessmentStudent;

  /// Placeholder of the student field.
  ///
  /// In en, this message translates to:
  /// **'Choose a student'**
  String get assessmentChooseStudent;

  /// Form label: recitation, memorisation, written or oral.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get assessmentType;

  /// Form label of the optional passage.
  ///
  /// In en, this message translates to:
  /// **'Surah and ayah'**
  String get assessmentPassage;

  /// Placeholder of the surah field and title of its sheet.
  ///
  /// In en, this message translates to:
  /// **'Choose a surah'**
  String get assessmentChooseSurah;

  /// Search field in the surah sheet.
  ///
  /// In en, this message translates to:
  /// **'Search by name or number'**
  String get assessmentSearchSurah;

  /// Row that clears the chosen surah.
  ///
  /// In en, this message translates to:
  /// **'No surah'**
  String get assessmentNoSurah;

  /// Surah search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No surahs match'**
  String get assessmentNoSurahMatches;

  /// Number field.
  ///
  /// In en, this message translates to:
  /// **'From ayah'**
  String get assessmentAyahFrom;

  /// Number field.
  ///
  /// In en, this message translates to:
  /// **'To ayah'**
  String get assessmentAyahTo;

  /// Error: the ayah is not in the surah, which has {count}.
  ///
  /// In en, this message translates to:
  /// **'Enter 1 to {count}'**
  String assessmentAyahRange(int count);

  /// Error: an end without a start.
  ///
  /// In en, this message translates to:
  /// **'Enter the first ayah'**
  String get assessmentAyahNeedsFrom;

  /// Error: the range ends before it starts.
  ///
  /// In en, this message translates to:
  /// **'Must not be before the first ayah'**
  String get assessmentAyahOrder;

  /// Form label above the criteria.
  ///
  /// In en, this message translates to:
  /// **'Ratings, 1 to 5'**
  String get assessmentCriteria;

  /// Criterion rated 1-5.
  ///
  /// In en, this message translates to:
  /// **'Tajweed'**
  String get criterionTajweed;

  /// Criterion rated 1-5: articulation points.
  ///
  /// In en, this message translates to:
  /// **'Makharij'**
  String get criterionMakharij;

  /// Criterion rated 1-5.
  ///
  /// In en, this message translates to:
  /// **'Fluency'**
  String get criterionFluency;

  /// Criterion rated 1-5.
  ///
  /// In en, this message translates to:
  /// **'Memorisation accuracy'**
  String get criterionAccuracy;

  /// Screen reader label of a rating button.
  ///
  /// In en, this message translates to:
  /// **'{criterion}, {score} of 5'**
  String criterionRating(String criterion, int score);

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Overall grade'**
  String get assessmentGrade;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get assessmentNotes;

  /// Switch.
  ///
  /// In en, this message translates to:
  /// **'Share with parent'**
  String get assessmentShare;

  /// Save button.
  ///
  /// In en, this message translates to:
  /// **'Save assessment'**
  String get assessmentSave;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the assessment.'**
  String get assessmentSaveFailed;

  /// Notice on an assessment the viewer cannot edit.
  ///
  /// In en, this message translates to:
  /// **'View only: the student\'s class tutor or an owner can edit this.'**
  String get assessmentReadOnly;

  /// Dialog when leaving with unsaved changes.
  ///
  /// In en, this message translates to:
  /// **'This assessment hasn\'t been saved.'**
  String get assessmentDiscardBody;

  /// Class tool tile and screen title: log Hifz for the class.
  ///
  /// In en, this message translates to:
  /// **'Hifz'**
  String get hifzTool;

  /// Profile card and history title.
  ///
  /// In en, this message translates to:
  /// **'Hifz log'**
  String get hifzLog;

  /// No Hifz entries today.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded today'**
  String get hifzNothingToday;

  /// Tooltip of + and title of the form.
  ///
  /// In en, this message translates to:
  /// **'Add Hifz entry'**
  String get hifzAdd;

  /// Tooltip of + beside a student.
  ///
  /// In en, this message translates to:
  /// **'Add Hifz entry for {name}'**
  String hifzAddFor(String name);

  /// Form title when editing.
  ///
  /// In en, this message translates to:
  /// **'Edit Hifz entry'**
  String get hifzEditTitle;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading Hifz log'**
  String get hifzLoading;

  /// Hifz type.
  ///
  /// In en, this message translates to:
  /// **'New (sabaq)'**
  String get hifzNew;

  /// Hifz type.
  ///
  /// In en, this message translates to:
  /// **'Recent revision (sabqi)'**
  String get hifzRecent;

  /// Hifz type.
  ///
  /// In en, this message translates to:
  /// **'Old revision (manzil)'**
  String get hifzOld;

  /// Hifz type, short, on entries and filters.
  ///
  /// In en, this message translates to:
  /// **'Sabaq'**
  String get hifzNewShort;

  /// Hifz type, short.
  ///
  /// In en, this message translates to:
  /// **'Sabqi'**
  String get hifzRecentShort;

  /// Hifz type, short.
  ///
  /// In en, this message translates to:
  /// **'Manzil'**
  String get hifzOldShort;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get hifzDate;

  /// The current day in the date list and history.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get hifzToday;

  /// Form label of the stepper.
  ///
  /// In en, this message translates to:
  /// **'Mistakes'**
  String get hifzMistakes;

  /// On an entry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No mistakes} =1{1 mistake} other{{count} mistakes}}'**
  String hifzMistakesCount(int count);

  /// Tooltip of −.
  ///
  /// In en, this message translates to:
  /// **'One mistake less'**
  String get hifzMistakesLess;

  /// Tooltip of +.
  ///
  /// In en, this message translates to:
  /// **'One mistake more'**
  String get hifzMistakesMore;

  /// Form label of Excellent, Good, Needs work.
  ///
  /// In en, this message translates to:
  /// **'Quality'**
  String get hifzQuality;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get hifzNote;

  /// Save button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get hifzSave;

  /// Saves and clears the form for the next entry.
  ///
  /// In en, this message translates to:
  /// **'Save & add another'**
  String get hifzSaveAnother;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the entry.'**
  String get hifzSaveFailed;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the entry.'**
  String get hifzDeleteFailed;

  /// History with nothing (for the filter).
  ///
  /// In en, this message translates to:
  /// **'No Hifz entries'**
  String get hifzEmpty;

  /// Under the history when the next page failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more entries.'**
  String get hifzLoadMoreFailed;

  /// Screen reader hint for long-press on an entry.
  ///
  /// In en, this message translates to:
  /// **'edit or delete'**
  String get hifzActions;

  /// Empty quick list.
  ///
  /// In en, this message translates to:
  /// **'No students in this class'**
  String get hifzNoStudents;

  /// Edits the entry.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// Deletes the entry.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// Confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get hifzDeleteTitle;

  /// Dialog when leaving with unsaved changes.
  ///
  /// In en, this message translates to:
  /// **'This entry hasn\'t been saved.'**
  String get hifzDiscardBody;

  /// Notice on the class's Hifz list.
  ///
  /// In en, this message translates to:
  /// **'This class was more than {days} days ago, so entries can\'t be added or changed.'**
  String hifzReadOnlyWindow(int days);

  /// Notice on the Hifz list of a class still to come.
  ///
  /// In en, this message translates to:
  /// **'Entries can be added on the day of the class.'**
  String get hifzReadOnlyFuture;

  /// Chats segment.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get chatsParents;

  /// Chats segment: class groups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get chatsGroups;

  /// Hint in the search field.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get chatsSearchHint;

  /// Search without results.
  ///
  /// In en, this message translates to:
  /// **'No chats found'**
  String get chatsNoMatches;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading chats'**
  String get chatsLoading;

  /// Under the list when the next page failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more chats.'**
  String get chatsLoadMoreFailed;

  /// Screen reader label of unread badges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unread message} other{{count} unread messages}}'**
  String chatsUnread(int count);

  /// Class chat without messages.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chatsNoMessages;

  /// Time of a chat and day heading.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get chatsYesterday;

  /// Last message with who wrote it.
  ///
  /// In en, this message translates to:
  /// **'{name}: {text}'**
  String chatPreview(String name, String text);

  /// The signed-in user, before their message in a preview.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get chatYou;

  /// In place of a deleted message.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get chatDeleted;

  /// In place of a file, until files are supported.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get chatAttachment;

  /// Hint in the message field.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get chatInputHint;

  /// Tooltip of the send button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get chatSend;

  /// Clock icon on a message.
  ///
  /// In en, this message translates to:
  /// **'Waiting to be sent'**
  String get chatStatusPending;

  /// One tick on a message.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatStatusSent;

  /// Two ticks on a message.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatStatusRead;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the message.'**
  String get chatSendFailed;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the chat.'**
  String get chatOpenFailed;

  /// Above the messages when a page failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load older messages.'**
  String get chatLoadMoreFailed;

  /// Sheet title when a student has several parents.
  ///
  /// In en, this message translates to:
  /// **'Message which parent?'**
  String get chatChooseParent;

  /// Role on the profile card.
  ///
  /// In en, this message translates to:
  /// **'Tutor'**
  String get moreTutor;

  /// Role on the profile card.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get moreOwner;

  /// Opens the list of the user's Markaz.
  ///
  /// In en, this message translates to:
  /// **'Switch Markaz'**
  String get moreSwitchMarkaz;

  /// Offline items belong to the current Markaz, so switching waits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item hasn\'t been sent yet.} other{{count} items haven\'t been sent yet.}} Connect to the internet, then switch.'**
  String moreSwitchBlocked(int count);

  /// Menu row and screen title.
  ///
  /// In en, this message translates to:
  /// **'My classes'**
  String get moreMyClasses;

  /// Menu row and screen title.
  ///
  /// In en, this message translates to:
  /// **'Digital Library'**
  String get moreLibrary;

  /// Menu row and screen title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get moreSettings;

  /// Menu row and screen title.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get moreHelp;

  /// Owner menu row.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get moreSubscription;

  /// Owner menu row.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get moreReports;

  /// Menu row and confirm button.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// Confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// Confirm dialog when something is not synced.
  ///
  /// In en, this message translates to:
  /// **'Unsent items will be deleted'**
  String get signOutUnsyncedTitle;

  /// Attendance, assessments, Hifz entries and messages waiting for a connection.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item saved on this device hasn\'t been sent yet.} other{{count} items saved on this device haven\'t been sent yet.}} If you sign out now, you lose them. Connect to the internet first to keep them.'**
  String signOutUnsynced(int count);

  /// Confirm button when something is lost.
  ///
  /// In en, this message translates to:
  /// **'Delete and sign out'**
  String get signOutAnyway;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// My classes, empty.
  ///
  /// In en, this message translates to:
  /// **'No classes yet'**
  String get classesEmpty;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading classes'**
  String get classesLoading;

  /// Heading on a class.
  ///
  /// In en, this message translates to:
  /// **'Weekly schedule'**
  String get classSchedule;

  /// Class without schedule rules.
  ///
  /// In en, this message translates to:
  /// **'No weekly times'**
  String get classNoSchedule;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No items in the library'**
  String get libraryEmpty;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading library'**
  String get libraryLoading;

  /// Under the list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more items.'**
  String get libraryLoadMoreFailed;

  /// File size.
  ///
  /// In en, this message translates to:
  /// **'{size} MB'**
  String librarySizeMb(String size);

  /// File size.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String librarySizeKb(String size);

  /// Placeholder in the viewer.
  ///
  /// In en, this message translates to:
  /// **'Opening files is coming soon'**
  String get libraryViewerSoon;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unread notification} other{{count} unread notifications}}'**
  String notificationsUnread(int count);

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAll;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get notificationsEmpty;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Loading notifications'**
  String get notificationsLoading;

  /// Under the list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more notifications.'**
  String get notificationsLoadMoreFailed;

  /// Screen reader label of the dot.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationUnread;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t mark them as read.'**
  String get notificationsReadFailed;

  /// Heading.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// Language choice.
  ///
  /// In en, this message translates to:
  /// **'Follow device'**
  String get settingsLanguageDevice;

  /// Language choice, always in English.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// Language choice, always in Arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get settingsLanguageArabic;

  /// Toggle.
  ///
  /// In en, this message translates to:
  /// **'Class starting soon'**
  String get settingsNotifyStarting;

  /// Toggle.
  ///
  /// In en, this message translates to:
  /// **'Class cancelled'**
  String get settingsNotifyCancelled;

  /// Toggle.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get settingsNotifyMessage;

  /// Toggle.
  ///
  /// In en, this message translates to:
  /// **'Student joins a class'**
  String get settingsNotifyJoined;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the setting.'**
  String get settingsSaveFailed;

  /// Row.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get settingsVersion;

  /// Heading.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get helpFaq;

  /// FAQ.
  ///
  /// In en, this message translates to:
  /// **'How do I start a class?'**
  String get helpQ1;

  /// FAQ answer.
  ///
  /// In en, this message translates to:
  /// **'Open the class from Home or Schedule and tap Start class. The button works from 15 minutes before the start.'**
  String get helpA1;

  /// FAQ.
  ///
  /// In en, this message translates to:
  /// **'What happens when I am offline?'**
  String get helpQ2;

  /// FAQ answer.
  ///
  /// In en, this message translates to:
  /// **'Attendance, assessments, Hifz entries and messages are saved on this device and sent when you are back online.'**
  String get helpA2;

  /// FAQ.
  ///
  /// In en, this message translates to:
  /// **'Can I correct attendance or a Hifz entry?'**
  String get helpQ3;

  /// FAQ answer.
  ///
  /// In en, this message translates to:
  /// **'Yes, for 7 days. Open the class to change attendance. Press and hold a Hifz entry to edit or delete it.'**
  String get helpA3;

  /// FAQ.
  ///
  /// In en, this message translates to:
  /// **'Why can\'t I message a student?'**
  String get helpQ4;

  /// FAQ answer.
  ///
  /// In en, this message translates to:
  /// **'To protect children, tutors reach students in class group chats, and families through the parents.'**
  String get helpA4;

  /// FAQ.
  ///
  /// In en, this message translates to:
  /// **'Who can add students or classes?'**
  String get helpQ5;

  /// FAQ answer.
  ///
  /// In en, this message translates to:
  /// **'The owner of your Markaz.'**
  String get helpA5;

  /// Button and form title.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get helpContact;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get supportSubject;

  /// Form label.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get supportMessage;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get supportSend;

  /// Snackbar.
  ///
  /// In en, this message translates to:
  /// **'Sent. We will reply by email.'**
  String get supportSent;

  /// Snackbar, followed by the reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the message.'**
  String get supportFailed;

  /// Dialog when leaving.
  ///
  /// In en, this message translates to:
  /// **'Your message hasn\'t been sent.'**
  String get supportDiscard;

  /// Banner above the tab bar for everyone but the owner.
  ///
  /// In en, this message translates to:
  /// **'This Markaz is waiting for approval.'**
  String get bannerPending;

  /// Banner above the tab bar.
  ///
  /// In en, this message translates to:
  /// **'This Markaz is suspended.'**
  String get bannerSuspended;

  /// Banner above the tab bar. Everything is read-only.
  ///
  /// In en, this message translates to:
  /// **'The subscription is overdue. You can view everything, but not make changes.'**
  String get bannerPastDue;

  /// Under the app name on the sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Teach your Markaz from anywhere'**
  String get signInTagline;

  /// Sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'We send you a one-time code. No password needed.'**
  String get signInHint;

  /// Label of the only field on the sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signInIdentifier;

  /// Sends the code.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get signInContinue;

  /// Opens the sign-up form.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get signInNew;

  /// Back from the sign-up form.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get signInHaveAccount;

  /// Heading of the sign-up form.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signUpTitle;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get signUpFirstName;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get signUpLastName;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signUpEmail;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signUpPassword;

  /// Under the password field.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{At least {count} character} other{At least {count} characters}}'**
  String signUpPasswordHelp(int count);

  /// Heading of the one-time code step.
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get codeTitle;

  /// The address follows on its own line.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to this email:'**
  String get codeSentEmail;

  /// The phone number follows on its own line.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to this number:'**
  String get codeSentPhone;

  /// Second step of signing in.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code from your authenticator app.'**
  String get codeAuthenticator;

  /// Button that checks the code.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get codeVerify;

  /// Button on the code step.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get codeResend;

  /// Snackbar.
  ///
  /// In en, this message translates to:
  /// **'A new code is on its way'**
  String get codeResent;

  /// Sign-in error.
  ///
  /// In en, this message translates to:
  /// **'No account uses this email. Check it, or create an account.'**
  String get authNoAccount;

  /// Sign-up error.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists. Sign in instead.'**
  String get authAccountExists;

  /// Sign-in or sign-up error.
  ///
  /// In en, this message translates to:
  /// **'Check the email address.'**
  String get authInvalid;

  /// One-time code error.
  ///
  /// In en, this message translates to:
  /// **'That code is not right. Check it and try again.'**
  String get authCodeWrong;

  /// One-time code error.
  ///
  /// In en, this message translates to:
  /// **'This code no longer works. Send a new one.'**
  String get authCodeExpired;

  /// Sign-up error.
  ///
  /// In en, this message translates to:
  /// **'This password has appeared in a data leak. Choose a different one.'**
  String get authPasswordLeaked;

  /// Sign-up error.
  ///
  /// In en, this message translates to:
  /// **'Choose a longer password that is harder to guess.'**
  String get authPasswordWeak;

  /// Sign-in or sign-up error.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Wait a few minutes, then try again.'**
  String get authTooMany;

  /// Heading of the screen after signing in without a Markaz.
  ///
  /// In en, this message translates to:
  /// **'No Markaz yet'**
  String get startTitle;

  /// Under the heading. Al-Riwaq's admin creates the Markaz for its owner; owners add everyone else.
  ///
  /// In en, this message translates to:
  /// **'Your Markaz appears here once it has been set up for your email.'**
  String get startNone;

  /// Button: looks for a Markaz again.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get startCheckAgain;

  /// Read by screen readers while loading.
  ///
  /// In en, this message translates to:
  /// **'Opening your Markaz'**
  String get startLoading;

  /// Above the number of classes on the owner's home.
  ///
  /// In en, this message translates to:
  /// **'TODAY'**
  String get ownerToday;

  /// Section with the numbers of students, tutors, courses and classes.
  ///
  /// In en, this message translates to:
  /// **'Your Markaz'**
  String get ownerYourMarkaz;

  /// Every class in the Markaz today.
  ///
  /// In en, this message translates to:
  /// **'Today\'s classes'**
  String get ownerTodayClasses;

  /// Number of tutors.
  ///
  /// In en, this message translates to:
  /// **'Tutors'**
  String get ownerTutors;

  /// Number of courses.
  ///
  /// In en, this message translates to:
  /// **'Courses'**
  String get ownerCourses;

  /// Number of classes (groups).
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get ownerClasses;

  /// Section with the subscription.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get ownerPlan;

  /// Subscription status.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get ownerPlanActive;

  /// Subscription status.
  ///
  /// In en, this message translates to:
  /// **'Payment overdue'**
  String get ownerPlanPastDue;

  /// Subscription status.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get ownerPlanCancelled;

  /// Subscription status.
  ///
  /// In en, this message translates to:
  /// **'Trial ended'**
  String get ownerTrialEnded;

  /// On the owner's home.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Trial ends today} =1{1 day left in trial} other{{count} days left in trial}}'**
  String ownerTrialDays(int count);

  /// On the owner's home.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 invitation not answered yet} other{{count} invitations not answered yet}}'**
  String ownerInvitations(int count);

  /// On the owner's home.
  ///
  /// In en, this message translates to:
  /// **'{attended} of {marked} attended in the last 30 days'**
  String ownerAttendance(int attended, int marked);

  /// On the owner's home.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String ownerPercent(int percent);

  /// On the owner's home.
  ///
  /// In en, this message translates to:
  /// **'{used} of {max}'**
  String ownerUsage(int used, int max);

  /// Screen title and the + button of the courses list.
  ///
  /// In en, this message translates to:
  /// **'New course'**
  String get courseNew;

  /// Title of the screen that shows and changes a course.
  ///
  /// In en, this message translates to:
  /// **'Course'**
  String get courseEdit;

  /// Filter of the courses list.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get coursesActive;

  /// Filter of the courses list.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get coursesArchived;

  /// Read by screen readers while loading.
  ///
  /// In en, this message translates to:
  /// **'Loading courses'**
  String get coursesLoading;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No courses yet'**
  String get coursesEmpty;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No archived courses'**
  String get coursesArchivedEmpty;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get courseTitle;

  /// Field label: Hifz, Tajweed and so on.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get courseSubject;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Level (optional)'**
  String get courseLevel;

  /// Field label: the most students in each new class.
  ///
  /// In en, this message translates to:
  /// **'Students per class (optional)'**
  String get courseCapacity;

  /// Placeholder of the students per class field.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get courseNoLimit;

  /// Error under the students per class field.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to {max}.'**
  String courseCapacityRange(int max);

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get courseDescription;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Create course'**
  String get courseCreate;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get courseSave;

  /// Dialog text when leaving the form with changes.
  ///
  /// In en, this message translates to:
  /// **'The course hasn\'t been saved.'**
  String get courseDiscard;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Archive course'**
  String get courseArchive;

  /// Button on an archived course.
  ///
  /// In en, this message translates to:
  /// **'Make active again'**
  String get courseRestore;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Archive this course?'**
  String get courseArchiveTitle;

  /// Dialog text.
  ///
  /// In en, this message translates to:
  /// **'It gets no new classes. Its current classes go on.'**
  String get courseArchiveBody;

  /// Error when creating a course or making one active again.
  ///
  /// In en, this message translates to:
  /// **'Your plan has no room for another active course. Archive one first.'**
  String get coursePlanLimit;

  /// Subject of a course.
  ///
  /// In en, this message translates to:
  /// **'{category, select, hifz{Hifz} tajweed{Tajweed} arabic{Arabic} qaida{Qaida} fiqh{Fiqh} aqidah{Aqidah} seerah{Seerah} other{Other}}'**
  String courseCategory(String category);

  /// The search field.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Screen reader label.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get searchLoading;

  /// Search found nothing.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get searchNoResults;

  /// Heading above the classes found.
  ///
  /// In en, this message translates to:
  /// **'Classes'**
  String get searchClasses;

  /// Heading above the dated sessions found.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get searchSessions;

  /// Avatar in the top bar, for screen readers.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Banner on the tabs while the server cannot be reached.
  ///
  /// In en, this message translates to:
  /// **'Offline. Your work is saved on this device and sends later.'**
  String get offlineBanner;

  /// Pill beside the Markaz name in the dev flavor.
  ///
  /// In en, this message translates to:
  /// **'Dev'**
  String get environmentDev;

  /// Pill beside the Markaz name in the staging flavor.
  ///
  /// In en, this message translates to:
  /// **'Staging'**
  String get environmentStaging;

  /// Screen title and owner menu row: tutors, parents and invitations.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTitle;

  /// Filter on People.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get peopleParents;

  /// Filter on People.
  ///
  /// In en, this message translates to:
  /// **'Invitations'**
  String get peopleInvitations;

  /// Read by screen readers while loading.
  ///
  /// In en, this message translates to:
  /// **'Loading people'**
  String get peopleLoading;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No tutors yet'**
  String get peopleNoTutors;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No parents yet'**
  String get peopleNoParents;

  /// Empty list.
  ///
  /// In en, this message translates to:
  /// **'No open invitations'**
  String get peopleNoInvitations;

  /// Role of a person in the Markaz.
  ///
  /// In en, this message translates to:
  /// **'{role, select, tutor{Tutor} student{Student} parent{Parent} other{Owner}}'**
  String peopleRole(String role);

  /// Screen title and the button that opens it.
  ///
  /// In en, this message translates to:
  /// **'Invite someone'**
  String get inviteTitle;

  /// Field label over tutor, student, parent.
  ///
  /// In en, this message translates to:
  /// **'Invite as'**
  String get inviteRole;

  /// Field label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get inviteEmail;

  /// Field label: the student a parent is linked to.
  ///
  /// In en, this message translates to:
  /// **'Their child (optional)'**
  String get inviteChild;

  /// Button.
  ///
  /// In en, this message translates to:
  /// **'Send invitation'**
  String get inviteSend;

  /// Message after sending.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {email}'**
  String inviteSent(String email);

  /// Dialog text when leaving the form.
  ///
  /// In en, this message translates to:
  /// **'The invitation hasn\'t been sent.'**
  String get inviteDiscard;

  /// Error when inviting.
  ///
  /// In en, this message translates to:
  /// **'This person is already a member or has an open invitation.'**
  String get inviteConflict;

  /// Error when inviting a tutor.
  ///
  /// In en, this message translates to:
  /// **'Your plan has no room for another tutor.'**
  String get invitePlanLimit;

  /// Error when inviting.
  ///
  /// In en, this message translates to:
  /// **'Check the email address.'**
  String get inviteEmailInvalid;

  /// Under an open invitation.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String invitationExpires(String date);

  /// Under an invitation nobody accepted in time.
  ///
  /// In en, this message translates to:
  /// **'Expired {date}'**
  String invitationExpired(String date);

  /// Tooltip of the menu button.
  ///
  /// In en, this message translates to:
  /// **'Invitation options'**
  String get invitationActions;

  /// Menu item.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get invitationResend;

  /// Menu item and confirm button.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get invitationRevoke;

  /// Dialog title.
  ///
  /// In en, this message translates to:
  /// **'Revoke this invitation?'**
  String get invitationRevokeTitle;

  /// Dialog text.
  ///
  /// In en, this message translates to:
  /// **'The link in the email stops working.'**
  String get invitationRevokeBody;

  /// Message after revoking.
  ///
  /// In en, this message translates to:
  /// **'Invitation revoked'**
  String get invitationRevoked;

  /// Error when sending again or revoking.
  ///
  /// In en, this message translates to:
  /// **'This invitation is no longer open.'**
  String get invitationAnswered;

  /// Parent without a linked student.
  ///
  /// In en, this message translates to:
  /// **'No child linked'**
  String get parentNoChildren;

  /// Opens the list of students to link to this parent.
  ///
  /// In en, this message translates to:
  /// **'Link a student'**
  String get parentLink;

  /// Button that removes the link between parent and student.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get parentUnlink;

  /// Dialog title; the student's name.
  ///
  /// In en, this message translates to:
  /// **'Unlink {name}?'**
  String parentUnlinkTitle(String name);

  /// Dialog text.
  ///
  /// In en, this message translates to:
  /// **'This parent will no longer see the student, and tutors will no longer see them as a contact.'**
  String get parentUnlinkBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
