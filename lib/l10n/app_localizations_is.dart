// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Icelandic (`is`).
class AppLocalizationsIs extends AppLocalizations {
  AppLocalizationsIs([String locale = 'is']) : super(locale);

  @override
  String get subtitle => 'Rökþraut með stjörnum og tunglum';

  @override
  String get play => 'Spila';

  @override
  String get continueGame => 'Halda áfram';

  @override
  String get howToPlay => 'Leiðbeiningar';

  @override
  String get ok => 'Í lagi';

  @override
  String get back => 'Til baka';

  @override
  String level(int n) {
    return 'Borð $n';
  }

  @override
  String playLevel(int n) {
    return 'Spila · Borð $n';
  }

  @override
  String continueLevel(int n) {
    return 'Halda áfram · Borð $n';
  }

  @override
  String get levels => 'Borð';

  @override
  String get levelNotSolved => 'Ekki leyst enn';

  @override
  String get levelNoRecord =>
      'Þetta borð á ekkert met enn. Leystu það aftur til að sjá það hér.';

  @override
  String get recordTime => 'Besti tími';

  @override
  String get recordMoves => 'Fæstir leikir';

  @override
  String get recordNoHints => 'Án vísbendinga';

  @override
  String get yes => 'Já';

  @override
  String get no => 'Nei';

  @override
  String get cancel => 'Hætta við';

  @override
  String get abandonTitle => 'Hálfklárað borð';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Borð $unfinished er ekki klárað. Viltu yfirgefa það og opna borð $next? Framvindan í hálfkláraða borðinu tapast.';
  }

  @override
  String get challenge => 'Áskorun ✦';

  @override
  String get challengeBody =>
      'Þetta borð krefst aðeins meiri hugsunar: þú gætir þurft að skoða heila röð eða dálk í einu.';

  @override
  String get time => 'Tími';

  @override
  String get moves => 'Leikir';

  @override
  String get levelLabel => 'Borð';

  @override
  String get hints => 'Vísbendingar';

  @override
  String get winTitle => 'Þrautin er leyst';

  @override
  String get nextLevel => 'Næsta borð';

  @override
  String get mainMenu => 'Aðalvalmynd';

  @override
  String get hint => 'Vísbending';

  @override
  String get hintTitle => 'Vísbending';

  @override
  String get hintMistakeTitle => 'Það er villa';

  @override
  String get applyHint => 'Setja';

  @override
  String get clearCell => 'Hreinsa';

  @override
  String get close => 'Loka';

  @override
  String get undo => 'Afturkalla';

  @override
  String get restart => 'Byrja aftur';

  @override
  String get rewind => 'Villulaust';

  @override
  String get dust => 'Stjörnuryk';

  @override
  String get token => 'Peningur';

  @override
  String get free => 'Ókeypis';

  @override
  String get shop => 'Verslun';

  @override
  String get shopThemes => 'Þemu';

  @override
  String get shopStars => 'Stjörnur';

  @override
  String get shopMoons => 'Tungl';

  @override
  String get shopColors => 'Litir';

  @override
  String get helpers => 'Hjálpartæki';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Vísbending',
      'undo': 'Afturkalla',
      'other': 'Villulaust',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'Sýnir næsta skref og af hverju; ef villa er á borðinu, fyrst hana.',
      'undo': 'Afturkallar síðasta leikinn þinn.',
      'other': 'Færir borðið aftur þangað sem það var síðast alveg rétt og afturkallar leikina á eftir.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Þú átt: $n';
  }

  @override
  String get all => 'Allt';

  @override
  String get confirmPurchase => 'Kaup';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Kaupa · $count × $name · ryk: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name fyrir stjörnuryk: $price. Staðfesta?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Bætt við: $count × $name.';
  }

  @override
  String get colorFor => 'Litur:';

  @override
  String get forStars => 'Stjörnur';

  @override
  String get forMoons => 'Tungl';

  @override
  String get usedOnStars => 'á stjörnum';

  @override
  String get usedOnMoons => 'á tunglum';

  @override
  String usedOn(String where) {
    return 'Í notkun $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'tunglunum',
      'other': 'stjörnunum',
    });
    return 'Þessi litur er í notkun á $_temp0. Stjörnur og tungl mega ekki vera í sama lit.';
  }

  @override
  String get inventory => 'Birgðir';

  @override
  String get inUse => 'Í notkun';

  @override
  String get owned => 'Í eigu';

  @override
  String get use => 'Nota';

  @override
  String buyFor(int price) {
    return 'Kaupa · stjörnuryk: $price';
  }

  @override
  String get bought => 'Keypt og í notkun.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Útlit: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Nótt',
      'sunset': 'Sólsetur',
      'ocean': 'Haf',
      'forest': 'Skógur',
      'lavender': 'Lofnarblóm',
      'aurora': 'Norðurljós',
      'desert': 'Eyðimörk',
      'glacier': 'Jökull',
      'nebula': 'Vetrarbraut',
      'coral': 'Rif',
      'midnight': 'Miðnætti',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sól',
      'nova': 'Neisti',
      'polar': 'Pólstjarna',
      'vega': 'Vega',
      'halo': 'Geislabaugur',
      'aurora': 'Dagrenning',
      'comet': 'Halastjarna',
      'zenith': 'Hvirfilpunktur',
      'ember': 'Glóð',
      'astra': 'Astra',
      'lyra': 'Harpa',
      'sirius': 'Síríus',
      'dawn': 'Morgunroði',
      'pulse': 'Púls',
      'prism': 'Strendingur',
      'cosmos': 'Alheimur',
      'flare': 'Logi',
      'arctic': 'Frost',
      'lotus': 'Lótus',
      'ion': 'Jón',
      'crown': 'Kóróna',
      'echo': 'Bergmál',
      'orbit': 'Sporbraut',
      'radiant': 'Ljómi',
      'solstice': 'Sólstöður',
      'mirage': 'Hillingar',
      'nebula': 'Geimþoka',
      'photon': 'Ljóseind',
      'celeste': 'Himinn',
      'equinox': 'Jafndægur',
      'lumen': 'Ljós',
      'quasar': 'Dulstirni',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Sigð',
      'dusk': 'Ljósaskipti',
      'eclipse': 'Myrkvi',
      'tide': 'Flóð',
      'selene': 'Fullt tungl',
      'noctis': 'Myrkur',
      'crescent': 'Gígur',
      'velvet': 'Flauel',
      'indigo': 'Næturblár',
      'twilight': 'Kvöld',
      'dream': 'Draumur',
      'misty': 'Þokukennt',
      'opal': 'Ópall',
      'bluehour': 'Bláa stundin',
      'iris': 'Lithimna',
      'astral': 'Stjörnubjart',
      'rosemoon': 'Rósatungl',
      'coral': 'Kórall',
      'blush': 'Roði',
      'amethyst': 'Ametýst',
      'lavender': 'Marmari',
      'marine': 'Sjór',
      'lagoon': 'Vík',
      'mint': 'Gola',
      'jade': 'Jaði',
      'pearl': 'Perla',
      'frost': 'Hrím',
      'silver': 'Silfur',
      'cloud': 'Bómull',
      'moonstone': 'Tunglsteinn',
      'horizon': 'Sjóndeildarhringur',
      'aether': 'Ljósvaki',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Gull',
      'cb692f6': 'Fjólublár',
      'cfde047': 'Sítróna',
      'cfbbf24': 'Sólblóm',
      'cf59e0b': 'Raf',
      'cd97706': 'Hunang',
      'cfdba74': 'Ferskja',
      'cfb923c': 'Mandarína',
      'cf97316': 'Appelsínugulur',
      'cff8a5b': 'Lax',
      'cfb7185': 'Rós',
      'cfda4af': 'Púðurbleikur',
      'cf472b6': 'Bleikur',
      'cf0abfc': 'Brönugras',
      'ce879f9': 'Fúksía',
      'cd8b4fe': 'Sýrena',
      'cc084fc': 'Ametýst',
      'ca78bfa': 'Fjóla',
      'c8b5cf6': 'Vínber',
      'ca5b4fc': 'Ský',
      'c818cf8': 'Vinka',
      'c7c83fd': 'Sverðlilja',
      'c6366f1': 'Indígó',
      'c93c5fd': 'Ísblár',
      'c60a5fa': 'Himinblár',
      'c38bdf8': 'Sjór',
      'c0ea5e9': 'Safír',
      'c67e8f9': 'Akvamarín',
      'c22d3ee': 'Grænblár',
      'c5eead4': 'Vatnsgrænn',
      'c2dd4bf': 'Lón',
      'c14b8a6': 'Blágrænn',
      'c6ee7b7': 'Mynta',
      'c86efac': 'Sproti',
      'ca3e635': 'Límóna',
      'cbef264': 'Pistasía',
      'cd9f99d': 'Tegrænn',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x stjörnuryk · Horfa á auglýsingu';

  @override
  String dustAdOffer(int dust) {
    return 'Horfa á auglýsingu +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Þú fékkst stjörnuryk: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Verðlaun tvöfölduð: stjörnuryk +$dust.';
  }

  @override
  String get adUnavailable =>
      'Ekki tókst að hlaða auglýsingunni núna. Reyndu aftur eftir smástund.';

  @override
  String get privacyOptions => 'Persónuverndarstillingar';

  @override
  String get notEnoughDust =>
      'Þú átt ekki nóg stjörnuryk. Leystu borð til að fá meira.';

  @override
  String get noMistakes => 'Engar villur, borðið þitt er á réttri leið.';

  @override
  String get alreadyChecked =>
      'Þú hefur þegar athugað þetta borð. Gerðu fyrst nýjan leik.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Stjörnuryk: $dust · Vísbendingar: $hintTokens · Afturkallanir: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Vísbendingar +$hints, Afturkallanir +$undos';
  }

  @override
  String get settings => 'Stillingar';

  @override
  String get sfxVolume => 'Hljóðbrellur';

  @override
  String get darkTheme => 'Dökkt þema';

  @override
  String get vibration => 'Titringur';

  @override
  String get language => 'Tungumál';

  @override
  String get languageSoon => 'Væntanlegt';

  @override
  String get backToMenu => 'Aftur í aðalvalmynd';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Útgáfa $version';
  }

  @override
  String get tutorial => 'Kennsla';

  @override
  String get openTutorial => 'Opna kennslu';

  @override
  String get skip => 'Sleppa';

  @override
  String get start => 'Byrja';

  @override
  String get tutorialWrong => 'Ekki enn, ýttu einu sinni enn.';

  @override
  String get tutorialWell => 'Frábært!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ýttu til að setja',
      'pair': 'Mest tvö hlið við hlið',
      'lineFull': 'Hálft stjörnur, hálft tungl',
      'constraint': 'Táknin = og ×',
      'other': 'Þú ert tilbúin(n)!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Hver snerting breytir reitnum: tómur → stjarna → tungl. Settu stjörnu í glóandi reitinn.',
      'pair': 'Í röð eða dálki mega ekki vera þrjú eins tákn hlið við hlið. Ef þú festist hjálpar Vísbending: ýttu á Vísbending hér fyrir neðan.',
      'lineFull': 'Hver röð og dálkur hefur 3 stjörnur og 3 tungl. Fjórða tunglið lenti óvart í þessari röð. Afturkalla afturkallar síðasta leikinn þinn: ýttu á Afturkalla.',
      'constraint': 'Reitir tengdir með = eru eins, með × ólíkir. Síðustu tveir leikirnir þínir innihalda villu. Villulaust færir borðið aftur þangað sem það var síðast alveg rétt: ýttu á Villulaust.',
      'other': 'Hverja þraut má leysa með rökhugsun einni, án ágiskana. Vísbending, Afturkalla og Villulaust fylgja þér í hverju borði. Góða skemmtun!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Vísbending sýnir næsta skref og af hverju: þriðja tunglið má ekki vera við hlið merktu tunglanna tveggja. Settu stjörnu í glóandi reitinn.',
      'lineFull': 'Tunglið var afturkallað. Röðin hefur þegar 3 tungl; hvað á að fara í síðasta reitinn?',
      'constraint': 'Röngu leikirnir voru afturkallaðir. Nágrannareiturinn er tungl og á milli þeirra er =; hvað á að fara í glóandi reitinn?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Hjálpartæki og verðlaun';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Í hverju borði færðu ókeypis: vísbendingar $hints, afturkallanir $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Fyrir hvert $every. borð gefur fyrsta lausn vísbendingar +$hints og afturkallanir +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Þegar ókeypis notkun og peningar klárast kosta hjálpartæki stjörnuryk: vísbending $hint, afturkalla $undo, Villulaust $rewind. Þú getur líka keypt þau fyrirfram í flipanum Hjálpartæki í versluninni.';
  }

  @override
  String get helperRuleCheck =>
      'Villulaust athugar ekki sama borðið tvisvar; gerðu nýjan leik áður en þú notar það aftur.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Að leysa nýtt borð í fyrsta sinn gefur stjörnuryk: $reward, og +$bonus meira án vísbendinga. Áskoranir gefa $multiplier sinnum meira.';
  }

  @override
  String get statsTitle => 'Tölfræði';

  @override
  String get statSolved => 'Leyst';

  @override
  String get statBest => 'Besti tími';

  @override
  String get statAverage => 'Meðaltal';

  @override
  String get statNoHints => 'Leyst án vísbendinga';

  @override
  String get statLevel => 'Núverandi borð';

  @override
  String get statTotal => 'Heildartími';

  @override
  String get statHintsUsed => 'Notaðar vísbendingar';

  @override
  String get statFewestMoves => 'Fæstir leikir';

  @override
  String get statAverageMoves => 'Leikir að meðaltali';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (B$level)';
  }

  @override
  String get newRecord => 'Nýtt met!';

  @override
  String get record => 'Met';

  @override
  String get statsEmpty =>
      'Engin borð leyst enn. Tölfræðin þín birtist hér eftir fyrsta borðið.';

  @override
  String get rule1 =>
      'Settu stjörnu eða tungl í hvern reit. Hver snerting breytir honum: tómur → stjarna → tungl → tómur.';

  @override
  String get rule2 =>
      'Í röð eða dálki mega mest tvö eins tákn vera hlið við hlið.';

  @override
  String get rule3 => 'Hver röð og dálkur hefur 3 stjörnur og 3 tungl.';

  @override
  String get rule4 => 'Reitir tengdir með = verða að vera eins, með × ólíkir.';

  @override
  String get rule5 =>
      'Hverja þraut má leysa með rökhugsun einni, án ágiskana. Ef þú festist sýnir Vísbending næsta skref og af hverju.';

  @override
  String get hintThreeInARow =>
      'Þrjú eins tákn mega ekki vera hlið við hlið. Breyttu einum af merktu reitunum.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'a röðin',
      'other': 'i dálkurinn',
    });
    return 'Hver röð og dálkur verður að hafa 3 stjörnur og 3 tungl. Merkt$_temp0 hefur of mikið af þessu tákni.';
  }

  @override
  String get hintSameBroken => 'Reitir tengdir með = verða að hafa sama tákn.';

  @override
  String get hintDifferentBroken =>
      'Reitir tengdir með × verða að hafa ólík tákn.';

  @override
  String get hintWrongCell =>
      'Merkti reiturinn er rangur. Engin regla er brotin núna, en með þessu tákni er ekki hægt að leysa þrautina. Hreinsaðu reitinn.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    return 'Í merkta reitnum verður að vera $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjörnur',
      'other': 'tungl',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    return 'Hlið við hlið eru tvö tákn: $_temp0. Þrjú eins í röð eru ekki leyfð, svo í merkta reitnum verður að vera $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjörnur',
      'other': 'tungl',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    return 'Á milli tveggja eins tákna ($_temp0) er einn tómur reitur. Sama tákn þar myndi gera þrjú í röð, svo í merkta reitnum verður að vera $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    return 'Táknið = þýðir að reitirnir eru eins. Í nágrannareitnum er $_temp0, svo í merkta reitnum verður líka að vera $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    return 'Táknið × þýðir að reitirnir eru ólíkir. Í nágrannareitnum er $_temp0, svo í merkta reitnum verður að vera $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Þessi röð',
      'other': 'Þessi dálkur',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stjörnur',
      'other': 'tungl',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stjörnur',
      'other': 'tungl',
    });
    return '$_temp0 hefur þegar 3 tákn: $_temp1. Í hinum reitunum verða að vera $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'þessa röð',
      'other': 'þennan dálk',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'stjarna',
      'other': 'tungl',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'röðinni',
      'other': 'dálkinum',
    });
    return 'Hver regluleg leið til að fylla $_temp0 setur í merkta reitinn: $_temp1. Hugsaðu um tómu reitina og táknin í $_temp2 saman.';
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
