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
  String get daily => 'Teka-teki harian';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Teka-teki harian · $difficulty';
  }

  @override
  String get continueDaily => 'Lanjutkan teka-teki harian';

  @override
  String todaysRanking(int rank) {
    return 'Peringkat hari ini · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Teka-teki baru dalam $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours j $minutes mnt';
  }

  @override
  String get difficultyEasy => 'Mudah';

  @override
  String get difficultyMedium => 'Sedang';

  @override
  String get difficultyHard => 'Sulit';

  @override
  String get dailyLabel => 'Harian';

  @override
  String get dailyStartBody =>
      'Hanya percobaan pertamamu yang dihitung. Waktu berhenti saat kamu meninggalkan teka-teki.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bantuan di teka-teki ini: Petunjuk ×$hints, Urungkan ×$undos. Tanpa salah tidak tersedia.';
  }

  @override
  String get dailyStart => 'Mulai';

  @override
  String get dailyOfflineTitle => 'Tidak ada internet';

  @override
  String get dailyOfflineBody =>
      'Teka-teki harian butuh koneksi internet. Coba lagi setelah kamu online.';

  @override
  String get dailyNotReady =>
      'Teka-teki hari ini belum siap. Coba lagi sebentar lagi.';

  @override
  String get dailyClosed =>
      'Teka-teki hari itu sudah ditutup. Yang berikutnya dimulai pukul 00:00 UTC.';

  @override
  String get dailyFailed => 'Terjadi kesalahan. Coba lagi sebentar lagi.';

  @override
  String get dailyHelperUsedUp =>
      'Bantuan ini sudah habis untuk teka-teki hari ini.';

  @override
  String get profileNameTitle => 'Nama profil';

  @override
  String profileNameBody(int min, int max) {
    return 'Orang lain melihat nama ini di papan peringkat. $min–$max huruf atau angka, dengan satu spasi di antara kata.';
  }

  @override
  String get profileNameHint => 'Namamu';

  @override
  String get profileNameInvalid => 'Nama ini tidak sesuai aturan.';

  @override
  String get save => 'Simpan';

  @override
  String get dailySending => 'Mengirim hasilmu…';

  @override
  String get dailySendFailed =>
      'Hasilmu tidak dapat dikirim. Hasil akan dikirim setelah kamu online.';

  @override
  String get retry => 'Coba lagi';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Peringkatmu: $rank dari $players';
  }

  @override
  String get leaderboard => 'Papan peringkat';

  @override
  String get leaderboardToday => 'Hari ini';

  @override
  String get leaderboardYesterday => 'Kemarin';

  @override
  String get leaderboardNote => 'Hari berganti pukul 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Belum ada yang menyelesaikannya.';

  @override
  String get leaderboardNotPlayed =>
      'Kamu tidak menyelesaikan teka-teki hari itu.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Hadiah untuk 3 besar: $first / $second / $third debu bintang';
  }

  @override
  String get streakTitle => 'Runtunan harian';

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
    return 'Selesaikan teka-teki harian setiap hari untuk menambah runtunanmu. Pembeku menyelamatkan hari yang terlewat, tetapi tidak menambah runtunan. Setiap $week hari kamu mendapat +$bonus debu bintang.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Selesaikan $solves teka-teki harian lagi untuk mendapat pembeku.';
  }

  @override
  String get streakFreezeFull =>
      'Pembekumu sudah penuh. Yang baru mulai terkumpul setelah kamu memakai satu.';

  @override
  String get prizeTitle => 'Selamat!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Kamu meraih peringkat #$rank di teka-teki harian kemarin! +$dust debu bintang';
  }

  @override
  String get freezeName => 'Pembeku runtunan';

  @override
  String freezeInfo(int max) {
    return 'Menjaga runtunan harianmu saat kamu melewatkan satu hari. Kamu bisa menyimpan hingga $max.';
  }

  @override
  String get freezeBuy => 'Beli';

  @override
  String freezeConfirm(int price) {
    return 'Beli 1 pembeku runtunan seharga $price debu bintang?';
  }

  @override
  String get freezeBought => 'Pembeku runtunan dibeli.';

  @override
  String get profileName => 'Nama profil';

  @override
  String get change => 'Ubah';

  @override
  String freezeFull(int max) {
    return 'Kamu bisa menyimpan paling banyak $max pembeku.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Tautkan';

  @override
  String get linkedGooglePlay => 'Tertaut';

  @override
  String get linkedGooglePlayDone =>
      'Profilmu tertaut ke Google Play. Tautkan juga di ponsel baru, lalu nama, runtunan, dan kemajuanmu ikut terbawa.';

  @override
  String get linkedGooglePlaySwitched =>
      'Beralih ke profil akun Google Play ini.';

  @override
  String get linkFailed => 'Tidak dapat menautkan ke Google Play. Coba lagi.';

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
  String get unlinkTitle => 'Putuskan tautan Google Play?';

  @override
  String get unlinkBody =>
      'Kemajuanmu tetap di ponsel ini; simpanan cloud, nama, dan runtunanmu tetap di akun Google Play. Untuk ganti akun, ubah dulu akun di aplikasi Play Games, lalu ketuk Tautkan lagi di sini.';

  @override
  String get unlink => 'Putuskan tautan';

  @override
  String get unlinkDone => 'Tautan Google Play sudah diputus.';

  @override
  String get adFreeActive => 'Bebas iklan';

  @override
  String get redeemCode => 'Tukarkan kode';

  @override
  String get redeemCodeBody =>
      'Ketik kode yang kamu terima. Setiap kode hanya bisa dipakai sekali per akun.';

  @override
  String get redeem => 'Tukarkan';

  @override
  String get codeInvalid => 'Kode ini tidak valid. Periksa hurufnya.';

  @override
  String get codeAlreadyUsed => 'Kamu sudah memakai kode ini.';

  @override
  String get codeUsedUp => 'Kode ini sudah habis dipakai.';

  @override
  String get codeExpired => 'Kode ini sudah kedaluwarsa.';

  @override
  String get codeOffline => 'Menukarkan kode butuh koneksi internet.';

  @override
  String get codeRedeemed => 'Kode ditukarkan';

  @override
  String codeRewardDust(int dust) {
    return '+$dust debu bintang';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Iklan dihapus';

  @override
  String codeRewardItem(String name) {
    return 'Baru: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Kamu sudah punya semua yang diberikan kode ini.';

  @override
  String get codeAdFreeLinkTip =>
      'Tautkan Google Play (Pengaturan), dan mode bebas iklan ikut ke ponsel baru.';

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
  String get removeAds => 'Hapus iklan';

  @override
  String get removeAdsBody =>
      'Tidak ada lagi iklan di antara level. Tetap di akun Google-mu, juga di ponsel baru.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString debu bintang ditambahkan.';
  }

  @override
  String get storePending =>
      'Pembayaran tertunda. Akan ditambahkan begitu berhasil.';

  @override
  String get storeFailed => 'Pembelian tidak berhasil. Coba lagi.';

  @override
  String get storeUnavailable =>
      'Pembelian tidak tersedia saat ini. Pastikan Google Play Store terpasang dan versinya terbaru.';

  @override
  String get dailyReminder => 'Pengingat harian';

  @override
  String get reminderTitle => 'Teka-teki harian baru sudah siap';

  @override
  String get reminderBody => 'Teka-teki hari ini menunggumu.';

  @override
  String reminderBodyStreak(int count) {
    return 'Pertahankan runtunan $count harimu!';
  }

  @override
  String get reminderAskTitle => 'Ingatkan besok?';

  @override
  String get reminderAskBody =>
      'Kami bisa mengirim notifikasi saat teka-teki harian berikutnya siap. Kamu bisa mematikannya kapan saja di Pengaturan.';

  @override
  String get reminderAskYes => 'Ya, ingatkan aku';

  @override
  String get reminderAskNo => 'Nanti saja';

  @override
  String get reminderDenied =>
      'Notifikasi untuk aplikasi ini mati. Kamu bisa mengizinkannya di pengaturan ponsel.';

  @override
  String get cloudSaveTitle => 'Simpanan cloud ditemukan';

  @override
  String get cloudSaveBody =>
      'Akun Google Play ini punya kemajuan lain yang tersimpan. Mana yang ingin kamu pertahankan? Yang lain akan diganti.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Cloud: Level $level · $dust debu bintang';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ponsel ini: Level $level · $dust debu bintang';
  }

  @override
  String get cloudSaveUseCloud => 'Cloud';

  @override
  String get cloudSaveUsePhone => 'Ponsel ini';

  @override
  String cloudSaveRestored(int level) {
    return 'Simpanan cloud dimuat: Level $level.';
  }

  @override
  String get deleteAccount => 'Hapus akunku';

  @override
  String get deleteAccountTitle => 'Hapus akunmu?';

  @override
  String get deleteAccountBody =>
      'Nama profil, runtunan, simpanan cloud, dan barismu di papan peringkat akan dihapus. Kemajuan level dan debu bintangmu tetap di ponsel ini. Ini tidak bisa dibatalkan.';

  @override
  String get deleteAccountDone => 'Akunmu sudah dihapus.';

  @override
  String get delete => 'Hapus';

  @override
  String dailyServerError(String code) {
    return 'Terjadi masalah di server ($code). Coba lagi sebentar lagi.';
  }
}
