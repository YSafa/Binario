// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get subtitle => 'Një enigmë logjike me yje dhe hëna';

  @override
  String get play => 'Luaj';

  @override
  String get continueGame => 'Vazhdo';

  @override
  String get howToPlay => 'Si luhet';

  @override
  String get ok => 'Në rregull';

  @override
  String get back => 'Prapa';

  @override
  String level(int n) {
    return 'Niveli $n';
  }

  @override
  String playLevel(int n) {
    return 'Luaj · Niveli $n';
  }

  @override
  String continueLevel(int n) {
    return 'Vazhdo · Niveli $n';
  }

  @override
  String get levels => 'Nivelet';

  @override
  String get levelNotSolved => 'Ende i pazgjidhur';

  @override
  String get levelNoRecord =>
      'Ky nivel nuk ka ende rekord. Zgjidhe përsëri për ta parë këtu.';

  @override
  String get recordTime => 'Koha më e mirë';

  @override
  String get recordMoves => 'Më pak lëvizje';

  @override
  String get recordNoHints => 'Pa ndihmë';

  @override
  String get yes => 'Po';

  @override
  String get no => 'Jo';

  @override
  String get cancel => 'Anulo';

  @override
  String get abandonTitle => 'Nivel i papërfunduar';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Niveli $unfinished nuk ka përfunduar. Ta lësh dhe të hapësh nivelin $next? Përparimi në nivelin e papërfunduar do të humbasë.';
  }

  @override
  String get challenge => 'Sfidë ✦';

  @override
  String get challengeBody =>
      'Ky nivel kërkon pak më shumë mendim: mund të të duhet të shohësh një rresht ose kolonë të tërë njëherësh.';

  @override
  String get time => 'Koha';

  @override
  String get moves => 'Lëvizjet';

  @override
  String get levelLabel => 'Niveli';

  @override
  String get hints => 'Ndihma';

  @override
  String get winTitle => 'Enigma u zgjidh';

  @override
  String get nextLevel => 'Niveli tjetër';

  @override
  String get mainMenu => 'Menuja kryesore';

  @override
  String get hint => 'Ndihmë';

  @override
  String get hintTitle => 'Ndihmë';

  @override
  String get hintMistakeTitle => 'Ka një gabim';

  @override
  String get applyHint => 'Vendos';

  @override
  String get clearCell => 'Pastro';

  @override
  String get close => 'Mbyll';

  @override
  String get undo => 'Zhbëj';

  @override
  String get restart => 'Rifillo';

  @override
  String get rewind => 'Pa gabime';

  @override
  String get dust => 'Pluhur yjesh';

  @override
  String get token => 'Monedhë';

  @override
  String get free => 'Falas';

  @override
  String get shop => 'Dyqani';

  @override
  String get shopThemes => 'Temat';

  @override
  String get shopStars => 'Yjet';

  @override
  String get shopMoons => 'Hënat';

  @override
  String get shopColors => 'Ngjyrat';

  @override
  String get helpers => 'Ndihmësit';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ndihmë',
      'undo': 'Zhbëj',
      'other': 'Pa gabime',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tregon hapin tjetër dhe pse; nëse tabela ka gabim, së pari atë.',
      'undo': 'Zhbën lëvizjen tënde të fundit.',
      'other': 'E kthen tabelën në gjendjen e fundit plotësisht të saktë dhe zhbën lëvizjet pas saj.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ke: $n';
  }

  @override
  String get all => 'Të gjitha';

  @override
  String get confirmPurchase => 'Blerje';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Bli · $count × $name · pluhur: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name për pluhur yjesh: $price. Konfirmo?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'U shtua: $count × $name.';
  }

  @override
  String get colorFor => 'Ngjyra:';

  @override
  String get forStars => 'Yjet';

  @override
  String get forMoons => 'Hënat';

  @override
  String get usedOnStars => 'te yjet';

  @override
  String get usedOnMoons => 'te hënat';

  @override
  String usedOn(String where) {
    return 'Në përdorim $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'hënat',
      'other': 'yjet',
    });
    return 'Kjo ngjyrë përdoret te $_temp0. Yjet dhe hënat nuk mund të kenë të njëjtën ngjyrë.';
  }

  @override
  String get inventory => 'Inventari';

  @override
  String get inUse => 'Në përdorim';

  @override
  String get owned => 'E jotja';

  @override
  String get use => 'Përdor';

  @override
  String buyFor(int price) {
    return 'Bli · pluhur yjesh: $price';
  }

  @override
  String get bought => 'U ble dhe është në përdorim.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Pamja: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Natë',
      'sunset': 'Perëndim dielli',
      'ocean': 'Oqean',
      'forest': 'Pyll',
      'lavender': 'Livando',
      'aurora': 'Agimi polar',
      'desert': 'Shkretëtirë',
      'glacier': 'Akullnajë',
      'nebula': 'Galaktikë',
      'coral': 'Shkëmb nënujor',
      'midnight': 'Mesnatë',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Diell',
      'nova': 'Xixë',
      'polar': 'Ylli polar',
      'vega': 'Vega',
      'halo': 'Aureolë',
      'aurora': 'Agim',
      'comet': 'Kometë',
      'zenith': 'Zenit',
      'ember': 'Prush',
      'astra': 'Astra',
      'lyra': 'Lirë',
      'sirius': 'Sirius',
      'dawn': 'Mëngjes',
      'pulse': 'Puls',
      'prism': 'Prizëm',
      'cosmos': 'Kozmos',
      'flare': 'Flakë',
      'arctic': 'Ngricë',
      'lotus': 'Lotus',
      'ion': 'Jon',
      'crown': 'Kurorë',
      'echo': 'Jehonë',
      'orbit': 'Orbitë',
      'radiant': 'Shkëlqim',
      'solstice': 'Solstic',
      'mirage': 'Mirazh',
      'nebula': 'Mjegullnajë',
      'photon': 'Foton',
      'celeste': 'Qiell',
      'equinox': 'Ekuinoks',
      'lumen': 'Dritë',
      'quasar': 'Kuazar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Drapër',
      'dusk': 'Muzg',
      'eclipse': 'Eklips',
      'tide': 'Baticë',
      'selene': 'Hënë e plotë',
      'noctis': 'Errësirë',
      'crescent': 'Krater',
      'velvet': 'Kadife',
      'indigo': 'Blu nate',
      'twilight': 'Mbrëmje',
      'dream': 'Ëndërr',
      'misty': 'E mjegullt',
      'opal': 'Opal',
      'bluehour': 'Ora blu',
      'iris': 'Shpatore',
      'astral': 'E yjëzuar',
      'rosemoon': 'Hëna rozë',
      'coral': 'Koral',
      'blush': 'Skuqje',
      'amethyst': 'Ametist',
      'lavender': 'Mermer',
      'marine': 'Det',
      'lagoon': 'Gji',
      'mint': 'Fllad',
      'jade': 'Nefrit',
      'pearl': 'Perlë',
      'frost': 'Brymë',
      'silver': 'Argjend',
      'cloud': 'Pambuk',
      'moonstone': 'Guri i hënës',
      'horizon': 'Horizont',
      'aether': 'Eter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ari',
      'cb692f6': 'Vjollcë',
      'cfde047': 'Limon',
      'cfbbf24': 'Luledielli',
      'cf59e0b': 'Qelibar',
      'cd97706': 'Mjaltë',
      'cfdba74': 'Pjeshkë',
      'cfb923c': 'Mandarinë',
      'cf97316': 'Portokalli',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Trëndafil',
      'cfda4af': 'Rozë pudër',
      'cf472b6': 'Rozë',
      'cf0abfc': 'Orkide',
      'ce879f9': 'Fuksia',
      'cd8b4fe': 'Jargavan',
      'cc084fc': 'Ametist',
      'ca78bfa': 'Manushaqe',
      'c8b5cf6': 'Rrush',
      'ca5b4fc': 'Re',
      'c818cf8': 'Gjelbërimth',
      'c7c83fd': 'Shpatore',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Blu akulli',
      'c60a5fa': 'Blu qielli',
      'c38bdf8': 'Det',
      'c0ea5e9': 'Safir',
      'c67e8f9': 'Akuamarin',
      'c22d3ee': 'Bruz',
      'c5eead4': 'Jeshile uji',
      'c2dd4bf': 'Lagunë',
      'c14b8a6': 'Blu e gjelbër',
      'c6ee7b7': 'Mentë',
      'c86efac': 'Filiz',
      'ca3e635': 'Lime',
      'cbef264': 'Fëstëk',
      'cd9f99d': 'Jeshile çaji',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x pluhur yjesh · Shiko një reklamë';

  @override
  String dustAdOffer(int dust) {
    return 'Shiko një reklamë +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Fitove pluhur yjesh: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Shpërblimi u dyfishua: pluhur yjesh +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklama nuk u ngarkua dot tani. Provo përsëri pak më vonë.';

  @override
  String get privacyOptions => 'Opsionet e privatësisë';

  @override
  String get notEnoughDust =>
      'Nuk ke mjaftueshëm pluhur yjesh. Zgjidh nivele për të fituar më shumë.';

  @override
  String get noMistakes => 'Asnjë gabim, tabela jote është në rrugë të mbarë.';

  @override
  String get alreadyChecked =>
      'Këtë tabelë e ke kontrolluar tashmë. Bëj më parë një lëvizje të re.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Pluhur yjesh: $dust · Ndihma: $hintTokens · Zhbërje: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Ndihma +$hints, Zhbërje +$undos';
  }

  @override
  String get settings => 'Cilësimet';

  @override
  String get sfxVolume => 'Efektet zanore';

  @override
  String get darkTheme => 'Temë e errët';

  @override
  String get vibration => 'Dridhje';

  @override
  String get language => 'Gjuha';

  @override
  String get languageSoon => 'Së shpejti';

  @override
  String get backToMenu => 'Kthehu te menuja kryesore';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versioni $version';
  }

  @override
  String get tutorial => 'Udhëzuesi';

  @override
  String get openTutorial => 'Hap udhëzuesin';

  @override
  String get skip => 'Kapërce';

  @override
  String get start => 'Fillo';

  @override
  String get tutorialWrong => 'Jo ende, prek edhe një herë.';

  @override
  String get tutorialWell => 'Shkëlqyeshëm!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Prek për të vendosur',
      'pair': 'Jo më shumë se dy krah për krah',
      'lineFull': 'Gjysma yje, gjysma hëna',
      'constraint': 'Shenjat = dhe ×',
      'other': 'Je gati!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Çdo prekje e ndryshon kutinë: bosh → yll → hënë. Vendos një yll te kutia që shkëlqen.',
      'pair': 'Në një rresht ose kolonë nuk mund të qëndrojnë tre simbole të njëjta krah për krah. Nëse ngec, të ndihmon Ndihmë: shtyp butonin Ndihmë poshtë.',
      'lineFull': 'Çdo rresht dhe kolonë ka 3 yje dhe 3 hëna. Në këtë rresht u vendos gabimisht një hënë e katërt. Zhbëj zhbën lëvizjen tënde të fundit: shtyp butonin Zhbëj.',
      'constraint': 'Kutitë e lidhura me = janë të njëjta, ato me × të ndryshme. Dy lëvizjet e tua të fundit kanë një gabim. Pa gabime e kthen tabelën në gjendjen e fundit plotësisht të saktë: shtyp butonin Pa gabime.',
      'other': 'Çdo enigmë zgjidhet vetëm me logjikë, pa hamendje. Ndihmë, Zhbëj dhe Pa gabime janë me ty në çdo nivel. Kalofsh mirë!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Ndihmë tregon hapin tjetër dhe pse: pranë dy hënave të shënuara nuk mund të vihet një e tretë. Vendos një yll te kutia që shkëlqen.',
      'lineFull': 'Hëna u zhbë. Rreshti ka tashmë 3 hëna; çfarë shkon te kutia e fundit?',
      'constraint': 'Lëvizjet e gabuara u zhbënë. Kutia fqinje është hënë dhe mes tyre ka =; çfarë shkon te kutia që shkëlqen?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ndihmësit dhe shpërblimet';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Në çdo nivel ke falas: ndihma $hints, zhbërje $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Çdo $every nivele, zgjidhja e parë jep ndihma +$hints dhe zhbërje +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kur mbarojnë përdorimet falas dhe monedhat, ndihmësit kushtojnë pluhur yjesh: ndihmë $hint, zhbërje $undo, Pa gabime $rewind. Mund t\'i blesh edhe më parë te skeda Ndihmësit në dyqan.';
  }

  @override
  String get helperRuleCheck =>
      'Pa gabime nuk e kontrollon dy herë të njëjtën tabelë; bëj një lëvizje të re para se ta përdorësh sërish.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Zgjidhja e parë e një niveli të ri jep pluhur yjesh: $reward, dhe pa ndihmë edhe +$bonus. Sfidat japin $multiplier herë më shumë.';
  }

  @override
  String get statsTitle => 'Statistikat';

  @override
  String get statSolved => 'Të zgjidhura';

  @override
  String get statBest => 'Koha më e mirë';

  @override
  String get statAverage => 'Mesatarja';

  @override
  String get statNoHints => 'Zgjidhur pa ndihmë';

  @override
  String get statLevel => 'Niveli aktual';

  @override
  String get statTotal => 'Koha gjithsej';

  @override
  String get statHintsUsed => 'Ndihma të përdorura';

  @override
  String get statFewestMoves => 'Më pak lëvizje';

  @override
  String get statAverageMoves => 'Lëvizje mesatare';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Rekord i ri!';

  @override
  String get record => 'Rekord';

  @override
  String get statsEmpty =>
      'Ende asnjë nivel i zgjidhur. Statistikat do të shfaqen këtu pas nivelit të parë.';

  @override
  String get rule1 =>
      'Vendos një yll ose një hënë në çdo kuti. Çdo prekje e ndryshon: bosh → yll → hënë → bosh.';

  @override
  String get rule2 =>
      'Në një rresht ose kolonë mund të qëndrojnë krah për krah më së shumti dy simbole të njëjta.';

  @override
  String get rule3 => 'Çdo rresht dhe kolonë ka 3 yje dhe 3 hëna.';

  @override
  String get rule4 =>
      'Kutitë e lidhura me = duhet të jenë të njëjta, ato me × të ndryshme.';

  @override
  String get rule5 =>
      'Çdo enigmë mund të zgjidhet vetëm me logjikë, pa hamendje. Nëse ngec, Ndihmë të tregon hapin tjetër dhe pse.';

  @override
  String get hintThreeInARow =>
      'Tre simbole të njëjta nuk mund të jenë krah për krah. Ndrysho një nga kutitë e shënuara.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Rreshti i shënuar',
      'other': 'Kolona e shënuar',
    });
    return 'Çdo rresht dhe kolonë duhet të ketë 3 yje dhe 3 hëna. $_temp0 ka shumë nga ky simbol.';
  }

  @override
  String get hintSameBroken =>
      'Kutitë e lidhura me = duhet të kenë të njëjtin simbol.';

  @override
  String get hintDifferentBroken =>
      'Kutitë e lidhura me × duhet të kenë simbole të ndryshme.';

  @override
  String get hintWrongCell =>
      'Kutia e shënuar është gabim. Tani nuk shkelet asnjë rregull, por me këtë simbol enigma nuk ka zgjidhje. Pastro kutinë.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    return 'Kutia e shënuar duhet të jetë $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yje',
      'other': 'hëna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    return 'Krah për krah janë dy simbole: $_temp0. Tre të njëjta radhazi nuk lejohen, ndaj kutia e shënuar duhet të jetë $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yje',
      'other': 'hëna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    return 'Mes dy simboleve të njëjta ($_temp0) ka vetëm një kuti bosh. I njëjti simbol aty do të bënte tre radhazi, ndaj kutia e shënuar duhet të jetë $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    return 'Shenja = do të thotë se dy kutitë janë të njëjta. Fqinja është $_temp0, ndaj edhe kutia e shënuar duhet të jetë $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'yll',
      'other': 'hënë',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    return 'Shenja × do të thotë se dy kutitë janë të ndryshme. Fqinja është $_temp0, ndaj kutia e shënuar duhet të jetë $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Ky rresht',
      'other': 'Kjo kolonë',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'yje',
      'other': 'hëna',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'yje',
      'other': 'hëna',
    });
    return '$_temp0 ka tashmë 3 simbole: $_temp1. Kutitë e mbetura duhet të jenë $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'këtë rresht',
      'other': 'këtë kolonë',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'yll',
      'other': 'hënë',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'rresht',
      'other': 'kolonë',
    });
    return 'Çdo mënyrë e rregullt për të plotësuar $_temp0 vendos te kutia e shënuar: $_temp1. Mendo së bashku kutitë bosh dhe shenjat në $_temp2.';
  }

  @override
  String get daily => 'Enigma e ditës';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Enigma e ditës · $difficulty';
  }

  @override
  String get continueDaily => 'Vazhdo enigmën e ditës';

  @override
  String todaysRanking(int rank) {
    return 'Renditja e sotme · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Enigmë e re pas $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours orë $minutes min';
  }

  @override
  String get difficultyEasy => 'E lehtë';

  @override
  String get difficultyMedium => 'Mesatare';

  @override
  String get difficultyHard => 'E vështirë';

  @override
  String get dailyLabel => 'E ditës';

  @override
  String get dailyStartBody =>
      'Llogaritet vetëm përpjekja jote e parë. Ora ndalon kur je larg enigmës.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Ndihmësit në këtë enigmë: Ndihmë ×$hints, Zhbëj ×$undos. Pa gabime nuk ka.';
  }

  @override
  String get dailyStart => 'Fillo';

  @override
  String get dailyOfflineTitle => 'Pa internet';

  @override
  String get dailyOfflineBody =>
      'Enigma e ditës ka nevojë për lidhje interneti. Provo përsëri kur të jesh online.';

  @override
  String get dailyNotReady =>
      'Enigma e sotme nuk është gati ende. Provo përsëri pak më vonë.';

  @override
  String get dailyClosed =>
      'Enigma e kësaj dite është mbyllur. E radhës fillon në 00:00 UTC.';

  @override
  String get dailyFailed => 'Diçka shkoi keq. Provo përsëri pak më vonë.';

  @override
  String get dailyHelperUsedUp =>
      'Ky ndihmës është mbaruar për enigmën e sotme.';

  @override
  String get profileNameTitle => 'Emri i profilit';

  @override
  String profileNameBody(int min, int max) {
    return 'Të tjerët e shohin këtë emër në renditje. $min–$max shkronja ose shifra, me një hapësirë mes fjalëve.';
  }

  @override
  String get profileNameHint => 'Emri yt';

  @override
  String get profileNameInvalid => 'Ky emër nuk i plotëson rregullat.';

  @override
  String get save => 'Ruaj';

  @override
  String get dailySending => 'Po dërgohet rezultati…';

  @override
  String get dailySendFailed =>
      'Rezultati yt nuk u dërgua. Do të dërgohet sapo të jesh online.';

  @override
  String get retry => 'Provo përsëri';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Vendi yt: $rank nga $players';
  }

  @override
  String get leaderboard => 'Renditja';

  @override
  String get leaderboardToday => 'Sot';

  @override
  String get leaderboardYesterday => 'Dje';

  @override
  String get leaderboardNote => 'Dita ndërrohet në 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Askush nuk e ka zgjidhur ende.';

  @override
  String get leaderboardNotPlayed => 'Nuk e zgjidhe enigmën e kësaj dite.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Çmime për 3 të parët: $first / $second / $third pluhur yjesh';
  }

  @override
  String get streakTitle => 'Seria ditore';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ditë',
      one: '1 ditë',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Ngrirje: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Zgjidh enigmën e ditës çdo ditë që të rritet seria jote. Një ngrirje shpëton një ditë të humbur, por nuk i shton serisë. Çdo $week ditë fiton +$bonus pluhur yjesh.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Zgjidh edhe $solves enigma ditore për të fituar një ngrirje.';
  }

  @override
  String get streakFreezeFull =>
      'Ngrirjet e tua janë plot. Një e re fillon të mblidhet sapo të përdorësh një.';

  @override
  String get prizeTitle => 'Urime!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Dole i #$rank në enigmën e ditës së djeshme! +$dust pluhur yjesh';
  }

  @override
  String get freezeName => 'Ngrirje serie';

  @override
  String freezeInfo(int max) {
    return 'Ruan serinë tënde ditore kur humbet një ditë. Mund të mbash deri në $max.';
  }

  @override
  String get freezeBuy => 'Bli';

  @override
  String freezeConfirm(int price) {
    return 'Të blesh 1 ngrirje serie për $price pluhur yjesh?';
  }

  @override
  String get freezeBought => 'Ngrirja e serisë u ble.';

  @override
  String get profileName => 'Emri i profilit';

  @override
  String get change => 'Ndrysho';

  @override
  String freezeFull(int max) {
    return 'Mund të mbash të shumtën $max ngrirje.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Lidh';

  @override
  String get linkedGooglePlay => 'I lidhur';

  @override
  String get linkedGooglePlayDone =>
      'Profili yt është lidhur me Google Play. Lidhe edhe në një telefon të ri dhe emri, seria dhe përparimi yt vijnë me ty.';

  @override
  String get linkedGooglePlaySwitched =>
      'Kalove te profili i kësaj llogarie Google Play.';

  @override
  String get linkFailed => 'Lidhja me Google Play nuk u krye. Provo përsëri.';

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
  String get unlinkTitle => 'Të shkëputet Google Play?';

  @override
  String get unlinkBody =>
      'Përparimi yt mbetet në këtë telefon; ruajtja në re, emri dhe seria mbeten te llogaria Google Play. Për të ndërruar llogari, ndrysho llogarinë fillimisht në aplikacionin Play Games, pastaj prek sërish Lidh këtu.';

  @override
  String get unlink => 'Shkëput';

  @override
  String get unlinkDone => 'Google Play u shkëput.';

  @override
  String get adFreeActive => 'Pa reklama';

  @override
  String get redeemCode => 'Përdor një kod';

  @override
  String get redeemCodeBody =>
      'Shkruaj kodin që të është dhënë. Çdo kod funksionon një herë për llogari.';

  @override
  String get redeem => 'Përdor';

  @override
  String get codeInvalid => 'Ky kod nuk është i vlefshëm. Kontrollo shkronjat.';

  @override
  String get codeAlreadyUsed => 'E ke përdorur tashmë këtë kod.';

  @override
  String get codeUsedUp => 'Ky kod është shteruar.';

  @override
  String get codeExpired => 'Ky kod ka skaduar.';

  @override
  String get codeOffline =>
      'Përdorimi i një kodi ka nevojë për lidhje interneti.';

  @override
  String get codeRedeemed => 'Kodi u përdor';

  @override
  String codeRewardDust(int dust) {
    return '+$dust pluhur yjesh';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamat u hoqën';

  @override
  String codeRewardItem(String name) {
    return 'E re: $name';
  }

  @override
  String get codeRewardNothingNew => 'I ke tashmë të gjitha që jep ky kod.';

  @override
  String get codeAdFreeLinkTip =>
      'Lidh Google Play (Cilësimet) dhe loja pa reklama vjen me ty në një telefon të ri.';

  @override
  String get shopDust => 'Pluhur';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString pluhur yjesh';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% më shumë';
  }

  @override
  String get removeAds => 'Hiq reklamat';

  @override
  String get removeAdsBody =>
      'Mjaft më reklama mes niveleve. Mbetet me llogarinë tënde Google, edhe në një telefon të ri.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'U shtuan $dustString pluhur yjesh.';
  }

  @override
  String get storePending => 'Pagesa në pritje. Shtohet sapo të kryhet.';

  @override
  String get storeFailed => 'Blerja nuk u krye. Provo përsëri.';

  @override
  String get storeUnavailable =>
      'Blerjet nuk janë të disponueshme tani. Sigurohu që Google Play Store është i instaluar dhe i përditësuar.';

  @override
  String get dailyReminder => 'Kujtesa ditore';

  @override
  String get reminderTitle => 'Një enigmë e re e ditës është gati';

  @override
  String get reminderBody => 'Enigma e sotme të pret.';

  @override
  String reminderBodyStreak(int count) {
    return 'Mbaje gjallë serinë tënde $count-ditore!';
  }

  @override
  String get reminderAskTitle => 'Të ta kujtojmë nesër?';

  @override
  String get reminderAskBody =>
      'Mund të dërgojmë një njoftim kur enigma e radhës e ditës është gati. Mund ta çaktivizosh në Cilësimet kurdo.';

  @override
  String get reminderAskYes => 'Po, më kujto';

  @override
  String get reminderAskNo => 'Jo tani';

  @override
  String get reminderDenied =>
      'Njoftimet janë të çaktivizuara për këtë aplikacion. Mund t\'i lejosh te cilësimet e telefonit.';

  @override
  String get cloudSaveTitle => 'U gjet ruajtje në re';

  @override
  String get cloudSaveBody =>
      'Kjo llogari Google Play ka të ruajtur përparim tjetër. Cilin do të mbash? Tjetri zëvendësohet.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Reja: Niveli $level · $dust pluhur yjesh';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Ky telefon: Niveli $level · $dust pluhur yjesh';
  }

  @override
  String get cloudSaveUseCloud => 'Reja';

  @override
  String get cloudSaveUsePhone => 'Ky telefon';

  @override
  String cloudSaveRestored(int level) {
    return 'Ruajtja në re u ngarkua: Niveli $level.';
  }

  @override
  String get deleteAccount => 'Fshi llogarinë time';

  @override
  String get deleteAccountTitle => 'Të fshihet llogaria jote?';

  @override
  String get deleteAccountBody =>
      'Emri i profilit, seria, ruajtja në re dhe rreshtat e tu në renditje fshihen. Përparimi në nivele dhe pluhuri i yjeve mbeten në këtë telefon. Kjo nuk mund të zhbëhet.';

  @override
  String get deleteAccountDone => 'Llogaria jote u fshi.';

  @override
  String get delete => 'Fshi';

  @override
  String dailyServerError(String code) {
    return 'Diçka shkoi keq në server ($code). Provo përsëri pak më vonë.';
  }
}
