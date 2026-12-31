// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => '⁧الرواق⁩';

  @override
  String get tabHome => '⁧الرئيسية⁩';

  @override
  String get tabSchedule => '⁧الجدول⁩';

  @override
  String get tabStudents => '⁧الطلاب⁩';

  @override
  String get tabChats => '⁧المحادثات⁩';

  @override
  String get tabMore => '⁧المزيد⁩';

  @override
  String homeGreeting(String name) {
    return '⁧السلام عليكم، $name⁩';
  }

  @override
  String get scheduleTitle => '⁧الجدول⁩';

  @override
  String get scheduleToday => '⁧اليوم⁩';

  @override
  String scheduleTodayDate(String date) {
    return '⁧اليوم · $date⁩';
  }

  @override
  String get schedulePreviousWeek => '⁧الأسبوع السابق⁩';

  @override
  String get scheduleNextWeek => '⁧الأسبوع التالي⁩';

  @override
  String get scheduleAddClass => '⁧إضافة حصة⁩';

  @override
  String get scheduleNoClasses => '⁧لا حصص في هذا اليوم⁩';

  @override
  String get scheduleLoading => '⁧جارٍ تحميل الجدول⁩';

  @override
  String scheduleDayHasClasses(String date) {
    return '⁧$date، فيه حصص⁩';
  }

  @override
  String scheduleClassCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString حصة',
      many: '$countString حصة',
      few: '$countString حصص',
      two: 'حصتان',
      one: 'حصة واحدة',
      zero: 'لا حصص',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String durationHours(int hours) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);

    return '⁧$hoursString س⁩';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧$hoursString س $minutesString د⁩';
  }

  @override
  String sessionInMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧بعد $minutesString د⁩';
  }

  @override
  String sessionInHours(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧بعد $hoursString س $minutesString د⁩';
  }

  @override
  String get sessionNow => '⁧الآن⁩';

  @override
  String get studentsTitle => '⁧طلابي⁩';

  @override
  String get studentsEmpty => '⁧سيظهر طلاب حصصك هنا⁩';

  @override
  String get chatsTitle => '⁧المحادثات⁩';

  @override
  String get chatsEmpty => '⁧ستظهر المحادثات هنا⁩';

  @override
  String get moreTitle => '⁧المزيد⁩';

  @override
  String get errorNetwork => '⁧تعذّر الوصول إلى الرواق. تحقّق من اتصالك.⁩';

  @override
  String get errorUnauthorized => '⁧انتهت جلستك. سجّل الدخول مرة أخرى.⁩';

  @override
  String get errorForbidden => '⁧ليست لديك صلاحية للوصول إلى هذا.⁩';

  @override
  String get errorNotFound => '⁧هذا العنصر لم يعد موجودًا.⁩';

  @override
  String get errorServer =>
      '⁧تعذّر على الخادم إتمام الطلب. حاول مرة أخرى بعد قليل.⁩';

  @override
  String get errorUnexpected => '⁧حدث خطأ ما.⁩';

  @override
  String get errorRetry => '⁧حاول مرة أخرى⁩';

  @override
  String userTitleUstadh(String name) {
    return '⁧الأستاذ $name⁩';
  }

  @override
  String userTitleUstadha(String name) {
    return '⁧الأستاذة $name⁩';
  }

  @override
  String userTitleSheikh(String name) {
    return '⁧الشيخ $name⁩';
  }

  @override
  String userTitleShaykha(String name) {
    return '⁧الشيخة $name⁩';
  }

  @override
  String get homeNotifications => '⁧الإشعارات⁩';

  @override
  String homeNextClassInMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧الحصة التالية · بعد $minutesString د⁩';
  }

  @override
  String homeNextClassInHours(int hours, int minutes) {
    final intl.NumberFormat hoursNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String hoursString = hoursNumberFormat.format(hours);
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧الحصة التالية · بعد $hoursString س $minutesString د⁩';
  }

  @override
  String get homeNextClassNow => '⁧الحصة التالية · الآن⁩';

  @override
  String get homeLiveNow => '⁧مباشر الآن⁩';

  @override
  String get classModeOnline => '⁧عبر الإنترنت⁩';

  @override
  String get classModeInPerson => '⁧حضوري⁩';

  @override
  String studentCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString طالب',
      many: '$countString طالبًا',
      few: '$countString طلاب',
      two: 'طالبان',
      one: 'طالب واحد',
      zero: 'لا طلاب',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String durationMinutes(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    return '⁧$minutesString د⁩';
  }

  @override
  String get homeStartClass => '⁧ابدأ الحصة⁩';

  @override
  String get homeOpenClass => '⁧افتح الحصة⁩';

  @override
  String get homeAttendance => '⁧الحضور⁩';

  @override
  String get homeStatClassesToday => '⁧حصص اليوم⁩';

  @override
  String get homeStatStudents => '⁧الطلاب⁩';

  @override
  String get homeStatToAssess => '⁧للتقييم⁩';

  @override
  String get homeTodaySchedule => '⁧جدول اليوم⁩';

  @override
  String get homeSeeAll => '⁧عرض الكل⁩';

  @override
  String get homeNoClassesToday => '⁧لا توجد حصص اليوم⁩';

  @override
  String get homeQuickActions => '⁧إجراءات سريعة⁩';

  @override
  String get homeLoading => '⁧جارٍ التحميل⁩';

  @override
  String get sessionDone => '⁧انتهت⁩';

  @override
  String get sessionNext => '⁧التالية⁩';

  @override
  String get sessionLater => '⁧لاحقًا⁩';

  @override
  String get sessionLive => '⁧مباشر⁩';

  @override
  String get sessionCancelled => '⁧أُلغيت⁩';

  @override
  String get sessionNotStarted => '⁧لم تبدأ⁩';

  @override
  String get quickAttendance => '⁧الحضور⁩';

  @override
  String get quickParents => '⁧أولياء الأمور⁩';

  @override
  String get classDetailTitle => '⁧الحصة⁩';

  @override
  String get attendanceTitle => '⁧الحضور⁩';

  @override
  String get screenComingSoon => '⁧هذه الشاشة قيد الإنشاء⁩';

  @override
  String get sessionScheduled => '⁧مجدولة⁩';

  @override
  String sessionCoveringFor(String name) {
    return '⁧أنت تنوب عن $name⁩';
  }

  @override
  String sessionCoveredBy(String name) {
    return '⁧$name ينوب في هذه الحصة⁩';
  }

  @override
  String sessionCoverOther(String substitute, String tutor) {
    return '⁧$substitute ينوب عن $tutor⁩';
  }

  @override
  String sessionCancelledReason(String reason) {
    return '⁧أُلغيت: $reason⁩';
  }

  @override
  String get sessionCancelledNoReason => '⁧أُلغيت هذه الحصة.⁩';

  @override
  String get sessionLessonPlan => '⁧خطة الدرس⁩';

  @override
  String get sessionNoLesson => '⁧لا يوجد درس مرتبط⁩';

  @override
  String get libraryPdf => '⁧PDF⁩';

  @override
  String get libraryAudio => '⁧صوت⁩';

  @override
  String get libraryVideo => '⁧فيديو⁩';

  @override
  String get libraryImage => '⁧صورة⁩';

  @override
  String get libraryLink => '⁧رابط⁩';

  @override
  String get sessionStudents => '⁧الطلاب⁩';

  @override
  String get sessionNewAssessment => '⁧تقييم جديد⁩';

  @override
  String get sessionWhiteboard => '⁧السبورة⁩';

  @override
  String get comingSoon => '⁧قريبًا⁩';

  @override
  String get sessionStart => '⁧ابدأ الحصة⁩';

  @override
  String get sessionEnd => '⁧إنهاء الحصة⁩';

  @override
  String get sessionEnded => '⁧انتهت الحصة⁩';

  @override
  String sessionStartOpensAt(String time) {
    return '⁧يمكنك البدء من $time⁩';
  }

  @override
  String sessionElapsed(String time) {
    return '⁧مباشر · $time⁩';
  }

  @override
  String get sessionOpenMeeting => '⁧فتح رابط الاجتماع⁩';

  @override
  String get sessionOpenLinkFailed => '⁧تعذّر فتح الرابط.⁩';

  @override
  String get sessionEndConfirmTitle => '⁧إنهاء الحصة؟⁩';

  @override
  String get sessionEndConfirmBody => '⁧ستُعلَّم الحصة كمنتهية للجميع.⁩';

  @override
  String get actionBack => '⁧رجوع⁩';

  @override
  String get actionCancel => '⁧إلغاء⁩';

  @override
  String get sessionStartFailed => '⁧تعذّر بدء الحصة.⁩';

  @override
  String get sessionEndFailed => '⁧تعذّر إنهاء الحصة.⁩';

  @override
  String sessionAttendanceSummary(int attended, int total) {
    final intl.NumberFormat attendedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String attendedString = attendedNumberFormat.format(attended);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '⁧حضر $attendedString من $totalString⁩';
  }

  @override
  String get sessionAttendanceNotTaken => '⁧لم يُسجَّل الحضور⁩';

  @override
  String get sessionLoading => '⁧جارٍ تحميل الحصة⁩';

  @override
  String get newAssessmentTitle => '⁧تقييم جديد⁩';

  @override
  String get attendanceLoading => '⁧جارٍ تحميل الحضور⁩';

  @override
  String get attendancePresent => '⁧حاضر⁩';

  @override
  String get attendanceAbsent => '⁧غائب⁩';

  @override
  String get attendanceLate => '⁧متأخر⁩';

  @override
  String attendanceCountPresent(int count) {
    return '⁧حاضر $count⁩';
  }

  @override
  String attendanceCountAbsent(int count) {
    return '⁧غائب $count⁩';
  }

  @override
  String attendanceCountLate(int count) {
    return '⁧متأخر $count⁩';
  }

  @override
  String attendanceCountNotMarked(int count) {
    return '⁧لم يُسجَّل $count⁩';
  }

  @override
  String attendanceCountExcused(int count) {
    return '⁧بعذر $count⁩';
  }

  @override
  String get attendanceToggleP => '⁧ح⁩';

  @override
  String get attendanceToggleA => '⁧غ⁩';

  @override
  String get attendanceToggleL => '⁧م⁩';

  @override
  String get attendanceMarkAllPresent => '⁧تسجيل الجميع حاضرين⁩';

  @override
  String get attendanceSearchHint => '⁧ابحث عن طالب⁩';

  @override
  String get attendanceNoMatches => '⁧لا يوجد طالب مطابق⁩';

  @override
  String get attendanceNoStudents => '⁧لا يوجد طلاب في هذه الحصة⁩';

  @override
  String get attendanceSave => '⁧حفظ الحضور⁩';

  @override
  String get attendanceSaved => '⁧تم الحفظ⁩';

  @override
  String get attendanceSavedOffline =>
      '⁧حُفظ دون اتصال، وستتم المزامنة لاحقًا⁩';

  @override
  String get attendanceSaveFailed => '⁧تعذّر حفظ الحضور.⁩';

  @override
  String get attendanceReadOnlyCancelled =>
      '⁧أُلغيت هذه الحصة، فلا يمكن تسجيل الحضور.⁩';

  @override
  String get attendanceReadOnlyNotYours =>
      '⁧للعرض فقط: يسجّل الحضورَ أستاذُ الحصة أو المالك.⁩';

  @override
  String attendanceReadOnlyWindow(int days) {
    return '⁧للعرض فقط: يمكن تعديل الحضور خلال $days أيام بعد الحصة.⁩';
  }

  @override
  String attendanceNoteTitle(String name) {
    return '⁧ملاحظة عن $name⁩';
  }

  @override
  String get attendanceNoteHint => '⁧مثلًا: تأخر 10 دقائق⁩';

  @override
  String get attendanceNoteSave => '⁧حفظ الملاحظة⁩';

  @override
  String get attendanceNoteClear => '⁧مسح⁩';

  @override
  String get attendanceNoteNeedsMark =>
      '⁧سجّل حضور الطالب أولًا، ثم أضف ملاحظة.⁩';

  @override
  String get attendanceAddNote => '⁧إضافة ملاحظة⁩';

  @override
  String get attendanceDiscardTitle => '⁧تجاهل التغييرات؟⁩';

  @override
  String get attendanceDiscardBody => '⁧لم تُحفظ تغييرات الحضور.⁩';

  @override
  String get attendanceKeepEditing => '⁧متابعة التعديل⁩';

  @override
  String get attendanceDiscard => '⁧تجاهل⁩';

  @override
  String get studentsLoading => '⁧جارٍ تحميل الطلاب⁩';

  @override
  String get studentsSearchHint => '⁧ابحث بالاسم⁩';

  @override
  String get studentsSearchClear => '⁧مسح البحث⁩';

  @override
  String get studentsNoMatches => '⁧لا يوجد طلاب مطابقون⁩';

  @override
  String get studentsFilterAll => '⁧الكل⁩';

  @override
  String get studentsLoadMoreFailed => '⁧تعذّر تحميل المزيد من الطلاب.⁩';

  @override
  String studentJuz(int juz) {
    return '⁧الجزء $juz⁩';
  }

  @override
  String studentPercent(int percent) {
    return '⁧$percent%⁩';
  }

  @override
  String studentPercentComplete(int percent) {
    return '⁧اكتمل $percent%⁩';
  }

  @override
  String get studentNoProgress => '⁧لا يوجد تقدّم بعد⁩';

  @override
  String get studentProfileTitle => '⁧الطالب⁩';

  @override
  String get studentProfileLoading => '⁧جارٍ تحميل بيانات الطالب⁩';

  @override
  String studentJoined(String month) {
    return '⁧انضم في $month⁩';
  }

  @override
  String get studentMessageParent => '⁧مراسلة ولي الأمر⁩';

  @override
  String get studentCallParent => '⁧الاتصال بولي الأمر⁩';

  @override
  String get studentCallFailed => '⁧تعذّر فتح تطبيق الهاتف.⁩';

  @override
  String get studentProgress => '⁧التقدّم⁩';

  @override
  String get studentCurrentPosition => '⁧الموضع الحالي⁩';

  @override
  String studentSurahAyah(String surah, int ayah) {
    return '⁧$surah، الآية $ayah⁩';
  }

  @override
  String get studentJuzCompleted => '⁧الأجزاء المكتملة⁩';

  @override
  String get studentAttendance30Days => '⁧الحضور خلال آخر 30 يومًا⁩';

  @override
  String get studentNoAttendance => '⁧لا يوجد حضور مسجّل خلال آخر 30 يومًا⁩';

  @override
  String get studentRecentAssessments => '⁧أحدث التقييمات⁩';

  @override
  String get studentAssessmentsTitle => '⁧التقييمات⁩';

  @override
  String get studentNoAssessments => '⁧لا توجد تقييمات بعد⁩';

  @override
  String get studentParent => '⁧ولي الأمر⁩';

  @override
  String get studentNoParent => '⁧لا يوجد ولي أمر مرتبط⁩';

  @override
  String get relationFather => '⁧الأب⁩';

  @override
  String get relationMother => '⁧الأم⁩';

  @override
  String get relationGuardian => '⁧الوصي⁩';

  @override
  String get gradeExcellent => '⁧ممتاز⁩';

  @override
  String get gradeGood => '⁧جيد⁩';

  @override
  String get gradeNeedsWork => '⁧يحتاج إلى تحسين⁩';

  @override
  String get assessmentRecitation => '⁧تلاوة⁩';

  @override
  String get assessmentMemorisation => '⁧حفظ⁩';

  @override
  String get assessmentWritten => '⁧تحريري⁩';

  @override
  String get assessmentOral => '⁧شفهي⁩';

  @override
  String get quickAssess => '⁧تقييم⁩';

  @override
  String get assessmentTitle => '⁧التقييم⁩';

  @override
  String get assessmentEditTitle => '⁧تعديل التقييم⁩';

  @override
  String get assessmentLoading => '⁧جارٍ تحميل التقييم⁩';

  @override
  String get assessmentStudent => '⁧الطالب⁩';

  @override
  String get assessmentChooseStudent => '⁧اختر طالبًا⁩';

  @override
  String get assessmentType => '⁧النوع⁩';

  @override
  String get assessmentPassage => '⁧السورة والآيات⁩';

  @override
  String get assessmentChooseSurah => '⁧اختر سورة⁩';

  @override
  String get assessmentSearchSurah => '⁧ابحث بالاسم أو الرقم⁩';

  @override
  String get assessmentNoSurah => '⁧بدون سورة⁩';

  @override
  String get assessmentNoSurahMatches => '⁧لا توجد سور مطابقة⁩';

  @override
  String get assessmentAyahFrom => '⁧من الآية⁩';

  @override
  String get assessmentAyahTo => '⁧إلى الآية⁩';

  @override
  String assessmentAyahRange(int count) {
    return '⁧أدخل رقمًا من 1 إلى $count⁩';
  }

  @override
  String get assessmentAyahNeedsFrom => '⁧أدخل الآية الأولى⁩';

  @override
  String get assessmentAyahOrder => '⁧يجب ألا تسبق الآية الأولى⁩';

  @override
  String get assessmentCriteria => '⁧التقييم من 1 إلى 5⁩';

  @override
  String get criterionTajweed => '⁧التجويد⁩';

  @override
  String get criterionMakharij => '⁧المخارج⁩';

  @override
  String get criterionFluency => '⁧الطلاقة⁩';

  @override
  String get criterionAccuracy => '⁧دقة الحفظ⁩';

  @override
  String criterionRating(String criterion, int score) {
    return '⁧$criterion، $score من 5⁩';
  }

  @override
  String get assessmentGrade => '⁧التقدير العام⁩';

  @override
  String get assessmentNotes => '⁧ملاحظات⁩';

  @override
  String get assessmentShare => '⁧مشاركة مع ولي الأمر⁩';

  @override
  String get assessmentSave => '⁧حفظ التقييم⁩';

  @override
  String get assessmentSaveFailed => '⁧تعذّر حفظ التقييم.⁩';

  @override
  String get assessmentReadOnly =>
      '⁧للعرض فقط: يمكن لمعلم حصة الطالب أو المالك تعديل هذا التقييم.⁩';

  @override
  String get assessmentDiscardBody => '⁧لم يُحفظ هذا التقييم.⁩';

  @override
  String get hifzTool => '⁧الحفظ⁩';

  @override
  String get hifzLog => '⁧سجل الحفظ⁩';

  @override
  String get hifzNothingToday => '⁧لم يُسجَّل شيء اليوم⁩';

  @override
  String get hifzAdd => '⁧إضافة سجل⁩';

  @override
  String hifzAddFor(String name) {
    return '⁧إضافة إلى سجل حفظ $name⁩';
  }

  @override
  String get hifzEditTitle => '⁧تعديل السجل⁩';

  @override
  String get hifzLoading => '⁧جارٍ تحميل سجل الحفظ⁩';

  @override
  String get hifzNew => '⁧حفظ جديد⁩';

  @override
  String get hifzRecent => '⁧مراجعة قريبة⁩';

  @override
  String get hifzOld => '⁧مراجعة بعيدة⁩';

  @override
  String get hifzNewShort => '⁧جديد⁩';

  @override
  String get hifzRecentShort => '⁧قريبة⁩';

  @override
  String get hifzOldShort => '⁧بعيدة⁩';

  @override
  String get hifzDate => '⁧التاريخ⁩';

  @override
  String get hifzToday => '⁧اليوم⁩';

  @override
  String get hifzMistakes => '⁧الأخطاء⁩';

  @override
  String hifzMistakesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ',
      many: '$count خطأً',
      few: '$count أخطاء',
      two: 'خطآن',
      one: 'خطأ واحد',
      zero: 'بلا أخطاء',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String get hifzMistakesLess => '⁧خطأ أقل⁩';

  @override
  String get hifzMistakesMore => '⁧خطأ إضافي⁩';

  @override
  String get hifzQuality => '⁧الجودة⁩';

  @override
  String get hifzNote => '⁧ملاحظة (اختيارية)⁩';

  @override
  String get hifzSave => '⁧حفظ⁩';

  @override
  String get hifzSaveAnother => '⁧حفظ وإضافة آخر⁩';

  @override
  String get hifzSaveFailed => '⁧تعذّر حفظ السجل.⁩';

  @override
  String get hifzDeleteFailed => '⁧تعذّر حذف السجل.⁩';

  @override
  String get hifzEmpty => '⁧لا توجد سجلات حفظ⁩';

  @override
  String get hifzLoadMoreFailed => '⁧تعذّر تحميل المزيد.⁩';

  @override
  String get hifzActions => '⁧تعديل أو حذف⁩';

  @override
  String get hifzNoStudents => '⁧لا يوجد طلاب في هذه الحصة⁩';

  @override
  String get actionEdit => '⁧تعديل⁩';

  @override
  String get actionDelete => '⁧حذف⁩';

  @override
  String get hifzDeleteTitle => '⁧حذف هذا السجل؟⁩';

  @override
  String get hifzDiscardBody => '⁧لم يُحفظ هذا السجل.⁩';

  @override
  String hifzReadOnlyWindow(int days) {
    return '⁧مضى على هذه الحصة أكثر من $days أيام، فلا يمكن إضافة السجلات أو تعديلها.⁩';
  }

  @override
  String get hifzReadOnlyFuture => '⁧يمكن إضافة السجلات في يوم الحصة.⁩';

  @override
  String get chatsParents => '⁧أولياء الأمور⁩';

  @override
  String get chatsGroups => '⁧الحلقات⁩';

  @override
  String get chatsSearchHint => '⁧ابحث في المحادثات⁩';

  @override
  String get chatsNoMatches => '⁧لا توجد محادثات مطابقة⁩';

  @override
  String get chatsLoading => '⁧جارٍ تحميل المحادثات⁩';

  @override
  String get chatsLoadMoreFailed => '⁧تعذّر تحميل المزيد من المحادثات.⁩';

  @override
  String chatsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة غير مقروءة',
      many: '$count رسالة غير مقروءة',
      few: '$count رسائل غير مقروءة',
      two: 'رسالتان غير مقروءتين',
      one: 'رسالة واحدة غير مقروءة',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String get chatsNoMessages => '⁧لا توجد رسائل بعد⁩';

  @override
  String get chatsYesterday => '⁧أمس⁩';

  @override
  String chatPreview(String name, String text) {
    return '⁧$name: $text⁩';
  }

  @override
  String get chatYou => '⁧أنت⁩';

  @override
  String get chatDeleted => '⁧حُذفت الرسالة⁩';

  @override
  String get chatAttachment => '⁧مرفق⁩';

  @override
  String get chatInputHint => '⁧اكتب رسالة⁩';

  @override
  String get chatSend => '⁧إرسال⁩';

  @override
  String get chatStatusPending => '⁧في انتظار الإرسال⁩';

  @override
  String get chatStatusSent => '⁧أُرسلت⁩';

  @override
  String get chatStatusRead => '⁧قُرئت⁩';

  @override
  String get chatSendFailed => '⁧تعذّر إرسال الرسالة.⁩';

  @override
  String get chatOpenFailed => '⁧تعذّر فتح المحادثة.⁩';

  @override
  String get chatLoadMoreFailed => '⁧تعذّر تحميل الرسائل الأقدم.⁩';

  @override
  String get chatChooseParent => '⁧إلى أيّ وليّ أمر؟⁩';

  @override
  String get moreTutor => '⁧معلّم⁩';

  @override
  String get moreOwner => '⁧مالك⁩';

  @override
  String get moreSwitchMarkaz => '⁧تغيير المركز⁩';

  @override
  String moreSwitchBlocked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر لم يُرسل بعد.',
      many: '$count عنصرًا لم يُرسل بعد.',
      few: '$count عناصر لم تُرسل بعد.',
      two: 'عنصران لم يُرسلا بعد.',
      one: 'عنصر واحد لم يُرسل بعد.',
    );
    return '⁧$_temp0 اتصل بالإنترنت ثم غيّر المركز.⁩';
  }

  @override
  String get moreMyClasses => '⁧حصصي⁩';

  @override
  String get moreLibrary => '⁧المكتبة الرقمية⁩';

  @override
  String get moreSettings => '⁧الإعدادات⁩';

  @override
  String get moreHelp => '⁧المساعدة والدعم⁩';

  @override
  String get moreSubscription => '⁧الاشتراك⁩';

  @override
  String get moreReports => '⁧التقارير⁩';

  @override
  String get signOut => '⁧تسجيل الخروج⁩';

  @override
  String get signOutTitle => '⁧هل تريد تسجيل الخروج؟⁩';

  @override
  String get signOutUnsyncedTitle => '⁧ستُحذف العناصر غير المرسلة⁩';

  @override
  String signOutUnsynced(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر محفوظ على هذا الجهاز لم يُرسل بعد.',
      many: '$count عنصرًا محفوظًا على هذا الجهاز لم يُرسل بعد.',
      few: '$count عناصر محفوظة على هذا الجهاز لم تُرسل بعد.',
      two: 'عنصران محفوظان على هذا الجهاز لم يُرسلا بعد.',
      one: 'عنصر واحد محفوظ على هذا الجهاز لم يُرسل بعد.',
    );
    return '⁧$_temp0 إذا سجّلت الخروج الآن فستفقدها. اتصل بالإنترنت أولًا للاحتفاظ بها.⁩';
  }

  @override
  String get signOutAnyway => '⁧حذف وتسجيل الخروج⁩';

  @override
  String get signIn => '⁧تسجيل الدخول⁩';

  @override
  String get classesEmpty => '⁧لا توجد حصص بعد⁩';

  @override
  String get classesLoading => '⁧جارٍ تحميل الحصص⁩';

  @override
  String get classSchedule => '⁧الجدول الأسبوعي⁩';

  @override
  String get classNoSchedule => '⁧لا توجد مواعيد أسبوعية⁩';

  @override
  String get libraryEmpty => '⁧لا توجد مواد في المكتبة⁩';

  @override
  String get libraryLoading => '⁧جارٍ تحميل المكتبة⁩';

  @override
  String get libraryLoadMoreFailed => '⁧تعذّر تحميل المزيد من المواد.⁩';

  @override
  String librarySizeMb(String size) {
    return '⁧$size م.ب⁩';
  }

  @override
  String librarySizeKb(String size) {
    return '⁧$size ك.ب⁩';
  }

  @override
  String get libraryViewerSoon => '⁧فتح الملفات سيتوفر قريبًا⁩';

  @override
  String notificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشعار غير مقروء',
      many: '$count إشعارًا غير مقروء',
      few: '$count إشعارات غير مقروءة',
      two: 'إشعاران غير مقروءين',
      one: 'إشعار واحد غير مقروء',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String get notificationsMarkAll => '⁧تعليم الكل كمقروء⁩';

  @override
  String get notificationsEmpty => '⁧لا توجد إشعارات⁩';

  @override
  String get notificationsLoading => '⁧جارٍ تحميل الإشعارات⁩';

  @override
  String get notificationsLoadMoreFailed =>
      '⁧تعذّر تحميل المزيد من الإشعارات.⁩';

  @override
  String get notificationUnread => '⁧غير مقروء⁩';

  @override
  String get notificationsReadFailed => '⁧تعذّر تعليمها كمقروءة.⁩';

  @override
  String get settingsLanguage => '⁧اللغة⁩';

  @override
  String get settingsLanguageDevice => '⁧لغة الجهاز⁩';

  @override
  String get settingsLanguageEnglish => '⁧English⁩';

  @override
  String get settingsLanguageArabic => '⁧العربية⁩';

  @override
  String get settingsNotifyStarting => '⁧اقتراب موعد الحصة⁩';

  @override
  String get settingsNotifyCancelled => '⁧إلغاء حصة⁩';

  @override
  String get settingsNotifyMessage => '⁧الرسائل الجديدة⁩';

  @override
  String get settingsNotifyJoined => '⁧انضمام طالب إلى حصة⁩';

  @override
  String get settingsSaveFailed => '⁧تعذّر حفظ الإعداد.⁩';

  @override
  String get settingsVersion => '⁧إصدار التطبيق⁩';

  @override
  String get helpFaq => '⁧أسئلة شائعة⁩';

  @override
  String get helpQ1 => '⁧كيف أبدأ حصة؟⁩';

  @override
  String get helpA1 =>
      '⁧افتح الحصة من الرئيسية أو الجدول واضغط «ابدأ الحصة». يعمل الزر قبل الموعد بـ15 دقيقة.⁩';

  @override
  String get helpQ2 => '⁧ماذا يحدث دون اتصال بالإنترنت؟⁩';

  @override
  String get helpA2 =>
      '⁧يُحفظ الحضور والتقييمات وسجلات الحفظ والرسائل على هذا الجهاز، وتُرسل عند عودة الاتصال.⁩';

  @override
  String get helpQ3 => '⁧هل يمكنني تصحيح الحضور أو سجل الحفظ؟⁩';

  @override
  String get helpA3 =>
      '⁧نعم، خلال 7 أيام. افتح الحصة لتعديل الحضور، واضغط مطولًا على سجل الحفظ لتعديله أو حذفه.⁩';

  @override
  String get helpQ4 => '⁧لماذا لا أستطيع مراسلة طالب؟⁩';

  @override
  String get helpA4 =>
      '⁧حمايةً للأطفال، يتواصل المعلّمون مع الطلاب في محادثات الحصص، ومع الأسر عبر أولياء الأمور.⁩';

  @override
  String get helpQ5 => '⁧من يمكنه إضافة الطلاب أو الحصص؟⁩';

  @override
  String get helpA5 => '⁧مالك المركز.⁩';

  @override
  String get helpContact => '⁧تواصل مع الدعم⁩';

  @override
  String get supportSubject => '⁧الموضوع⁩';

  @override
  String get supportMessage => '⁧الرسالة⁩';

  @override
  String get supportSend => '⁧إرسال⁩';

  @override
  String get supportSent => '⁧أُرسلت. سنرد عليك بالبريد الإلكتروني.⁩';

  @override
  String get supportFailed => '⁧تعذّر إرسال الرسالة.⁩';

  @override
  String get supportDiscard => '⁧لم تُرسل رسالتك.⁩';

  @override
  String get bannerPending => '⁧هذا المركز في انتظار الموافقة.⁩';

  @override
  String get bannerSuspended => '⁧هذا المركز موقوف.⁩';

  @override
  String get bannerPastDue =>
      '⁧الاشتراك متأخر السداد. يمكنك عرض كل شيء دون إجراء تغييرات.⁩';

  @override
  String get signInTagline => '⁧أدر مركزك من أي مكان⁩';

  @override
  String get signInHint => '⁧نرسل إليك رمزًا لمرة واحدة، دون كلمة مرور.⁩';

  @override
  String get signInIdentifier => '⁧البريد الإلكتروني⁩';

  @override
  String get signInContinue => '⁧متابعة⁩';

  @override
  String get signInNew => '⁧مستخدم جديد؟ أنشئ حسابًا⁩';

  @override
  String get signInHaveAccount => '⁧لدي حساب بالفعل⁩';

  @override
  String get signUpTitle => '⁧إنشاء حساب⁩';

  @override
  String get signUpFirstName => '⁧الاسم الأول⁩';

  @override
  String get signUpLastName => '⁧اسم العائلة⁩';

  @override
  String get signUpEmail => '⁧البريد الإلكتروني⁩';

  @override
  String get signUpPassword => '⁧كلمة المرور⁩';

  @override
  String signUpPasswordHelp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حرف على الأقل',
      many: '$count حرفًا على الأقل',
      few: '$count أحرف على الأقل',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String get codeTitle => '⁧أدخل الرمز⁩';

  @override
  String get codeSentEmail => '⁧أرسلنا رمزًا من 6 أرقام إلى هذا البريد:⁩';

  @override
  String get codeSentPhone => '⁧أرسلنا رمزًا من 6 أرقام إلى هذا الرقم:⁩';

  @override
  String get codeAuthenticator =>
      '⁧أدخل الرمز المكوّن من 6 أرقام من تطبيق المصادقة.⁩';

  @override
  String get codeVerify => '⁧تحقق⁩';

  @override
  String get codeResend => '⁧إرسال رمز جديد⁩';

  @override
  String get codeResent => '⁧أُرسل رمز جديد⁩';

  @override
  String get authNoAccount =>
      '⁧لا يوجد حساب بهذا البريد. تحقق منه أو أنشئ حسابًا.⁩';

  @override
  String get authAccountExists =>
      '⁧يوجد حساب بهذا البريد. سجّل الدخول بدلًا من ذلك.⁩';

  @override
  String get authInvalid => '⁧تحقق من البريد الإلكتروني.⁩';

  @override
  String get authCodeWrong => '⁧الرمز غير صحيح. تحقق منه وحاول مرة أخرى.⁩';

  @override
  String get authCodeExpired => '⁧لم يعد هذا الرمز صالحًا. أرسل رمزًا جديدًا.⁩';

  @override
  String get authPasswordLeaked =>
      '⁧ظهرت كلمة المرور هذه في تسريب بيانات. اختر كلمة أخرى.⁩';

  @override
  String get authPasswordWeak => '⁧اختر كلمة مرور أطول ويصعب تخمينها.⁩';

  @override
  String get authTooMany =>
      '⁧محاولات كثيرة. انتظر بضع دقائق ثم حاول مرة أخرى.⁩';

  @override
  String get startTitle => '⁧لا يوجد مركز بعد⁩';

  @override
  String get startNone => '⁧سيظهر مركزك هنا بعد إعداده لبريدك الإلكتروني.⁩';

  @override
  String get startCheckAgain => '⁧تحقق مرة أخرى⁩';

  @override
  String get startLoading => '⁧جارٍ فتح مركزك⁩';

  @override
  String get ownerToday => '⁧اليوم⁩';

  @override
  String get ownerYourMarkaz => '⁧مركزك⁩';

  @override
  String get ownerTodayClasses => '⁧حصص اليوم⁩';

  @override
  String get ownerTutors => '⁧المعلمون⁩';

  @override
  String get ownerCourses => '⁧الدورات⁩';

  @override
  String get ownerClasses => '⁧الفصول⁩';

  @override
  String get ownerPlan => '⁧باقتك⁩';

  @override
  String get ownerPlanActive => '⁧نشطة⁩';

  @override
  String get ownerPlanPastDue => '⁧الدفع متأخر⁩';

  @override
  String get ownerPlanCancelled => '⁧ملغاة⁩';

  @override
  String get ownerTrialEnded => '⁧انتهت الفترة التجريبية⁩';

  @override
  String ownerTrialDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count يوم في الفترة التجريبية',
      many: 'بقي $count يومًا في الفترة التجريبية',
      few: 'بقيت $count أيام في الفترة التجريبية',
      two: 'بقي يومان في الفترة التجريبية',
      one: 'بقي يوم واحد في الفترة التجريبية',
      zero: 'تنتهي الفترة التجريبية اليوم',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String ownerInvitations(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دعوة بلا رد',
      many: '$count دعوة بلا رد',
      few: '$count دعوات بلا رد',
      two: 'دعوتان بلا رد',
      one: 'دعوة واحدة بلا رد',
    );
    return '⁧$_temp0⁩';
  }

  @override
  String ownerAttendance(int attended, int marked) {
    return '⁧حضر $attended من $marked في آخر 30 يومًا⁩';
  }

  @override
  String ownerPercent(int percent) {
    return '⁧$percent%⁩';
  }

  @override
  String ownerUsage(int used, int max) {
    return '⁧$used من $max⁩';
  }

  @override
  String get courseNew => '⁧دورة جديدة⁩';

  @override
  String get courseEdit => '⁧الدورة⁩';

  @override
  String get coursesActive => '⁧النشطة⁩';

  @override
  String get coursesArchived => '⁧المؤرشفة⁩';

  @override
  String get coursesLoading => '⁧جارٍ تحميل الدورات⁩';

  @override
  String get coursesEmpty => '⁧لا توجد دورات بعد⁩';

  @override
  String get coursesArchivedEmpty => '⁧لا توجد دورات مؤرشفة⁩';

  @override
  String get courseTitle => '⁧الاسم⁩';

  @override
  String get courseSubject => '⁧المادة⁩';

  @override
  String get courseLevel => '⁧المستوى (اختياري)⁩';

  @override
  String get courseCapacity => '⁧عدد الطلاب في الفصل (اختياري)⁩';

  @override
  String get courseNoLimit => '⁧بلا حد⁩';

  @override
  String courseCapacityRange(int max) {
    return '⁧أدخل رقمًا من 1 إلى $max.⁩';
  }

  @override
  String get courseDescription => '⁧الوصف (اختياري)⁩';

  @override
  String get courseCreate => '⁧إنشاء الدورة⁩';

  @override
  String get courseSave => '⁧حفظ⁩';

  @override
  String get courseDiscard => '⁧لم تُحفظ الدورة.⁩';

  @override
  String get courseArchive => '⁧أرشفة الدورة⁩';

  @override
  String get courseRestore => '⁧إعادة التنشيط⁩';

  @override
  String get courseArchiveTitle => '⁧أرشفة هذه الدورة؟⁩';

  @override
  String get courseArchiveBody =>
      '⁧لن تُضاف إليها فصول جديدة، وتستمر فصولها الحالية.⁩';

  @override
  String get coursePlanLimit =>
      '⁧لا تتسع باقتك لدورة نشطة أخرى. أرشف دورة أولًا.⁩';

  @override
  String courseCategory(String category) {
    String _temp0 = intl.Intl.selectLogic(category, {
      'hifz': 'الحفظ',
      'tajweed': 'التجويد',
      'arabic': 'اللغة العربية',
      'qaida': 'القاعدة',
      'fiqh': 'الفقه',
      'aqidah': 'العقيدة',
      'seerah': 'السيرة',
      'other': 'أخرى',
    });
    return '⁧$_temp0⁩';
  }

  @override
  String get search => '⁧بحث⁩';

  @override
  String get searchLoading => '⁧جارٍ البحث⁩';

  @override
  String get searchNoResults => '⁧لا توجد نتائج⁩';

  @override
  String get searchClasses => '⁧الحلقات⁩';

  @override
  String get searchSessions => '⁧الحصص⁩';

  @override
  String get profile => '⁧الملف الشخصي⁩';

  @override
  String get offlineBanner =>
      '⁧لا يوجد اتصال. عملك محفوظ على هذا الجهاز وسيُرسل لاحقًا.⁩';

  @override
  String get environmentDev => '⁧تطوير⁩';

  @override
  String get environmentStaging => '⁧اختبار⁩';

  @override
  String get peopleTitle => '⁧الأشخاص⁩';

  @override
  String get peopleParents => '⁧أولياء الأمور⁩';

  @override
  String get peopleInvitations => '⁧الدعوات⁩';

  @override
  String get peopleLoading => '⁧جارٍ تحميل الأشخاص⁩';

  @override
  String get peopleNoTutors => '⁧لا يوجد معلمون بعد⁩';

  @override
  String get peopleNoParents => '⁧لا يوجد أولياء أمور بعد⁩';

  @override
  String get peopleNoInvitations => '⁧لا توجد دعوات مفتوحة⁩';

  @override
  String peopleRole(String role) {
    String _temp0 = intl.Intl.selectLogic(role, {
      'tutor': 'معلم',
      'student': 'طالب',
      'parent': 'ولي أمر',
      'other': 'مالك',
    });
    return '⁧$_temp0⁩';
  }

  @override
  String get inviteTitle => '⁧دعوة شخص⁩';

  @override
  String get inviteRole => '⁧الدعوة بصفة⁩';

  @override
  String get inviteEmail => '⁧البريد الإلكتروني⁩';

  @override
  String get inviteChild => '⁧الابن أو الابنة (اختياري)⁩';

  @override
  String get inviteSend => '⁧إرسال الدعوة⁩';

  @override
  String inviteSent(String email) {
    return '⁧أُرسلت الدعوة إلى $email⁩';
  }

  @override
  String get inviteDiscard => '⁧لم تُرسل الدعوة.⁩';

  @override
  String get inviteConflict => '⁧هذا الشخص عضو بالفعل أو لديه دعوة مفتوحة.⁩';

  @override
  String get invitePlanLimit => '⁧لا تتسع باقتك لمعلم آخر.⁩';

  @override
  String get inviteEmailInvalid => '⁧تحقق من البريد الإلكتروني.⁩';

  @override
  String invitationExpires(String date) {
    return '⁧تنتهي في $date⁩';
  }

  @override
  String invitationExpired(String date) {
    return '⁧انتهت في $date⁩';
  }

  @override
  String get invitationActions => '⁧خيارات الدعوة⁩';

  @override
  String get invitationResend => '⁧إرسال مرة أخرى⁩';

  @override
  String get invitationRevoke => '⁧إلغاء الدعوة⁩';

  @override
  String get invitationRevokeTitle => '⁧إلغاء هذه الدعوة؟⁩';

  @override
  String get invitationRevokeBody =>
      '⁧سيتوقف الرابط المرسل في البريد عن العمل.⁩';

  @override
  String get invitationRevoked => '⁧أُلغيت الدعوة⁩';

  @override
  String get invitationAnswered => '⁧لم تعد هذه الدعوة مفتوحة.⁩';

  @override
  String get parentNoChildren => '⁧لا يوجد ابن مرتبط⁩';

  @override
  String get parentLink => '⁧ربط طالب⁩';

  @override
  String get parentUnlink => '⁧إلغاء الربط⁩';

  @override
  String parentUnlinkTitle(String name) {
    return '⁧إلغاء ربط $name؟⁩';
  }

  @override
  String get parentUnlinkBody =>
      '⁧لن يتمكن ولي الأمر من رؤية الطالب، ولن يظهر للمعلمين جهةَ اتصال.⁩';
}
