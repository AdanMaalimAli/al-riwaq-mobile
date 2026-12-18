// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الرواق';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabSchedule => 'الجدول';

  @override
  String get tabStudents => 'الطلاب';

  @override
  String get tabChats => 'المحادثات';

  @override
  String get tabMore => 'المزيد';

  @override
  String get homeGreeting => 'السلام عليكم';

  @override
  String get homeEmpty => 'ستظهر حصص اليوم هنا';

  @override
  String get scheduleTitle => 'الجدول';

  @override
  String get scheduleEmpty => 'سيظهر جدولك هنا';

  @override
  String get studentsTitle => 'طلابي';

  @override
  String get studentsEmpty => 'سيظهر طلاب حصصك هنا';

  @override
  String get chatsTitle => 'المحادثات';

  @override
  String get chatsEmpty => 'ستظهر المحادثات هنا';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get moreEmpty => 'الملف الشخصي والمكتبة والإعدادات';

  @override
  String get debugArabicSwitch => 'العربية / من اليمين لليسار (تصحيح)';

  @override
  String get errorNetwork => 'تعذّر الوصول إلى الرواق. تحقّق من اتصالك.';

  @override
  String get errorUnauthorized => 'انتهت جلستك. سجّل الدخول مرة أخرى.';

  @override
  String get errorForbidden => 'ليست لديك صلاحية للوصول إلى هذا.';

  @override
  String get errorNotFound => 'هذا العنصر لم يعد موجودًا.';

  @override
  String get errorServer =>
      'تعذّر على الخادم إتمام الطلب. حاول مرة أخرى بعد قليل.';

  @override
  String get errorUnexpected => 'حدث خطأ ما.';

  @override
  String get errorRetry => 'حاول مرة أخرى';
}
