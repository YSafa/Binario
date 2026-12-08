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
