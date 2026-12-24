/// Surah names and juz boundaries. The API sends only numbers (surah
/// 1–114); names come from here.
library;

/// Name of [surah] (1–114): Arabic script for Arabic, transliterated
/// otherwise.
String surahName(int surah, String languageCode) =>
    (languageCode == 'ar' ? _arabic : _latin)[surah - 1];

/// The juz (1–30) that contains [surah]:[ayah].
int juzOf(int surah, int ayah) =>
    _juzStarts.lastIndexWhere(
      (start) => start.$1 < surah || (start.$1 == surah && start.$2 <= ayah),
    ) +
    1;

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
