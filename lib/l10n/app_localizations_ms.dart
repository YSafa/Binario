// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get subtitle => 'Teka-teki logik bintang dan bulan';

  @override
  String get play => 'Main';

  @override
  String get continueGame => 'Teruskan';

  @override
  String get howToPlay => 'Cara bermain';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Kembali';

  @override
  String level(int n) {
    return 'Tahap $n';
  }

  @override
  String playLevel(int n) {
    return 'Main · Tahap $n';
  }

  @override
  String continueLevel(int n) {
    return 'Teruskan · Tahap $n';
  }

  @override
  String get levels => 'Tahap';

  @override
  String get levelNotSolved => 'Belum diselesaikan';

  @override
  String get levelNoRecord =>
      'Tahap ini belum ada rekod. Selesaikan sekali lagi untuk melihatnya di sini.';

  @override
  String get recordTime => 'Masa terbaik';

  @override
  String get recordMoves => 'Langkah paling sedikit';

  @override
  String get recordNoHints => 'Tanpa petunjuk';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get cancel => 'Batal';

  @override
  String get abandonTitle => 'Tahap belum siap';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Tahap $unfinished belum siap. Tinggalkan dan buka tahap $next? Kemajuan dalam tahap yang belum siap akan hilang.';
  }

  @override
  String get challenge => 'Cabaran ✦';

  @override
  String get challengeBody =>
      'Tahap ini memerlukan sedikit lagi pemikiran: anda mungkin perlu melihat satu baris atau lajur sekali gus.';

  @override
  String get time => 'Masa';

  @override
  String get moves => 'Langkah';

  @override
  String get levelLabel => 'Tahap';

  @override
  String get hints => 'Petunjuk';

  @override
  String get winTitle => 'Teka-teki selesai';

  @override
  String get nextLevel => 'Tahap seterusnya';

  @override
  String get mainMenu => 'Menu utama';

  @override
  String get hint => 'Petunjuk';

  @override
  String get hintTitle => 'Petunjuk';

  @override
  String get hintMistakeTitle => 'Ada kesilapan';

  @override
  String get applyHint => 'Letak';

  @override
  String get clearCell => 'Kosongkan';

  @override
  String get close => 'Tutup';

  @override
  String get undo => 'Buat asal';

  @override
  String get restart => 'Mula semula';

  @override
  String get rewind => 'Tanpa silap';

  @override
  String get dust => 'Debu bintang';

  @override
  String get token => 'Token';

  @override
  String get free => 'Percuma';

  @override
  String get shop => 'Kedai';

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
      'undo': 'Buat asal',
      'other': 'Tanpa silap',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Menunjukkan langkah seterusnya dan sebabnya; jika papan ada kesilapan, itu dahulu.',
      'undo': 'Membatalkan langkah terakhir anda.',
      'other': 'Mengembalikan papan ke kali terakhir ia betul sepenuhnya dan membatalkan langkah selepasnya.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Milik anda: $n';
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
    return '$count × $name dengan $price debu bintang. Sahkan?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name ditambah.';
  }

  @override
  String get colorFor => 'Warna:';

  @override
  String get forStars => 'Bintang';

  @override
  String get forMoons => 'Bulan';

  @override
  String get usedOnStars => 'pada bintang';

  @override
  String get usedOnMoons => 'pada bulan';

  @override
  String usedOn(String where) {
    return 'Digunakan $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'bulan',
      'other': 'bintang',
    });
    return 'Warna ini digunakan pada $_temp0. Bintang dan bulan tidak boleh sama warna.';
  }

  @override
  String get inventory => 'Inventori';

  @override
  String get inUse => 'Digunakan';

  @override
  String get owned => 'Dimiliki';

  @override
  String get use => 'Guna';

  @override
  String buyFor(int price) {
    return 'Beli · $price debu bintang';
  }

  @override
  String get bought => 'Dibeli dan digunakan.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Rupa: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Malam',
      'sunset': 'Matahari terbenam',
      'ocean': 'Lautan',
      'forest': 'Hutan',
      'lavender': 'Lavender',
      'aurora': 'Cahaya utara',
      'desert': 'Gurun',
      'glacier': 'Glasier',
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
      'nova': 'Kilauan',
      'polar': 'Bintang kutub',
      'vega': 'Vega',
      'halo': 'Lingkaran cahaya',
      'aurora': 'Dinihari',
      'comet': 'Komet',
      'zenith': 'Zenit',
      'ember': 'Bara',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Fajar',
      'pulse': 'Denyutan',
      'prism': 'Prisma',
      'cosmos': 'Kosmos',
      'flare': 'Nyalaan',
      'arctic': 'Fros',
      'lotus': 'Teratai',
      'ion': 'Ion',
      'crown': 'Mahkota',
      'echo': 'Gema',
      'orbit': 'Orbit',
      'radiant': 'Pancaran',
      'solstice': 'Solstis',
      'mirage': 'Logamaya',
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
      'dusk': 'Senja',
      'eclipse': 'Gerhana',
      'tide': 'Air pasang',
      'selene': 'Purnama',
      'noctis': 'Kegelapan',
      'crescent': 'Kawah',
      'velvet': 'Baldu',
      'indigo': 'Biru malam',
      'twilight': 'Petang',
      'dream': 'Mimpi',
      'misty': 'Berkabus',
      'opal': 'Opal',
      'bluehour': 'Waktu biru',
      'iris': 'Iris',
      'astral': 'Berbintang',
      'rosemoon': 'Bulan mawar',
      'coral': 'Karang',
      'blush': 'Merona',
      'amethyst': 'Kecubung',
      'lavender': 'Marmar',
      'marine': 'Laut',
      'lagoon': 'Teluk',
      'mint': 'Bayu',
      'jade': 'Jed',
      'pearl': 'Mutiara',
      'frost': 'Embun beku',
      'silver': 'Perak',
      'cloud': 'Kapas',
      'moonstone': 'Batu bulan',
      'horizon': 'Ufuk',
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
      'cf59e0b': 'Ambar',
      'cd97706': 'Madu',
      'cfdba74': 'Pic',
      'cfb923c': 'Limau mandarin',
      'cf97316': 'Oren',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Mawar',
      'cfda4af': 'Merah jambu lembut',
      'cf472b6': 'Merah jambu',
      'cf0abfc': 'Orkid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Kecubung',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Anggur',
      'ca5b4fc': 'Awan',
      'c818cf8': 'Kemunting cina',
      'c7c83fd': 'Iris',
      'c6366f1': 'Nila',
      'c93c5fd': 'Biru ais',
      'c60a5fa': 'Biru langit',
      'c38bdf8': 'Laut',
      'c0ea5e9': 'Nilam',
      'c67e8f9': 'Akuamarin',
      'c22d3ee': 'Firus',
      'c5eead4': 'Hijau air',
      'c2dd4bf': 'Lagun',
      'c14b8a6': 'Hijau kebiruan',
      'c6ee7b7': 'Pudina',
      'c86efac': 'Tunas',
      'ca3e635': 'Limau nipis',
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
    return 'Anda mendapat +$dust debu bintang.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Ganjaran digandakan: +$dust debu bintang.';
  }

  @override
  String get adUnavailable =>
      'Iklan tidak dapat dimuatkan sekarang. Cuba lagi sebentar nanti.';

  @override
  String get privacyOptions => 'Pilihan privasi';

  @override
  String get notEnoughDust =>
      'Debu bintang anda tidak cukup. Selesaikan tahap untuk mendapat lagi.';

  @override
  String get noMistakes =>
      'Tiada kesilapan, papan anda di landasan yang betul.';

  @override
  String get alreadyChecked =>
      'Anda sudah menyemak papan ini. Buat langkah baharu dahulu.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust debu bintang · Petunjuk: $hintTokens · Buat asal: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Petunjuk +$hints, Buat asal +$undos';
  }

  @override
  String get settings => 'Tetapan';

  @override
  String get sfxVolume => 'Kesan bunyi';

  @override
  String get darkTheme => 'Tema gelap';

  @override
  String get vibration => 'Getaran';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSoon => 'Akan datang';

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
  String get skip => 'Langkau';

  @override
  String get start => 'Mula';

  @override
  String get tutorialWrong => 'Belum lagi, ketik sekali lagi.';

  @override
  String get tutorialWell => 'Bagus!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ketik untuk meletak',
      'pair': 'Paling banyak dua bersebelahan',
      'lineFull': 'Separuh bintang, separuh bulan',
      'constraint': 'Tanda = dan ×',
      'other': 'Anda sudah sedia!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Setiap ketikan pada petak mengubahnya: kosong → bintang → bulan. Letak bintang di petak yang bercahaya.',
      'pair': 'Dalam satu baris atau lajur tidak boleh ada tiga simbol sama bersebelahan. Jika buntu, Petunjuk membantu: tekan butang Petunjuk di bawah.',
      'lineFull': 'Setiap baris dan lajur ada 3 bintang dan 3 bulan. Bulan keempat terletak di baris ini secara tidak sengaja. Buat asal membatalkan langkah terakhir anda: tekan butang Buat asal.',
      'constraint': 'Petak yang disambung dengan = adalah sama, dengan × berbeza. Dua langkah terakhir anda ada kesilapan. Tanpa silap mengembalikan papan ke kali terakhir ia betul sepenuhnya: tekan butang Tanpa silap.',
      'other': 'Setiap teka-teki boleh diselesaikan dengan logik sahaja, tanpa meneka. Petunjuk, Buat asal dan Tanpa silap bersama anda di setiap tahap. Selamat bermain!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Petunjuk menunjukkan langkah seterusnya dan sebabnya: bulan ketiga tidak boleh di sebelah dua bulan yang ditanda. Letak bintang di petak yang bercahaya.',
      'lineFull': 'Bulan telah dibatalkan. Baris ini sudah ada 3 bulan; apakah isi petak terakhir?',
      'constraint': 'Langkah yang salah telah dibatalkan. Petak jiran ialah bulan dan di antaranya ada =; apakah isi petak yang bercahaya?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Bantuan dan ganjaran';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Dalam setiap tahap anda dapat percuma: petunjuk $hints, buat asal $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Setiap $every tahap, kali pertama diselesaikan memberi petunjuk +$hints dan buat asal +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Apabila penggunaan percuma dan token habis, bantuan berharga debu bintang: petunjuk $hint, buat asal $undo, Tanpa silap $rewind. Anda juga boleh membelinya lebih awal dalam tab Bantuan di kedai.';
  }

  @override
  String get helperRuleCheck =>
      'Tanpa silap tidak menyemak papan yang sama dua kali; buat langkah baharu sebelum menggunakannya lagi.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Menyelesaikan tahap baharu kali pertama memberi $reward debu bintang, dan +$bonus lagi tanpa petunjuk. Cabaran memberi $multiplier kali ganda.';
  }

  @override
  String get statsTitle => 'Statistik';

  @override
  String get statSolved => 'Diselesaikan';

  @override
  String get statBest => 'Masa terbaik';

  @override
  String get statAverage => 'Purata';

  @override
  String get statNoHints => 'Selesai tanpa petunjuk';

  @override
  String get statLevel => 'Tahap semasa';

  @override
  String get statTotal => 'Jumlah masa';

  @override
  String get statHintsUsed => 'Petunjuk digunakan';

  @override
  String get statFewestMoves => 'Langkah paling sedikit';

  @override
  String get statAverageMoves => 'Purata langkah';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (T$level)';
  }

  @override
  String get newRecord => 'Rekod baharu!';

  @override
  String get record => 'Rekod';

  @override
  String get statsEmpty =>
      'Belum ada tahap yang diselesaikan. Statistik anda akan muncul di sini selepas tahap pertama.';

  @override
  String get rule1 =>
      'Isi setiap petak dengan bintang atau bulan. Setiap ketikan mengubahnya: kosong → bintang → bulan → kosong.';

  @override
  String get rule2 =>
      'Dalam satu baris atau lajur paling banyak dua simbol sama boleh bersebelahan.';

  @override
  String get rule3 => 'Setiap baris dan lajur ada 3 bintang dan 3 bulan.';

  @override
  String get rule4 =>
      'Petak yang disambung dengan = mesti sama, dengan × mesti berbeza.';

  @override
  String get rule5 =>
      'Setiap teka-teki boleh diselesaikan dengan logik sahaja, tanpa meneka. Jika buntu, Petunjuk menunjukkan langkah seterusnya dan sebabnya.';

  @override
  String get hintThreeInARow =>
      'Tiga simbol sama tidak boleh bersebelahan. Tukar salah satu petak yang ditanda.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Lajur',
    });
    return 'Setiap baris dan lajur mesti ada 3 bintang dan 3 bulan. $_temp0 yang ditanda ada terlalu banyak simbol ini.';
  }

  @override
  String get hintSameBroken =>
      'Petak yang disambung dengan = mesti ada simbol yang sama.';

  @override
  String get hintDifferentBroken =>
      'Petak yang disambung dengan × mesti ada simbol yang berbeza.';

  @override
  String get hintWrongCell =>
      'Petak yang ditanda salah. Tiada peraturan dilanggar sekarang, tetapi dengan simbol ini teka-teki tidak dapat diselesaikan. Kosongkan petak itu.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return 'Petak yang ditanda mesti $_temp0.';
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
    return 'Ada dua $_temp0 bersebelahan. Tiga $_temp1 berturut-turut tidak dibenarkan, jadi petak yang ditanda mesti $_temp2.';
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
    return 'Hanya ada satu ruang di antara dua $_temp0. $_temp1 di situ akan menjadikan tiga berturut-turut, jadi petak yang ditanda mesti $_temp2.';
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
    return 'Tanda = bermaksud kedua-dua petak sama. Jirannya ialah $_temp0, jadi petak yang ditanda juga mesti $_temp1.';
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
    return 'Tanda × bermaksud kedua-dua petak berbeza. Jirannya ialah $_temp0, jadi petak yang ditanda mesti $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Baris',
      'other': 'Lajur',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    return '$_temp0 ini sudah ada 3 $_temp1. Petak yang tinggal mesti $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'lajur',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'bintang',
      'other': 'bulan',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'baris',
      'other': 'lajur',
    });
    return 'Setiap cara mengisi $_temp0 ini mengikut peraturan meletakkan $_temp1 di petak yang ditanda. Fikirkan ruang kosong dan tanda dalam $_temp2 itu bersama-sama.';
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
