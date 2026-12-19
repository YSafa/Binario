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
  String get daily => 'Teka-teki harian';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Teka-teki harian · $difficulty';
  }

  @override
  String get continueDaily => 'Teruskan teka-teki harian';

  @override
  String todaysRanking(int rank) {
    return 'Kedudukan hari ini · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Teka-teki baharu dalam $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours j $minutes min';
  }

  @override
  String get difficultyEasy => 'Mudah';

  @override
  String get difficultyMedium => 'Sederhana';

  @override
  String get difficultyHard => 'Sukar';

  @override
  String get dailyLabel => 'Harian';

  @override
  String get dailyStartBody =>
      'Hanya cubaan pertama anda dikira. Masa berhenti semasa anda meninggalkan teka-teki.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bantuan dalam teka-teki ini: Petunjuk ×$hints, Buat asal ×$undos. Tanpa silap tidak tersedia.';
  }

  @override
  String get dailyStart => 'Mula';

  @override
  String get dailyOfflineTitle => 'Tiada internet';

  @override
  String get dailyOfflineBody =>
      'Teka-teki harian memerlukan sambungan internet. Cuba lagi apabila anda dalam talian.';

  @override
  String get dailyNotReady =>
      'Teka-teki hari ini belum siap. Cuba lagi sebentar lagi.';

  @override
  String get dailyClosed =>
      'Teka-teki hari itu sudah ditutup. Yang seterusnya bermula pada 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Ada sesuatu yang tidak kena. Cuba lagi sebentar lagi.';

  @override
  String get dailyHelperUsedUp =>
      'Bantuan ini sudah habis untuk teka-teki hari ini.';

  @override
  String get profileNameTitle => 'Nama profil';

  @override
  String profileNameBody(int min, int max) {
    return 'Orang lain melihat nama ini di papan pendahulu. $min–$max huruf atau digit, dengan satu ruang antara perkataan.';
  }

  @override
  String get profileNameHint => 'Nama anda';

  @override
  String get profileNameInvalid => 'Nama ini tidak mematuhi peraturan.';

  @override
  String get save => 'Simpan';

  @override
  String get dailySending => 'Menghantar keputusan anda…';

  @override
  String get dailySendFailed =>
      'Keputusan anda tidak dapat dihantar. Ia akan dihantar apabila anda dalam talian.';

  @override
  String get retry => 'Cuba lagi';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Kedudukan anda: $rank daripada $players';
  }

  @override
  String get leaderboard => 'Papan pendahulu';

  @override
  String get leaderboardToday => 'Hari ini';

  @override
  String get leaderboardYesterday => 'Semalam';

  @override
  String get leaderboardNote => 'Hari bertukar pada 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Belum ada sesiapa yang menyelesaikannya.';

  @override
  String get leaderboardNotPlayed =>
      'Anda tidak menyelesaikan teka-teki hari itu.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Hadiah untuk 3 teratas: $first / $second / $third debu bintang';
  }

  @override
  String get streakTitle => 'Rentetan harian';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hari',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Pembeku: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Selesaikan teka-teki harian setiap hari untuk memanjangkan rentetan anda. Pembeku menyelamatkan hari yang terlepas tetapi tidak menambah rentetan. Setiap $week hari anda mendapat +$bonus debu bintang.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Selesaikan $solves lagi teka-teki harian untuk mendapat pembeku.';
  }

  @override
  String get streakFreezeFull =>
      'Pembeku anda sudah penuh. Yang baharu mula terkumpul selepas anda menggunakan satu.';

  @override
  String get prizeTitle => 'Tahniah!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Anda menduduki tempat #$rank dalam teka-teki harian semalam! +$dust debu bintang';
  }

  @override
  String get freezeName => 'Pembeku rentetan';

  @override
  String freezeInfo(int max) {
    return 'Menjaga rentetan harian anda apabila anda terlepas sehari. Anda boleh menyimpan sehingga $max.';
  }

  @override
  String get freezeBuy => 'Beli';

  @override
  String freezeConfirm(int price) {
    return 'Beli 1 pembeku rentetan dengan $price debu bintang?';
  }

  @override
  String get freezeBought => 'Pembeku rentetan dibeli.';

  @override
  String get profileName => 'Nama profil';

  @override
  String get change => 'Tukar';

  @override
  String freezeFull(int max) {
    return 'Anda boleh menyimpan paling banyak $max pembeku.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Paut';

  @override
  String get linkedGooglePlay => 'Dipaut';

  @override
  String get linkedGooglePlayDone =>
      'Profil anda dipaut ke Google Play. Pautkan juga pada telefon baharu dan nama, rentetan serta kemajuan anda akan dibawa bersama.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bertukar ke profil akaun Google Play ini.';

  @override
  String get linkFailed => 'Tidak dapat memaut ke Google Play. Cuba lagi.';

  @override
  String get levelBoardSignIn =>
      'The level leaderboard works with your Google Play account. Link your profile to Google Play in the settings.';

  @override
  String get levelBoardNote =>
      'The highest levels solved, on Google Play Games';

  @override
  String get leaderboardLevels => 'Levels';

  @override
  String get noHelpersBadge => 'No helpers';

  @override
  String get dailyPlayedOnDevice =>
      'Today\'s daily puzzle was already played on this phone with another profile. A new one comes tomorrow.';

  @override
  String get unlinkTitle => 'Nyahpaut Google Play?';

  @override
  String get unlinkBody =>
      'Kemajuan anda kekal pada telefon ini; simpanan awan, nama dan rentetan anda kekal dengan akaun Google Play. Untuk menukar akaun, tukar akaun dalam aplikasi Play Games dahulu, kemudian ketik Paut di sini sekali lagi.';

  @override
  String get unlink => 'Nyahpaut';

  @override
  String get unlinkDone => 'Google Play telah dinyahpaut.';

  @override
  String get adFreeActive => 'Bebas iklan';

  @override
  String get redeemCode => 'Tebus kod';

  @override
  String get redeemCodeBody =>
      'Taip kod yang diberikan kepada anda. Setiap kod hanya boleh digunakan sekali bagi setiap akaun.';

  @override
  String get redeem => 'Tebus';

  @override
  String get codeInvalid => 'Kod ini tidak sah. Semak hurufnya.';

  @override
  String get codeAlreadyUsed => 'Anda sudah menggunakan kod ini.';

  @override
  String get codeUsedUp => 'Kod ini sudah habis digunakan.';

  @override
  String get codeExpired => 'Kod ini sudah tamat tempoh.';

  @override
  String get codeOffline => 'Menebus kod memerlukan sambungan internet.';

  @override
  String get codeRedeemed => 'Kod ditebus';

  @override
  String codeRewardDust(int dust) {
    return '+$dust debu bintang';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Iklan dibuang';

  @override
  String codeRewardItem(String name) {
    return 'Baharu: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Anda sudah memiliki semua yang diberikan oleh kod ini.';

  @override
  String get codeAdFreeLinkTip =>
      'Pautkan Google Play (Tetapan) dan permainan bebas iklan akan ikut ke telefon baharu.';

  @override
  String get shopDust => 'Debu';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString debu bintang';
  }

  @override
  String dustBonus(int percent) {
    return 'Lebih $percent%';
  }

  @override
  String get removeAds => 'Buang iklan';

  @override
  String get removeAdsBody =>
      'Tiada lagi iklan antara tahap. Kekal dengan akaun Google anda, juga pada telefon baharu.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString debu bintang ditambah.';
  }

  @override
  String get storePending =>
      'Pembayaran belum selesai. Ia akan ditambah sebaik sahaja berjaya.';

  @override
  String get storeFailed => 'Pembelian tidak berjaya. Cuba lagi.';

  @override
  String get storeUnavailable =>
      'Pembelian tidak tersedia sekarang. Pastikan Google Play Store dipasang dan dikemas kini.';

  @override
  String get dailyReminder => 'Peringatan harian';

  @override
  String get reminderTitle => 'Teka-teki harian baharu sudah sedia';

  @override
  String get reminderBody => 'Teka-teki hari ini sedang menunggu anda.';

  @override
  String reminderBodyStreak(int count) {
    return 'Teruskan rentetan $count hari anda!';
  }

  @override
  String get reminderAskTitle => 'Ingatkan anda esok?';

  @override
  String get reminderAskBody =>
      'Kami boleh menghantar pemberitahuan apabila teka-teki harian seterusnya sedia. Anda boleh mematikannya dalam Tetapan pada bila-bila masa.';

  @override
  String get reminderAskYes => 'Ya, ingatkan saya';

  @override
  String get reminderAskNo => 'Bukan sekarang';

  @override
  String get reminderDenied =>
      'Pemberitahuan untuk aplikasi ini dimatikan. Anda boleh membenarkannya dalam tetapan telefon.';

  @override
  String get cloudSaveTitle => 'Simpanan awan ditemui';

  @override
  String get cloudSaveBody =>
      'Akaun Google Play ini mempunyai kemajuan lain yang disimpan. Yang mana satu anda mahu kekalkan? Yang satu lagi akan diganti.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Awan: Tahap $level · $dust debu bintang';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Telefon ini: Tahap $level · $dust debu bintang';
  }

  @override
  String get cloudSaveUseCloud => 'Awan';

  @override
  String get cloudSaveUsePhone => 'Telefon ini';

  @override
  String cloudSaveRestored(int level) {
    return 'Simpanan awan dimuatkan: Tahap $level.';
  }

  @override
  String get deleteAccount => 'Padam akaun saya';

  @override
  String get deleteAccountTitle => 'Padam akaun anda?';

  @override
  String get deleteAccountBody =>
      'Nama profil, rentetan, simpanan awan dan baris papan pendahulu anda akan dipadam. Kemajuan tahap dan debu bintang anda kekal pada telefon ini. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get deleteAccountDone => 'Akaun anda telah dipadam.';

  @override
  String get delete => 'Padam';

  @override
  String dailyServerError(String code) {
    return 'Berlaku masalah pada pelayan ($code). Cuba lagi sebentar lagi.';
  }
}
