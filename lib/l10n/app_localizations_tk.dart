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
  String get daily => 'Günüň tapmaçasy';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Günüň tapmaçasy · $difficulty';
  }

  @override
  String get continueDaily => 'Günüň tapmaçasyny dowam et';

  @override
  String todaysRanking(int rank) {
    return 'Şu günki orun · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Täze tapmaça $time soň';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours sag $minutes min';
  }

  @override
  String get difficultyEasy => 'Aňsat';

  @override
  String get difficultyMedium => 'Orta';

  @override
  String get difficultyHard => 'Kyn';

  @override
  String get dailyLabel => 'Günüň';

  @override
  String get dailyStartBody =>
      'Diňe ilkinji synanyşygyňyz hasaba alynýar. Tapmaçadan daşda wagtyňyz sagat durýar.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Bu tapmaçadaky kömekçiler: Maslahat ×$hints, Yzyna al ×$undos. Ýalňyşsyz ýok.';
  }

  @override
  String get dailyStart => 'Başla';

  @override
  String get dailyOfflineTitle => 'Internet ýok';

  @override
  String get dailyOfflineBody =>
      'Günüň tapmaçasy üçin internet gerek. Onlaýn bolanyňyzda täzeden synanyşyň.';

  @override
  String get dailyNotReady =>
      'Şu günki tapmaça entek taýýar däl. Biraz soň täzeden synanyşyň.';

  @override
  String get dailyClosed =>
      'Bu günüň tapmaçasy ýapyldy. Indikisi 00:00 UTC-de başlaýar.';

  @override
  String get dailyFailed =>
      'Bir zat ýalňyş gitdi. Biraz soň täzeden synanyşyň.';

  @override
  String get dailyHelperUsedUp => 'Bu kömekçi şu günki tapmaça üçin gutardy.';

  @override
  String get profileNameTitle => 'Profil ady';

  @override
  String profileNameBody(int min, int max) {
    return 'Bu ady başgalar liderler tablisasynda görýär. $min–$max harp ýa-da san, sözleriň arasynda bir boşluk.';
  }

  @override
  String get profileNameHint => 'Adyňyz';

  @override
  String get profileNameInvalid => 'Bu at düzgünlere laýyk däl.';

  @override
  String get save => 'Ýatda sakla';

  @override
  String get dailySending => 'Netijäňiz iberilýär…';

  @override
  String get dailySendFailed =>
      'Netijäňiz iberilmedi. Onlaýn bolanyňyzda iberiler.';

  @override
  String get retry => 'Täzeden synanyş';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Orunyňyz: $players oýunçydan $rank';
  }

  @override
  String get leaderboard => 'Liderler tablisasy';

  @override
  String get leaderboardToday => 'Şu gün';

  @override
  String get leaderboardYesterday => 'Düýn';

  @override
  String get leaderboardNote => 'Gün 00:00 UTC-de çalyşýar';

  @override
  String get leaderboardEmpty => 'Entek hiç kim çözmedi.';

  @override
  String get leaderboardNotPlayed => 'Siz bu günüň tapmaçasyny çözmediňiz.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Ilkinji 3 üçin baýraklar: $first / $second / $third ýyldyz tozy';
  }

  @override
  String get streakTitle => 'Gündelik yzygiderlilik';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Doňdurmalar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Yzygiderliligiňizi ulaltmak üçin her gün günüň tapmaçasyny çözüň. Doňdurma sypdyrylan güni halas edýär, ýöne yzygiderlilige goşulmaýar. Her $week günden +$bonus ýyldyz tozy gazanýarsyňyz.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Doňdurma gazanmak üçin ýene $solves günüň tapmaçasyny çözüň.';
  }

  @override
  String get streakFreezeFull =>
      'Doňdurmalaryňyz doly. Birini ulananyňyzda täzesi ýygnanyp başlaýar.';

  @override
  String get prizeTitle => 'Gutlaýarys!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Düýnki günüň tapmaçasynda #$rank orny aldyňyz! +$dust ýyldyz tozy';
  }

  @override
  String get freezeName => 'Yzygiderlilik doňdurmasy';

  @override
  String freezeInfo(int max) {
    return 'Bir güni sypdyranyňyzda gündelik yzygiderliligiňizi saklaýar. Iň köp $max sany saklap bilersiňiz.';
  }

  @override
  String get freezeBuy => 'Satyn al';

  @override
  String freezeConfirm(int price) {
    return '1 yzygiderlilik doňdurmasyny $price ýyldyz tozuna satyn alýarsyňyzmy?';
  }

  @override
  String get freezeBought => 'Yzygiderlilik doňdurmasy satyn alyndy.';

  @override
  String get profileName => 'Profil ady';

  @override
  String get change => 'Üýtget';

  @override
  String freezeFull(int max) {
    return 'Iň köp $max doňdurma saklap bilersiňiz.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Baglan';

  @override
  String get linkedGooglePlay => 'Baglandy';

  @override
  String get linkedGooglePlayDone =>
      'Profiliňiz Google Play-e baglandy. Täze telefonda hem baglasaňyz, adyňyz, yzygiderliligiňiz we öňegidişligiňiz hem geçer.';

  @override
  String get linkedGooglePlaySwitched =>
      'Bu Google Play hasabynyň profiline geçildi.';

  @override
  String get linkFailed => 'Google Play-e baglanyp bolmady. Täzeden synanyşyň.';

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
  String get unlinkTitle => 'Google Play baglanyşygy aýrylsynmy?';

  @override
  String get unlinkBody =>
      'Öňegidişligiňiz bu telefonda galýar; bulut ýazgyňyz, adyňyz we yzygiderliligiňiz Google Play hasabynda galýar. Hasaby çalyşmak üçin ilki Play Games programmasynda hasaby çalyşyň, soň bu ýerde ýene Baglan düwmesine basyň.';

  @override
  String get unlink => 'Baglanyşygy aýyr';

  @override
  String get unlinkDone => 'Google Play baglanyşygy aýryldy.';

  @override
  String get adFreeActive => 'Mahabatsyz';

  @override
  String get redeemCode => 'Kod ulan';

  @override
  String get redeemCodeBody =>
      'Size berlen kody ýazyň. Her kod her hasapda bir gezek işleýär.';

  @override
  String get redeem => 'Ulan';

  @override
  String get codeInvalid => 'Bu kod dogry däl. Harplary barlaň.';

  @override
  String get codeAlreadyUsed => 'Siz bu kody eýýäm ulandyňyz.';

  @override
  String get codeUsedUp => 'Bu kod doly ulanyldy.';

  @override
  String get codeExpired => 'Bu koduň möhleti geçdi.';

  @override
  String get codeOffline => 'Kod ulanmak üçin internet gerek.';

  @override
  String get codeRedeemed => 'Kod ulanyldy';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ýyldyz tozy';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Mahabatlar aýryldy';

  @override
  String codeRewardItem(String name) {
    return 'Täze: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Bu koduň berýän ähli zady sizde eýýäm bar.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play-e baglanyň (Sazlamalar), mahabatsyz oýun täze telefona hem geçer.';

  @override
  String get shopDust => 'Toz';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ýyldyz tozy';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% köp';
  }

  @override
  String get removeAds => 'Mahabatlary aýyr';

  @override
  String get removeAdsBody =>
      'Tapgyrlaryň arasynda mahabat ýok. Google hasabyňyzda galýar, täze telefonda hem.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ýyldyz tozy goşuldy.';
  }

  @override
  String get storePending => 'Töleg garaşylýar. Tassyklanan badyna goşular.';

  @override
  String get storeFailed => 'Satyn alyş amala aşmady. Täzeden synanyşyň.';

  @override
  String get storeUnavailable =>
      'Satyn alyşlar häzir elýeterli däl. Google Play Store gurlandygyna we täzelenendigine göz ýetiriň.';

  @override
  String get dailyReminder => 'Gündelik ýatlatma';

  @override
  String get reminderTitle => 'Täze günüň tapmaçasy taýýar';

  @override
  String get reminderBody => 'Şu günki tapmaça size garaşýar.';

  @override
  String reminderBodyStreak(int count) {
    return '$count günlük yzygiderliligiňizi dowam ediň!';
  }

  @override
  String get reminderAskTitle => 'Ertir ýatladalymy?';

  @override
  String get reminderAskBody =>
      'Indiki günüň tapmaçasy taýýar bolanda bildiriş iberip bileris. Islän wagtyňyz Sazlamalardan öçürip bilersiňiz.';

  @override
  String get reminderAskYes => 'Hawa, ýatlat';

  @override
  String get reminderAskNo => 'Häzir däl';

  @override
  String get reminderDenied =>
      'Bu programma üçin bildirişler öçürilen. Olara telefonyň sazlamalaryndan rugsat berip bilersiňiz.';

  @override
  String get cloudSaveTitle => 'Bulut ýazgysy tapyldy';

  @override
  String get cloudSaveBody =>
      'Bu Google Play hasabynda başga öňegidişlik saklanypdyr. Haýsysyny saklamak isleýärsiňiz? Beýlekisi çalşylar.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Bulut: $level-nji tapgyr · $dust ýyldyz tozy';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Bu telefon: $level-nji tapgyr · $dust ýyldyz tozy';
  }

  @override
  String get cloudSaveUseCloud => 'Bulut';

  @override
  String get cloudSaveUsePhone => 'Bu telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Bulut ýazgysy ýüklendi: $level-nji tapgyr.';
  }

  @override
  String get deleteAccount => 'Hasabymy poz';

  @override
  String get deleteAccountTitle => 'Hasabyňyz pozulsynmy?';

  @override
  String get deleteAccountBody =>
      'Profil adyňyz, yzygiderliligiňiz, bulut ýazgyňyz we liderler tablisasyndaky setirleriňiz pozular. Tapgyr öňegidişligiňiz we ýyldyz tozuňyz bu telefonda galýar. Muny yzyna gaýtaryp bolmaýar.';

  @override
  String get deleteAccountDone => 'Hasabyňyz pozuldy.';

  @override
  String get delete => 'Poz';

  @override
  String dailyServerError(String code) {
    return 'Serwerde bir zat ýalňyş gitdi ($code). Biraz soň täzeden synanyşyň.';
  }
}
