// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get subtitle => 'Teka-teki logika bintang dan bulan';

  @override
  String get play => 'Main';

  @override
  String get continueGame => 'Lanjutkan';

  @override
  String get howToPlay => 'Cara bermain';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Kembali';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Main · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Lanjutkan · Level $n';
  }

  @override
  String get levels => 'Level';

  @override
  String get levelNotSolved => 'Belum terpecahkan';

  @override
  String get levelNoRecord =>
      'Level ini belum punya rekor. Selesaikan sekali lagi untuk melihatnya di sini.';

  @override
  String get recordTime => 'Waktu terbaik';

  @override
  String get recordMoves => 'Langkah tersedikit';

  @override
  String get recordNoHints => 'Tanpa petunjuk';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get cancel => 'Batal';

  @override
  String get abandonTitle => 'Level belum selesai';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Level $unfinished belum selesai. Tinggalkan dan buka level $next? Kemajuan di level yang belum selesai akan hilang.';
  }

  @override
  String get challenge => 'Tantangan ✦';

  @override
  String get challengeBody =>
      'Level ini butuh sedikit lebih banyak berpikir: kamu mungkin perlu melihat satu baris atau kolom sekaligus.';

  @override
  String get time => 'Waktu';

  @override
  String get moves => 'Langkah';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Petunjuk';

  @override
  String get winTitle => 'Teka-teki terpecahkan';

  @override
  String get nextLevel => 'Level berikutnya';

  @override
  String get mainMenu => 'Menu utama';

  @override
  String get hint => 'Petunjuk';

  @override
  String get hintTitle => 'Petunjuk';

  @override
  String get hintMistakeTitle => 'Ada kesalahan';

  @override
  String get applyHint => 'Pasang';

  @override
  String get clearCell => 'Kosongkan';

  @override
  String get close => 'Tutup';

  @override
  String get undo => 'Urungkan';

  @override
  String get restart => 'Ulangi';

  @override
  String get rewind => 'Tanpa salah';

  @override
  String get dust => 'Debu bintang';

  @override
  String get token => 'Token';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Toko';

  @override
  String get shopThemes => 'Tema';

  @override
  String get shopStars => 'Bintang';

  @override
  String get shopMoons => 'Bulan';

  @override
  String get shopColors => 'Warna';

  @override
  String get helpers => 'Bantuan';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Petunjuk',
      'undo': 'Urungkan',
      'other': 'Tanpa salah',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Menunjukkan langkah berikutnya dan alasannya; jika papan punya kesalahan, itu dulu.',
      'undo': 'Mengurungkan langkah terakhirmu.',
      'other': 'Mengembalikan papan ke saat terakhir benar semua dan mengurungkan langkah sesudahnya.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Punyamu: $n';
  }

  @override
  String get all => 'Semua';

  @override
  String get confirmPurchase => 'Pembelian';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Beli · $count × $name · $price debu';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name seharga $price debu bintang. Konfirmasi?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name ditambahkan.';
  }

  @override
  String get colorFor => 'Warna:';

  @override
  String get forStars => 'Bintang';

  @override
  String get forMoons => 'Bulan';

  @override
  String get usedOnStars => 'di bintang';

  @override
  String get usedOnMoons => 'di bulan';

  @override
  String usedOn(String where) {
    return 'Dipakai $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'bulan',
      'other': 'bintang',
    });
    return 'Warna ini dipakai di $_temp0. Bintang dan bulan tidak boleh berwarna sama.';
  }

  @override
  String get inventory => 'Inventaris';

  @override
  String get inUse => 'Dipakai';

  @override
  String get owned => 'Dimiliki';

  @override
  String get use => 'Pakai';

  @override
  String buyFor(int price) {
    return 'Beli · $price debu bintang';
  }

  @override
  String get bought => 'Dibeli dan dipakai.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Tampilan: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Malam',
      'sunset': 'Senja',
      'ocean': 'Samudra',
      'forest': 'Hutan',
      'lavender': 'Lavender',
      'aurora': 'Cahaya utara',
      'desert': 'Gurun',
      'glacier': 'Gletser',
      'nebula': 'Galaksi',
      'coral': 'Terumbu',
      'midnight': 'Tengah malam',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Matahari',
      'nova': 'Kilau',
      'polar': 'Bintang kutub',
      'vega': 'Vega',
      'halo': 'Lingkaran cahaya',
      'aurora': 'Subuh',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Bara',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Fajar',
      'pulse': 'Denyut',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Nyala',
      'arctic': 'Embun beku',
      'lotus': 'Teratai',
      'ion': 'Ion',
      'crown': 'Mahkota',
      'echo': 'Gema',
      'orbit': 'Orbit',
      'radiant': 'Pancaran',
      'solstice': 'Titik balik',
      'mirage': 'Fatamorgana',
      'nebula': 'Nebula',
      'photon': 'Foton',
      'celeste': 'Langit',
      'equinox': 'Ekuinoks',
      'lumen': 'Cahaya',
      'quasar': 'Kuasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sabit',
      'dusk': 'Petang',
      'eclipse': 'Gerhana',
      'tide': 'Pasang',
      'selene': 'Purnama',
      'noctis': 'Kegelapan',
      'crescent': 'Kawah',
      'velvet': 'Beludru',
      'indigo': 'Biru malam',
      'twilight': 'Sore',
      'dream': 'Mimpi',
      'misty': 'Berkabut',
      'opal': 'Opal',
      'bluehour': 'Jam biru',
      'iris': 'Iris',
      'astral': 'Berbintang',
      'rosemoon': 'Bulan mawar',
      'coral': 'Koral',
      'blush': 'Rona',
      'amethyst': 'Kecubung',
      'lavender': 'Marmer',
      'marine': 'Laut',
      'lagoon': 'Teluk',
      'mint': 'Angin sepoi',
      'jade': 'Giok',
      'pearl': 'Mutiara',
      'frost': 'Bunga es',
      'silver': 'Perak',
      'cloud': 'Kapas',
      'moonstone': 'Batu bulan',
      'horizon': 'Cakrawala',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Emas',
      'cb692f6': 'Ungu',
      'cfde047': 'Lemon',
      'cfbbf24': 'Bunga matahari',
      'cf59e0b': 'Amber',
      'cd97706': 'Madu',
      'cfdba74': 'Persik',
      'cfb923c': 'Jeruk keprok',
      'cf97316': 'Oranye',
      'cff8a5b': 'Salem',
      'cfb7185': 'Mawar',
      'cfda4af': 'Merah muda pudar',
      'cf472b6': 'Merah muda',
      'cf0abfc': 'Anggrek',
      'ce879f9': 'Fusia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Kecubung',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Anggur',
      'ca5b4fc': 'Awan',
      'c818cf8': 'Tapak dara',
      'c7c83fd': 'Iris',
      'c6366f1': 'Nila',
      'c93c5fd': 'Biru es',
      'c60a5fa': 'Biru langit',
      'c38bdf8': 'Laut',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akuamarin',
      'c22d3ee': 'Pirus',
      'c5eead4': 'Hijau air',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Hijau toska',
      'c6ee7b7': 'Mint',
      'c86efac': 'Tunas',
      'ca3e635': 'Jeruk nipis',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Hijau teh',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x debu bintang · Tonton iklan';

  @override
  String dustAdOffer(int dust) {
    return 'Tonton iklan +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Kamu mendapat +$dust debu bintang.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Hadiah dilipatgandakan: +$dust debu bintang.';
  }

  @override
  String get adUnavailable =>
      'Iklan tidak bisa dimuat sekarang. Coba lagi sebentar lagi.';

  @override
  String get privacyOptions => 'Opsi privasi';

  @override
  String get notEnoughDust =>
      'Debu bintangmu tidak cukup. Selesaikan level untuk mendapat lebih banyak.';

  @override
  String get noMistakes =>
      'Tidak ada kesalahan, papanmu sudah di jalur yang benar.';

  @override
  String get alreadyChecked =>
      'Kamu sudah memeriksa papan ini. Buat langkah baru dulu.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust debu bintang · Petunjuk: $hintTokens · Urungkan: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Petunjuk +$hints, Urungkan +$undos';
  }

  @override
  String get settings => 'Pengaturan';

  @override
  String get sfxVolume => 'Efek suara';

  @override
  String get darkTheme => 'Tema gelap';

  @override
  String get vibration => 'Getaran';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSoon => 'Segera hadir';

  @override
  String get backToMenu => 'Kembali ke menu utama';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versi $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Buka tutorial';

  @override
  String get skip => 'Lewati';

  @override
  String get start => 'Mulai';

  @override
  String get tutorialWrong => 'Belum, ketuk sekali lagi.';

  @override
  String get tutorialWell => 'Hebat!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ketuk untuk memasang',
      'pair': 'Paling banyak dua berdampingan',
      'lineFull': 'Setengah bintang, setengah bulan',
      'constraint': 'Tanda = dan ×',
      'other': 'Kamu siap!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Setiap ketukan pada kotak mengubahnya: kosong → bintang → bulan. Pasang bintang di kotak yang bersinar.',
      'pair': 'Dalam satu baris atau kolom tidak boleh ada tiga simbol sama berdampingan. Kalau buntu, Petunjuk membantu: tekan tombol Petunjuk di bawah.',
      'lineFull': 'Setiap baris dan kolom punya 3 bintang dan 3 bulan. Di baris ini tidak sengaja ada bulan keempat. Urungkan membatalkan langkah terakhirmu: tekan tombol Urungkan.',
      'constraint': 'Kotak yang dihubungkan = sama, yang dihubungkan × berbeda. Dua langkah terakhirmu ada yang salah. Tanpa salah mengembalikan papan ke saat terakhir benar semua: tekan tombol Tanpa salah.',
      'other': 'Setiap teka-teki bisa dipecahkan dengan logika saja, tanpa menebak. Petunjuk, Urungkan, dan Tanpa salah menemanimu di setiap level. Selamat bermain!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Petunjuk menunjukkan langkah berikutnya dan alasannya: bulan ketiga tidak boleh di samping dua bulan yang ditandai. Pasang bintang di kotak yang bersinar.',
      'lineFull': 'Bulan sudah diurungkan. Baris ini sudah punya 3 bulan; apa isi kotak terakhir?',
      'constraint': 'Langkah yang salah sudah diurungkan. Kotak tetangga berisi bulan dan di antaranya ada =; apa isi kotak yang bersinar?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Bantuan dan hadiah';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Di setiap level kamu punya gratis: petunjuk $hints, urungkan $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Setiap $every level, saat pertama kali selesai, kamu mendapat petunjuk +$hints dan urungkan +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Setelah jatah gratis dan token habis, bantuan dibayar dengan debu bintang: petunjuk $hint, urungkan $undo, Tanpa salah $rewind. Kamu juga bisa membelinya lebih dulu di tab Bantuan di toko.';
  }

  @override
  String get helperRuleCheck =>
      'Tanpa salah tidak memeriksa papan yang sama dua kali; buat langkah baru sebelum memakainya lagi.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Menyelesaikan level baru pertama kali memberi $reward debu bintang, dan +$bonus lagi tanpa petunjuk. Tantangan memberi $multiplier kali lipat.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Terpecahkan';

  @override
  String get statBest => 'Waktu terbaik';

  @override
  String get statAverage => 'Rata-rata';

  @override
  String get statNoHints => 'Terpecahkan tanpa petunjuk';

  @override
  String get statLevel => 'Level saat ini';

  @override
  String get statTotal => 'Total waktu';

  @override
  String get statHintsUsed => 'Petunjuk dipakai';

  @override
  String get statFewestMoves => 'Langkah tersedikit';

  @override
  String get statAverageMoves => 'Rata-rata langkah';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Rekor baru!';

  @override
  String get record => 'Rekor';

  @override
  String get statsEmpty =>
      'Belum ada level yang terpecahkan. Statistikmu akan muncul di sini setelah level pertama.';

  @override
  String get rule1 =>
      'Isi setiap kotak dengan bintang atau bulan. Setiap ketukan mengubahnya: kosong → bintang → bulan → kosong.';

  @override
  String get rule2 =>
      'Dalam satu baris atau kolom paling banyak dua simbol sama boleh berdampingan.';

  @override
  String get rule3 => 'Setiap baris dan kolom punya 3 bintang dan 3 bulan.';

  @override
  String get rule4 =>
      'Kotak yang dihubungkan = harus sama, yang dihubungkan × harus berbeda.';

  @override
  String get rule5 =>
      'Setiap teka-teki bisa dipecahkan dengan logika saja, tanpa menebak. Kalau buntu, Petunjuk menunjukkan langkah berikutnya dan alasannya.';

  @override
  String get hintThreeInARow =>
      'Tiga simbol sama tidak boleh berdampingan. Ubah salah satu kotak yang ditandai.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Kolom',
    });
    return 'Setiap baris dan kolom harus punya 3 bintang dan 3 bulan. $_temp0 yang ditandai punya terlalu banyak simbol ini.';
  }

  @override
  String get hintSameBroken =>
      'Kotak yang dihubungkan = harus berisi simbol yang sama.';

  @override
  String get hintDifferentBroken =>
      'Kotak yang dihubungkan × harus berisi simbol yang berbeda.';

  @override
  String get hintWrongCell =>
      'Kotak yang ditandai salah. Saat ini tidak ada aturan yang dilanggar, tetapi dengan simbol ini teka-teki tidak bisa dipecahkan. Kosongkan kotaknya.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Kotak yang ditandai harus berisi $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Ada dua $_temp0 berdampingan. Tiga $_temp1 berurutan tidak boleh, jadi kotak yang ditandai harus berisi $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'Bintang',
      'other': 'Bulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Hanya ada satu celah di antara dua $_temp0. $_temp1 di sana akan membuat tiga berurutan, jadi kotak yang ditandai harus berisi $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Tanda = berarti kedua kotak sama. Tetangganya berisi $_temp0, jadi kotak yang ditandai juga harus berisi $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Tanda × berarti kedua kotak berbeda. Tetangganya berisi $_temp0, jadi kotak yang ditandai harus berisi $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Kolom',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return '$_temp0 ini sudah punya 3 $_temp1. Kotak sisanya harus berisi $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'kolom',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'kolom',
    });
    return 'Setiap cara mengisi $_temp0 ini sesuai aturan menempatkan $_temp1 di kotak yang ditandai. Pikirkan celah dan tanda di $_temp2 itu bersama-sama.';
  }

  @override
  String get daily => 'Daily puzzle';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Daily puzzle · $difficulty';
  }

  @override
  String get continueDaily => 'Continue daily puzzle';

  @override
  String todaysRanking(int rank) {
    return 'Today\'s ranking · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'New puzzle in $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String get dailyLabel => 'Daily';

  @override
  String get dailyStartBody =>
      'Only your first attempt counts. The clock stops while you are away from the puzzle.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Helpers in this puzzle: Hint ×$hints, Undo ×$undos. No Flawless.';
  }

  @override
  String get dailyStart => 'Start';

  @override
  String get dailyOfflineTitle => 'No internet';

  @override
  String get dailyOfflineBody =>
      'The daily puzzle needs an internet connection. Try again once you are online.';

  @override
  String get dailyNotReady =>
      'Today\'s puzzle is not ready yet. Try again a little later.';

  @override
  String get dailyClosed =>
      'This day\'s puzzle is closed. The next one starts at 00:00 UTC.';

  @override
  String get dailyFailed => 'Something went wrong. Try again a little later.';

  @override
  String get dailyHelperUsedUp => 'This helper is used up for today\'s puzzle.';

  @override
  String get profileNameTitle => 'Profile name';

  @override
  String profileNameBody(int min, int max) {
    return 'Others see this name on the leaderboard. $min–$max letters or digits, with single spaces between words.';
  }

  @override
  String get profileNameHint => 'Your name';

  @override
  String get profileNameInvalid => 'This name does not fit the rules.';

  @override
  String get save => 'Save';

  @override
  String get dailySending => 'Sending your result…';

  @override
  String get dailySendFailed =>
      'Your result could not be sent. It will be sent once you are online.';

  @override
  String get retry => 'Try again';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Your place: $rank of $players';
  }

  @override
  String get leaderboard => 'Leaderboard';

  @override
  String get leaderboardToday => 'Today';

  @override
  String get leaderboardYesterday => 'Yesterday';

  @override
  String get leaderboardNote => 'The day changes at 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nobody has solved it yet.';

  @override
  String get leaderboardNotPlayed => 'You did not solve this day\'s puzzle.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prizes for the top 3: $first / $second / $third star dust';
  }

  @override
  String get streakTitle => 'Daily streak';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Freezes: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Solve the daily puzzle every day to grow your streak. A freeze saves a missed day but does not add to the streak. Every $week days you earn +$bonus star dust.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Solve $solves more daily puzzles to earn a freeze.';
  }

  @override
  String get streakFreezeFull =>
      'Your freezes are full. A new one starts building up once you use one.';

  @override
  String get prizeTitle => 'Congratulations!';

  @override
  String prizeBody(int rank, int dust) {
    return 'You placed #$rank in yesterday\'s daily puzzle! +$dust star dust';
  }

  @override
  String get freezeName => 'Streak freeze';

  @override
  String freezeInfo(int max) {
    return 'Keeps your daily streak when you miss a day. You can hold up to $max.';
  }

  @override
  String get freezeBuy => 'Buy';

  @override
  String freezeConfirm(int price) {
    return 'Buy 1 streak freeze for $price star dust?';
  }

  @override
  String get freezeBought => 'Streak freeze bought.';

  @override
  String get profileName => 'Profile name';

  @override
  String get change => 'Change';

  @override
  String freezeFull(int max) {
    return 'You can hold at most $max freezes.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Link';

  @override
  String get linkedGooglePlay => 'Linked';

  @override
  String get linkedGooglePlayDone =>
      'Your profile is linked to Google Play. Link it on a new phone too and your name, streak and progress come along.';

  @override
  String get linkedGooglePlaySwitched =>
      'Switched to the profile of this Google Play account.';

  @override
  String get linkFailed => 'Could not link to Google Play. Try again.';

  @override
  String get unlinkTitle => 'Unlink Google Play?';

  @override
  String get unlinkBody =>
      'Your progress stays on this phone; your cloud save, name and streak stay with the Google Play account. To switch accounts, change the account in the Play Games app first, then tap Link here again.';

  @override
  String get unlink => 'Unlink';

  @override
  String get unlinkDone => 'Google Play is unlinked.';

  @override
  String get adFreeActive => 'Ad-free';

  @override
  String get redeemCode => 'Redeem a code';

  @override
  String get redeemCodeBody =>
      'Type the code you were given. Each code works once per account.';

  @override
  String get redeem => 'Redeem';

  @override
  String get codeInvalid => 'This code is not valid. Check the letters.';

  @override
  String get codeAlreadyUsed => 'You already used this code.';

  @override
  String get codeUsedUp => 'This code has been used up.';

  @override
  String get codeExpired => 'This code has expired.';

  @override
  String get codeOffline => 'Redeeming a code needs an internet connection.';

  @override
  String get codeRedeemed => 'Code redeemed';

  @override
  String codeRewardDust(int dust) {
    return '+$dust star dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Ads removed';

  @override
  String codeRewardItem(String name) {
    return 'New: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'You already have everything this code gives.';

  @override
  String get codeAdFreeLinkTip =>
      'Link Google Play (Settings) and ad-free play comes along to a new phone.';

  @override
  String get shopDust => 'Dust';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% more';
  }

  @override
  String get removeAds => 'Remove ads';

  @override
  String get removeAdsBody =>
      'No more ads between levels. Stays with your Google account, also on a new phone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString star dust added.';
  }

  @override
  String get storePending =>
      'Payment pending. It is added as soon as it goes through.';

  @override
  String get storeFailed => 'The purchase did not go through. Try again.';

  @override
  String get storeUnavailable =>
      'Purchases are not available right now. Make sure Google Play Store is installed and up to date.';

  @override
  String get dailyReminder => 'Daily reminder';

  @override
  String get reminderTitle => 'A new daily puzzle is ready';

  @override
  String get reminderBody => 'Today\'s puzzle is waiting for you.';

  @override
  String reminderBodyStreak(int count) {
    return 'Keep your $count-day streak going!';
  }

  @override
  String get reminderAskTitle => 'Remind you tomorrow?';

  @override
  String get reminderAskBody =>
      'We can send a notification when the next daily puzzle is ready. You can turn it off in Settings any time.';

  @override
  String get reminderAskYes => 'Yes, remind me';

  @override
  String get reminderAskNo => 'Not now';

  @override
  String get reminderDenied =>
      'Notifications are off for this app. You can allow them in the phone\'s settings.';

  @override
  String get cloudSaveTitle => 'Cloud save found';

  @override
  String get cloudSaveBody =>
      'This Google Play account has other progress saved. Which one do you want to keep? The other one is replaced.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust star dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'This phone: Level $level · $dust star dust';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'This phone';

  @override
  String cloudSaveRestored(int level) {
    return 'Cloud save loaded: Level $level.';
  }

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your profile name, streak, cloud save and leaderboard rows are deleted. Your level progress and star dust stay on this phone. This cannot be undone.';

  @override
  String get deleteAccountDone => 'Your account was deleted.';

  @override
  String get delete => 'Delete';

  @override
  String dailyServerError(String code) {
    return 'Something went wrong on the server ($code). Try again a little later.';
  }
}
