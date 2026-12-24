/// Surah names and juz boundaries. The API sends only numbers (surah
/// 1–114); names come from here.
library;

/// Name of [surah] (1–114): Arabic script for Arabic, transliterated
/// otherwise.
String surahName(int surah, String languageCode) =>
    (languageCode == 'ar' ? _arabic : _latin)[surah - 1];

/// "An-Naba 1–16", "An-Naba 5" for one ayah, or the name alone.
String passageLabel(
  int surah,
  int? ayahFrom,
  int? ayahTo,
  String languageCode,
) {
  final name = surahName(surah, languageCode);
  if (ayahFrom == null) return name;
  return ayahTo == null || ayahTo == ayahFrom
      ? '$name $ayahFrom'
      : '$name $ayahFrom–$ayahTo';
}

/// Number of ayat in each juz; index 0 is juz 1.
final List<int> juzAyahCounts = () {
  final counts = List.filled(30, 0);
  for (var s = 1; s <= 114; s++) {
    for (var a = 1; a <= ayahCount(s); a++) {
      counts[juzOf(s, a) - 1]++;
    }
  }
  return List<int>.unmodifiable(counts);
}();

/// What is wrong with an ayah field.
enum AyahError {
  /// Not between 1 and the surah's last ayah.
  outOfRange,

  /// An end without a start.
  needsFrom,

  /// The range ends before it starts.
  beforeFrom,
}

/// Checks a range typed in a form; nothing is wrong with empty fields.
({AyahError? from, AyahError? to}) checkAyahRange(
  int? surah,
  int? from,
  int? to,
) {
  bool outside(int ayah) =>
      surah != null && (ayah < 1 || ayah > ayahCount(surah));
  return (
    from: from != null && outside(from) ? AyahError.outOfRange : null,
    to: switch (to) {
      null => null,
      _ when outside(to) => AyahError.outOfRange,
      _ when from == null => AyahError.needsFrom,
      _ when to < from => AyahError.beforeFrom,
      _ => null,
    },
  );
}

/// The juz (1–30) that contains [surah]:[ayah].
int juzOf(int surah, int ayah) =>
    _juzStarts.lastIndexWhere(
      (start) => start.$1 < surah || (start.$1 == surah && start.$2 <= ayah),
    ) +
    1;

/// Number of ayat in [surah] (1–114).
int ayahCount(int surah) => _ayahCounts[surah - 1];

/// Surah numbers whose number, transliterated or Arabic name matches
/// [query], ignoring case, punctuation and hamza forms.
List<int> searchSurahs(String query) {
  final q = _searchable(query);
  return [
    for (var s = 1; s <= 114; s++)
      if (q.isEmpty ||
          '$s' == q ||
          _searchable(_latin[s - 1]).contains(q) ||
          _searchable(_arabic[s - 1]).contains(q))
        s,
  ];
}

String _searchable(String text) => text
    .toLowerCase()
    .replaceAll(RegExp('[أإآ]'), 'ا')
    .replaceAll(RegExp(r"[\s'’-]"), '');

/// Hafs numbering, 6236 in all.
const _ayahCounts = [
  7, 286, 200, 176, 120, 165, 206, 75, 129, 109, //
  123, 111, 43, 52, 99, 128, 111, 110, 98, 135, //
  112, 78, 118, 64, 77, 227, 93, 88, 69, 60, //
  34, 30, 73, 54, 45, 83, 182, 88, 75, 85, //
  54, 53, 89, 59, 37, 35, 38, 29, 18, 45, //
  60, 49, 62, 55, 78, 96, 29, 22, 24, 13, //
  14, 11, 11, 18, 12, 12, 30, 52, 52, 44, //
  28, 28, 20, 56, 40, 31, 50, 40, 46, 42, //
  29, 19, 36, 25, 22, 17, 19, 26, 30, 20, //
  15, 21, 11, 8, 8, 19, 5, 8, 8, 11, //
  11, 8, 3, 9, 5, 4, 7, 3, 6, 3, //
  5, 4, 5, 6, //
];

/// First (surah, ayah) of each juz.
const _juzStarts = [
  (1, 1), (2, 142), (2, 253), (3, 93), (4, 24), (4, 148), //
  (5, 82), (6, 111), (7, 88), (8, 41), (9, 93), (11, 6), //
  (12, 53), (15, 1), (17, 1), (18, 75), (21, 1), (23, 1), //
  (25, 21), (27, 56), (29, 46), (33, 31), (36, 28), (39, 32), //
  (41, 47), (46, 1), (51, 31), (58, 1), (67, 1), (78, 1), //
];

const _latin = [
  'Al-Fatihah', 'Al-Baqarah', "Ali 'Imran", 'An-Nisa', "Al-Ma'idah", //
  "Al-An'am", "Al-A'raf", 'Al-Anfal', 'At-Tawbah', 'Yunus', //
  'Hud', 'Yusuf', "Ar-Ra'd", 'Ibrahim', 'Al-Hijr', //
  'An-Nahl', 'Al-Isra', 'Al-Kahf', 'Maryam', 'Ta-Ha', //
  'Al-Anbiya', 'Al-Hajj', "Al-Mu'minun", 'An-Nur', 'Al-Furqan', //
  "Ash-Shu'ara", 'An-Naml', 'Al-Qasas', "Al-'Ankabut", 'Ar-Rum', //
  'Luqman', 'As-Sajdah', 'Al-Ahzab', 'Saba', 'Fatir', //
  'Ya-Sin', 'As-Saffat', 'Sad', 'Az-Zumar', 'Ghafir', //
  'Fussilat', 'Ash-Shura', 'Az-Zukhruf', 'Ad-Dukhan', 'Al-Jathiyah', //
  'Al-Ahqaf', 'Muhammad', 'Al-Fath', 'Al-Hujurat', 'Qaf', //
  'Adh-Dhariyat', 'At-Tur', 'An-Najm', 'Al-Qamar', 'Ar-Rahman', //
  "Al-Waqi'ah", 'Al-Hadid', 'Al-Mujadila', 'Al-Hashr', 'Al-Mumtahanah', //
  'As-Saff', "Al-Jumu'ah", 'Al-Munafiqun', 'At-Taghabun', 'At-Talaq', //
  'At-Tahrim', 'Al-Mulk', 'Al-Qalam', 'Al-Haqqah', "Al-Ma'arij", //
  'Nuh', 'Al-Jinn', 'Al-Muzzammil', 'Al-Muddaththir', 'Al-Qiyamah', //
  'Al-Insan', 'Al-Mursalat', 'An-Naba', "An-Nazi'at", 'Abasa', //
  'At-Takwir', 'Al-Infitar', 'Al-Mutaffifin', 'Al-Inshiqaq', 'Al-Buruj', //
  'At-Tariq', "Al-A'la", 'Al-Ghashiyah', 'Al-Fajr', 'Al-Balad', //
  'Ash-Shams', 'Al-Layl', 'Ad-Duha', 'Ash-Sharh', 'At-Tin', //
  'Al-Alaq', 'Al-Qadr', 'Al-Bayyinah', 'Az-Zalzalah', "Al-'Adiyat", //
  "Al-Qari'ah", 'At-Takathur', 'Al-Asr', 'Al-Humazah', 'Al-Fil', //
  'Quraysh', "Al-Ma'un", 'Al-Kawthar', 'Al-Kafirun', 'An-Nasr', //
  'Al-Masad', 'Al-Ikhlas', 'Al-Falaq', 'An-Nas', //
];

const _arabic = [
  'الفاتحة', 'البقرة', 'آل عمران', 'النساء', 'المائدة', //
  'الأنعام', 'الأعراف', 'الأنفال', 'التوبة', 'يونس', //
  'هود', 'يوسف', 'الرعد', 'إبراهيم', 'الحجر', //
  'النحل', 'الإسراء', 'الكهف', 'مريم', 'طه', //
  'الأنبياء', 'الحج', 'المؤمنون', 'النور', 'الفرقان', //
  'الشعراء', 'النمل', 'القصص', 'العنكبوت', 'الروم', //
  'لقمان', 'السجدة', 'الأحزاب', 'سبأ', 'فاطر', //
  'يس', 'الصافات', 'ص', 'الزمر', 'غافر', //
  'فصلت', 'الشورى', 'الزخرف', 'الدخان', 'الجاثية', //
  'الأحقاف', 'محمد', 'الفتح', 'الحجرات', 'ق', //
  'الذاريات', 'الطور', 'النجم', 'القمر', 'الرحمن', //
  'الواقعة', 'الحديد', 'المجادلة', 'الحشر', 'الممتحنة', //
  'الصف', 'الجمعة', 'المنافقون', 'التغابن', 'الطلاق', //
  'التحريم', 'الملك', 'القلم', 'الحاقة', 'المعارج', //
  'نوح', 'الجن', 'المزمل', 'المدثر', 'القيامة', //
  'الإنسان', 'المرسلات', 'النبأ', 'النازعات', 'عبس', //
  'التكوير', 'الانفطار', 'المطففين', 'الانشقاق', 'البروج', //
  'الطارق', 'الأعلى', 'الغاشية', 'الفجر', 'البلد', //
  'الشمس', 'الليل', 'الضحى', 'الشرح', 'التين', //
  'العلق', 'القدر', 'البينة', 'الزلزلة', 'العاديات', //
  'القارعة', 'التكاثر', 'العصر', 'الهمزة', 'الفيل', //
  'قريش', 'الماعون', 'الكوثر', 'الكافرون', 'النصر', //
  'المسد', 'الإخلاص', 'الفلق', 'الناس', //
];
