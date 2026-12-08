// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkmen (`tk`).
class AppLocalizationsTk extends AppLocalizations {
  AppLocalizationsTk([String locale = 'tk']) : super(locale);

  @override
  String get subtitle => 'Ýyldyzlar we aýlar bilen logiki tapmaça';

  @override
  String get play => 'Oýna';

  @override
  String get continueGame => 'Dowam et';

  @override
  String get howToPlay => 'Nädip oýnamaly';

  @override
  String get ok => 'Bolýar';

  @override
  String get back => 'Yza';

  @override
  String level(int n) {
    return '$n-nji tapgyr';
  }

  @override
  String playLevel(int n) {
    return 'Oýna · $n-nji tapgyr';
  }

  @override
  String continueLevel(int n) {
    return 'Dowam et · $n-nji tapgyr';
  }

  @override
  String get levels => 'Tapgyrlar';

  @override
  String get levelNotSolved => 'Entek çözülmedik';

  @override
  String get levelNoRecord =>
      'Bu tapgyryň entek rekordy ýok. Ony ýene çözüň, rekordy şu ýerde görersiňiz.';

  @override
  String get recordTime => 'Iň gowy wagt';

  @override
  String get recordMoves => 'Iň az ädim';

  @override
  String get recordNoHints => 'Maslahatsyz';

  @override
  String get yes => 'Hawa';

  @override
  String get no => 'Ýok';

  @override
  String get cancel => 'Ýatyr';

  @override
  String get abandonTitle => 'Tamamlanmadyk tapgyr';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-nji tapgyr tamamlanmady. Ony taşlap, $next-nji tapgyry açmalymy? Tamamlanmadyk tapgyrdaky öňegidişlik ýiter.';
  }

  @override
  String get challenge => 'Synag ✦';

  @override
  String get challengeBody =>
      'Bu tapgyr birneme köpräk pikirlenmegi talap edýär: tutuş setire ýa-da sütüne birden seretmeli bolmagyňyz mümkin.';

  @override
  String get time => 'Wagt';

  @override
  String get moves => 'Ädimler';

  @override
  String get levelLabel => 'Tapgyr';

  @override
  String get hints => 'Maslahatlar';

  @override
  String get winTitle => 'Tapmaça çözüldi';

  @override
  String get nextLevel => 'Indiki tapgyr';

  @override
  String get mainMenu => 'Esasy menýu';

  @override
  String get hint => 'Maslahat';

  @override
  String get hintTitle => 'Maslahat';

  @override
  String get hintMistakeTitle => 'Ýalňyşlyk bar';

  @override
  String get applyHint => 'Goý';

  @override
  String get clearCell => 'Arassala';

  @override
  String get close => 'Ýap';

  @override
  String get undo => 'Yzyna al';

  @override
  String get restart => 'Täzeden';

  @override
  String get rewind => 'Ýalňyşsyz';

  @override
  String get dust => 'Ýyldyz tozy';

  @override
  String get token => 'Žeton';

  @override
  String get free => 'Mugt';

  @override
  String get shop => 'Dükan';

  @override
  String get shopThemes => 'Temalar';

  @override
  String get shopStars => 'Ýyldyzlar';

  @override
  String get shopMoons => 'Aýlar';

  @override
  String get shopColors => 'Reňkler';

  @override
  String get helpers => 'Kömekçiler';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Maslahat',
      'undo': 'Yzyna al',
      'other': 'Ýalňyşsyz',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Indiki ädimi we sebäbini görkezýär; tagtada ýalňyşlyk bar bolsa, ilki ony.',
      'undo': 'Soňky ädimiňizi yzyna alýar.',
      'other': 'Tagtany iň soňky doly dogry ýagdaýyna gaýtarýar we ondan soňky ädimleri yzyna alýar.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Sizde: $n';
  }

  @override
  String get all => 'Hemmesi';

  @override
  String get confirmPurchase => 'Satyn alyş';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Satyn al · $count × $name · toz: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, bahasy ýyldyz tozy: $price. Tassyklaýarsyňyzmy?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Goşuldy: $count × $name.';
  }

  @override
  String get colorFor => 'Reňk:';

  @override
  String get forStars => 'Ýyldyzlar';

  @override
  String get forMoons => 'Aýlar';

  @override
  String get usedOnStars => 'ýyldyzlarda';

  @override
  String get usedOnMoons => 'aýlarda';

  @override
  String usedOn(String where) {
    return 'Ulanylýar: $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'aýlarda',
      'other': 'ýyldyzlarda',
    });
    return 'Bu reňk $_temp0 ulanylýar. Ýyldyzlar we aýlar bir reňkde bolup bilmeýär.';
  }

  @override
  String get inventory => 'Ammar';

  @override
  String get inUse => 'Ulanylýar';

  @override
  String get owned => 'Siziňki';

  @override
  String get use => 'Ulan';

  @override
  String buyFor(int price) {
    return 'Satyn al · ýyldyz tozy: $price';
  }

  @override
  String get bought => 'Satyn alyndy we ulanylýar.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Görnüş: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Gije',
      'sunset': 'Gün ýaşmasy',
      'ocean': 'Umman',
      'forest': 'Tokaý',
      'lavender': 'Lawanda',
      'aurora': 'Demirgazyk şapagy',
      'desert': 'Çöl',
      'glacier': 'Buzluk',
      'nebula': 'Galaktika',
      'coral': 'Rif',
      'midnight': 'Ýary gije',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Gün',
      'nova': 'Uçgun',
      'polar': 'Demirgazyk ýyldyzy',
      'vega': 'Wega',
      'halo': 'Nur halkasy',
      'aurora': 'Daň şapagy',
      'comet': 'Kometa',
      'zenith': 'Zenit',
      'ember': 'Köz',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirius',
      'dawn': 'Daň',
      'pulse': 'Nabyz',
      'prism': 'Prizma',
      'cosmos': 'Älem',
      'flare': 'Alaw',
      'arctic': 'Aýaz',
      'lotus': 'Lotos',
      'ion': 'Ion',
      'crown': 'Täç',
      'echo': 'Owaz',
      'orbit': 'Orbita',
      'radiant': 'Ýagtylyk',
      'solstice': 'Gün durşy',
      'mirage': 'Ýalkym',
      'nebula': 'Duman',
      'photon': 'Foton',
      'celeste': 'Asman',
      'equinox': 'Gije-gündiz deňligi',
      'lumen': 'Nur',
      'quasar': 'Kwazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Täze aý',
      'dusk': 'Garaňky',
      'eclipse': 'Tutulma',
      'tide': 'Suw galmasy',
      'selene': 'Dolan aý',
      'noctis': 'Garaňkylyk',
      'crescent': 'Krater',
      'velvet': 'Mahmal',
      'indigo': 'Gije gögi',
      'twilight': 'Agşam',
      'dream': 'Düýş',
      'misty': 'Dumanly',
      'opal': 'Opal',
      'bluehour': 'Gök sagat',
      'iris': 'Süsen',
      'astral': 'Ýyldyzly',
      'rosemoon': 'Gülgüne aý',
      'coral': 'Merjen',
      'blush': 'Gyzarma',
      'amethyst': 'Ametist',
      'lavender': 'Mermer',
      'marine': 'Deňiz',
      'lagoon': 'Aýlag',
      'mint': 'Şemal',
      'jade': 'Nefrit',
      'pearl': 'Dür',
      'frost': 'Gyraw',
      'silver': 'Kümüş',
      'cloud': 'Pagta',
      'moonstone': 'Aý daşy',
      'horizon': 'Gözýetim',
      'aether': 'Efir',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Altyn',
      'cb692f6': 'Benewşe',
      'cfde047': 'Limon',
      'cfbbf24': 'Günebakar',
      'cf59e0b': 'Kähriba',
      'cd97706': 'Bal',
      'cfdba74': 'Şetdaly',
      'cfb923c': 'Mandarin',
      'cf97316': 'Mämişi',
      'cff8a5b': 'Losos',
      'cfb7185': 'Gül',
      'cfda4af': 'Açyk gülgüne',
      'cf472b6': 'Gülgüne',
      'cf0abfc': 'Orhideýa',
      'ce879f9': 'Fuksiýa',
      'cd8b4fe': 'Siren',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Melewşe',
      'c8b5cf6': 'Üzüm',
      'ca5b4fc': 'Bulut',
      'c818cf8': 'Barwinka',
      'c7c83fd': 'Süsen',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Buz gögi',
      'c60a5fa': 'Asman gögi',
      'c38bdf8': 'Deňiz',
      'c0ea5e9': 'Sapfir',
      'c67e8f9': 'Akwamarin',
      'c22d3ee': 'Pöwrize',
      'c5eead4': 'Suw ýaşyly',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Gök-ýaşyl',
      'c6ee7b7': 'Ýarpyz',
      'c86efac': 'Pyntyk',
      'ca3e635': 'Laým',
      'cbef264': 'Pisse',
      'cd9f99d': 'Çaý ýaşyly',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ýyldyz tozy · Mahabat gör';

  @override
  String dustAdOffer(int dust) {
    return 'Mahabat gör +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ýyldyz tozy aldyňyz: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Baýrak iki esse: ýyldyz tozy +$dust.';
  }

  @override
  String get adUnavailable =>
      'Mahabaty häzir ýükläp bolmady. Biraz soňra gaýtadan synanyşyň.';

  @override
  String get privacyOptions => 'Gizlinlik sazlamalary';

  @override
  String get notEnoughDust =>
      'Ýyldyz tozuňyz ýeterlik däl. Köpräk almak üçin tapgyrlary çözüň.';

  @override
  String get noMistakes => 'Ýalňyşlyk ýok, tagtaňyz dogry ýolda.';

  @override
  String get alreadyChecked =>
      'Bu tagtany eýýäm barladyňyz. Ilki täze ädim ediň.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Ýyldyz tozy: $dust · Maslahatlar: $hintTokens · Yzyna alyşlar: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Maslahatlar +$hints, Yzyna alyşlar +$undos';
  }

  @override
  String get settings => 'Sazlamalar';

  @override
  String get sfxVolume => 'Ses effektleri';

  @override
  String get darkTheme => 'Garaňky tema';

  @override
  String get vibration => 'Titreme';

  @override
  String get language => 'Dil';

  @override
  String get languageSoon => 'Ýakynda';

  @override
  String get backToMenu => 'Esasy menýa gaýt';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Wersiýa $version';
  }

  @override
  String get tutorial => 'Gollanma';

  @override
  String get openTutorial => 'Gollanmany aç';

  @override
  String get skip => 'Geç';

  @override
  String get start => 'Başla';

  @override
  String get tutorialWrong => 'Entek däl, ýene bir gezek basyň.';

  @override
  String get tutorialWell => 'Ajaýyp!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Basyp goý',
      'pair': 'Ýanaşyk iň köp ikisi',
      'lineFull': 'Ýarysy ýyldyz, ýarysy aý',
      'constraint': '= we × belgileri',
      'other': 'Siz taýýar!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Öýjüge her basmak ony üýtgedýär: boş → ýyldyz → aý. Ýalpyldaýan öýjüge ýyldyz goýuň.',
      'pair': 'Setirde ýa-da sütünde üç sany birmeňzeş belgi ýanaşyk durup bilmeýär. Kynçylyk çekseňiz, Maslahat kömek eder: aşakdaky Maslahat düwmesine basyň.',
      'lineFull': 'Her setirde we sütünde 3 ýyldyz we 3 aý bar. Bu setire ýalňyşlyk bilen dördünji aý goýuldy. Yzyna al soňky ädimiňizi yzyna alýar: Yzyna al düwmesine basyň.',
      'constraint': '= bilen birikdirilen öýjükler birmeňzeş, × bilen birikdirilenler dürli. Soňky iki ädimiňizde ýalňyşlyk bar. Ýalňyşsyz tagtany iň soňky doly dogry ýagdaýyna gaýtarýar: Ýalňyşsyz düwmesine basyň.',
      'other': 'Her tapmaça diňe logika bilen, çaklamazdan çözülýär. Maslahat, Yzyna al we Ýalňyşsyz her tapgyrda siziň bilen. Hoş oýun!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Maslahat indiki ädimi we sebäbini görkezýär: bellenen iki aýyň ýanyna üçünji aý goýup bolmaýar. Ýalpyldaýan öýjüge ýyldyz goýuň.',
      'lineFull': 'Aý yzyna alyndy. Setirde eýýäm 3 aý bar; soňky öýjüge näme goýulmaly?',
      'constraint': 'Nädogry ädimler yzyna alyndy. Goňşy öýjük aý we olaryň arasynda = bar; ýalpyldaýan öýjüge näme goýulmaly?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Kömekçiler we baýraklar';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Her tapgyrda mugt: maslahatlar $hints, yzyna alyşlar $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Her $every tapgyrda ilkinji çözgüt maslahatlar +$hints we yzyna alyşlar +$undos berýär.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Mugt ulanyşlar we žetonlar gutaranda, kömekçiler ýyldyz tozuna düşýär: maslahat $hint, yzyna alyş $undo, Ýalňyşsyz $rewind. Olary dükanyň Kömekçiler bölüminden öňünden hem satyn alyp bolýar.';
  }

  @override
  String get helperRuleCheck =>
      'Ýalňyşsyz şol bir tagtany iki gezek barlamaýar; gaýtadan ulanmazdan öň täze ädim ediň.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Täze tapgyry ilkinji gezek çözmek ýyldyz tozuny berýär: $reward, maslahatsyz bolsa ýene +$bonus. Synaglar $multiplier esse köp berýär.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Çözülen';

  @override
  String get statBest => 'Iň gowy wagt';

  @override
  String get statAverage => 'Ortaça';

  @override
  String get statNoHints => 'Maslahatsyz çözülen';

  @override
  String get statLevel => 'Häzirki tapgyr';

  @override
  String get statTotal => 'Umumy wagt';

  @override
  String get statHintsUsed => 'Ulanylan maslahatlar';

  @override
  String get statFewestMoves => 'Iň az ädim';

  @override
  String get statAverageMoves => 'Ortaça ädim';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level-t.)';
  }

  @override
  String get newRecord => 'Täze rekord!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Entek çözülen tapgyr ýok. Statistikaňyz ilkinji tapgyrdan soň şu ýerde peýda bolar.';

  @override
  String get rule1 =>
      'Her öýjüge ýyldyz ýa-da aý goýuň. Her basmak ony üýtgedýär: boş → ýyldyz → aý → boş.';

  @override
  String get rule2 =>
      'Setirde ýa-da sütünde iň köp iki sany birmeňzeş belgi ýanaşyk durup biler.';

  @override
  String get rule3 => 'Her setirde we sütünde 3 ýyldyz we 3 aý bar.';

  @override
  String get rule4 =>
      '= bilen birikdirilen öýjükler birmeňzeş, × bilen birikdirilenler dürli bolmaly.';

  @override
  String get rule5 =>
      'Her tapmaçany diňe logika bilen, çaklamazdan çözüp bolýar. Kynçylyk çekseňiz, Maslahat indiki ädimi we sebäbini görkezýär.';

  @override
  String get hintThreeInARow =>
      'Üç sany birmeňzeş belgi ýanaşyk durup bilmeýär. Bellenen öýjükleriň birini üýtgediň.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'setirde',
      'other': 'sütünde',
    });
    return 'Her setirde we sütünde 3 ýyldyz we 3 aý bolmaly. Bellenen $_temp0 bu belgi gaty köp.';
  }

  @override
  String get hintSameBroken =>
      '= bilen birikdirilen öýjüklerde şol bir belgi bolmaly.';

  @override
  String get hintDifferentBroken =>
      '× bilen birikdirilen öýjüklerde dürli belgiler bolmaly.';

  @override
  String get hintWrongCell =>
      'Bellenen öýjük nädogry. Häzir hiç bir düzgün bozulmaýar, ýöne bu belgi bilen tapmaçany çözüp bolmaýar. Öýjügi arassalaň.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return 'Bellenen öýjükde $_temp0 bolmaly.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return 'Ýanaşyk iki sany $_temp0 dur. Yzly-yzyna üçüsi bolup bilmeýär, şonuň üçin bellenen öýjükde $_temp1 bolmaly.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return 'Iki sany $_temp0 arasynda ýeke boş öýjük bar. Ol ýere hem $_temp1 goýulsa, yzly-yzyna üçüsi bolar, şonuň üçin bellenen öýjükde $_temp2 bolmaly.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return '= belgisi iki öýjügiň birmeňzeşdigini aňladýar. Goňşy öýjükde $_temp0 bar, şonuň üçin bellenen öýjükde hem $_temp1 bolmaly.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return '× belgisi iki öýjügiň dürlüdigini aňladýar. Goňşy öýjükde $_temp0 bar, şonuň üçin bellenen öýjükde $_temp1 bolmaly.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'setirde',
      'other': 'sütünde',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    return 'Bu $_temp0 eýýäm 3 sany $_temp1 bar. Galan öýjüklerde $_temp2 bolmaly.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'setiri',
      'other': 'sütüni',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ýyldyz',
      'other': 'aý',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Setirdäki',
      'other': 'Sütündäki',
    });
    return 'Bu $_temp0 düzgünlere laýyk doldurmagyň her ýolunda bellenen öýjüge $_temp1 düşýär. $_temp2 boş öýjükleri we belgileri bilelikde pikir ediň.';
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
