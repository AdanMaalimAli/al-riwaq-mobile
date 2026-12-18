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
  String get homeGreeting => 'Assalamu alaikum';

  @override
  String get homeEmpty => 'Today\'s classes will appear here';

  @override
  String get scheduleTitle => 'Schedule';

  @override
  String get scheduleEmpty => 'Your timetable will appear here';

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
  String get debugArabicSwitch => 'Arabic / RTL (debug)';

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
}
