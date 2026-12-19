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
  String get daily => 'Þraut dagsins';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Þraut dagsins · $difficulty';
  }

  @override
  String get continueDaily => 'Halda áfram með þraut dagsins';

  @override
  String todaysRanking(int rank) {
    return 'Staðan í dag · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Ný þraut eftir $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours klst. $minutes mín.';
  }

  @override
  String get difficultyEasy => 'Létt';

  @override
  String get difficultyMedium => 'Miðlungs';

  @override
  String get difficultyHard => 'Erfitt';

  @override
  String get dailyLabel => 'Dagsins';

  @override
  String get dailyStartBody =>
      'Aðeins fyrsta tilraunin gildir. Klukkan stoppar á meðan þú ert ekki í þrautinni.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Hjálpartæki í þessari þraut: Vísbending ×$hints, Afturkalla ×$undos. Ekkert Villulaust.';
  }

  @override
  String get dailyStart => 'Byrja';

  @override
  String get dailyOfflineTitle => 'Ekkert net';

  @override
  String get dailyOfflineBody =>
      'Þraut dagsins þarf nettengingu. Reyndu aftur þegar nettenging er komin.';

  @override
  String get dailyNotReady =>
      'Þraut dagsins er ekki tilbúin enn. Reyndu aftur aðeins síðar.';

  @override
  String get dailyClosed =>
      'Þraut þessa dags er lokuð. Sú næsta byrjar kl. 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Eitthvað fór úrskeiðis. Reyndu aftur aðeins síðar.';

  @override
  String get dailyHelperUsedUp =>
      'Þetta hjálpartæki er uppurið fyrir þraut dagsins.';

  @override
  String get profileNameTitle => 'Prófílnafn';

  @override
  String profileNameBody(int min, int max) {
    return 'Aðrir sjá þetta nafn á stigatöflunni. $min–$max stafir eða tölustafir, með einu bili á milli orða.';
  }

  @override
  String get profileNameHint => 'Nafnið þitt';

  @override
  String get profileNameInvalid => 'Þetta nafn passar ekki við reglurnar.';

  @override
  String get save => 'Vista';

  @override
  String get dailySending => 'Sendi niðurstöðuna þína…';

  @override
  String get dailySendFailed =>
      'Ekki tókst að senda niðurstöðuna. Hún verður send þegar nettenging næst.';

  @override
  String get retry => 'Reyna aftur';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Sætið þitt: $rank af $players';
  }

  @override
  String get leaderboard => 'Stigatafla';

  @override
  String get leaderboardToday => 'Í dag';

  @override
  String get leaderboardYesterday => 'Í gær';

  @override
  String get leaderboardNote => 'Dagurinn skiptir kl. 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Enginn hefur leyst hana enn.';

  @override
  String get leaderboardNotPlayed => 'Þú leystir ekki þraut þessa dags.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Verðlaun fyrir efstu 3: $first / $second / $third stjörnuryk';
  }

  @override
  String get streakTitle => 'Dagleg runa';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dagar',
      one: '$n dagur',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Frystingar: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Leystu þraut dagsins á hverjum degi til að lengja rununa. Frysting bjargar degi sem þú missir af en lengir ekki rununa. Á $week daga fresti færðu +$bonus stjörnuryk.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Leystu $solves þrautir dagsins í viðbót til að fá frystingu.';
  }

  @override
  String get streakFreezeFull =>
      'Frystingarnar þínar eru fullar. Ný byrjar að safnast þegar þú notar eina.';

  @override
  String get prizeTitle => 'Til hamingju!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Þú lentir í sæti #$rank í þraut dagsins í gær! +$dust stjörnuryk';
  }

  @override
  String get freezeName => 'Runufrysting';

  @override
  String freezeInfo(int max) {
    return 'Heldur daglegu rununni þinni þegar þú missir úr dag. Þú getur átt allt að $max.';
  }

  @override
  String get freezeBuy => 'Kaupa';

  @override
  String freezeConfirm(int price) {
    return 'Kaupa 1 runufrystingu fyrir $price stjörnuryk?';
  }

  @override
  String get freezeBought => 'Runufrysting keypt.';

  @override
  String get profileName => 'Prófílnafn';

  @override
  String get change => 'Breyta';

  @override
  String freezeFull(int max) {
    return 'Þú getur átt í mesta lagi $max frystingar.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Tengja';

  @override
  String get linkedGooglePlay => 'Tengt';

  @override
  String get linkedGooglePlayDone =>
      'Prófíllinn þinn er tengdur Google Play. Tengdu hann líka í nýjum síma og nafnið, runan og framvindan fylgja með.';

  @override
  String get linkedGooglePlaySwitched =>
      'Skipt yfir í prófíl þessa Google Play-reiknings.';

  @override
  String get linkFailed =>
      'Ekki tókst að tengja við Google Play. Reyndu aftur.';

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
  String get unlinkTitle => 'Aftengja Google Play?';

  @override
  String get unlinkBody =>
      'Framvindan þín verður eftir í þessum síma; skýjavistunin, nafnið og runan verða eftir á Google Play-reikningnum. Til að skipta um reikning skaltu fyrst skipta í Play Games-forritinu og ýta svo aftur á Tengja hér.';

  @override
  String get unlink => 'Aftengja';

  @override
  String get unlinkDone => 'Google Play er aftengt.';

  @override
  String get adFreeActive => 'Auglýsingalaust';

  @override
  String get redeemCode => 'Innleysa kóða';

  @override
  String get redeemCodeBody =>
      'Sláðu inn kóðann sem þú fékkst. Hver kóði virkar einu sinni á hvern reikning.';

  @override
  String get redeem => 'Innleysa';

  @override
  String get codeInvalid => 'Þessi kóði er ekki gildur. Athugaðu stafina.';

  @override
  String get codeAlreadyUsed => 'Þú hefur þegar notað þennan kóða.';

  @override
  String get codeUsedUp => 'Þessi kóði er uppurinn.';

  @override
  String get codeExpired => 'Þessi kóði er útrunninn.';

  @override
  String get codeOffline => 'Til að innleysa kóða þarf nettengingu.';

  @override
  String get codeRedeemed => 'Kóði innleystur';

  @override
  String codeRewardDust(int dust) {
    return '+$dust stjörnuryk';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Auglýsingar fjarlægðar';

  @override
  String codeRewardItem(String name) {
    return 'Nýtt: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Þú átt nú þegar allt sem þessi kóði gefur.';

  @override
  String get codeAdFreeLinkTip =>
      'Tengdu Google Play (Stillingar) og auglýsingaleysið fylgir þér í nýjan síma.';

  @override
  String get shopDust => 'Ryk';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjörnuryk';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% meira';
  }

  @override
  String get removeAds => 'Fjarlægja auglýsingar';

  @override
  String get removeAdsBody =>
      'Engar fleiri auglýsingar á milli borða. Fylgir Google-reikningnum þínum, líka í nýjum síma.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString stjörnuryki bætt við.';
  }

  @override
  String get storePending =>
      'Greiðsla í bið. Henni er bætt við um leið og hún fer í gegn.';

  @override
  String get storeFailed => 'Kaupin gengu ekki í gegn. Reyndu aftur.';

  @override
  String get storeUnavailable =>
      'Kaup eru ekki í boði núna. Gakktu úr skugga um að Google Play Store sé uppsett og uppfært.';

  @override
  String get dailyReminder => 'Dagleg áminning';

  @override
  String get reminderTitle => 'Ný þraut dagsins er tilbúin';

  @override
  String get reminderBody => 'Þraut dagsins bíður þín.';

  @override
  String reminderBodyStreak(int count) {
    return 'Haltu $count daga rununni gangandi!';
  }

  @override
  String get reminderAskTitle => 'Minna þig á á morgun?';

  @override
  String get reminderAskBody =>
      'Við getum sent tilkynningu þegar næsta þraut dagsins er tilbúin. Þú getur slökkt á því í Stillingum hvenær sem er.';

  @override
  String get reminderAskYes => 'Já, minntu mig á';

  @override
  String get reminderAskNo => 'Ekki núna';

  @override
  String get reminderDenied =>
      'Slökkt er á tilkynningum fyrir þetta forrit. Þú getur leyft þær í stillingum símans.';

  @override
  String get cloudSaveTitle => 'Skýjavistun fannst';

  @override
  String get cloudSaveBody =>
      'Þessi Google Play-reikningur á aðra vistaða framvindu. Hvora viltu halda? Hinni verður skipt út.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Ský: Borð $level · $dust stjörnuryk';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Þessi sími: Borð $level · $dust stjörnuryk';
  }

  @override
  String get cloudSaveUseCloud => 'Ský';

  @override
  String get cloudSaveUsePhone => 'Þessi sími';

  @override
  String cloudSaveRestored(int level) {
    return 'Skýjavistun hlaðin: Borð $level.';
  }

  @override
  String get deleteAccount => 'Eyða reikningnum mínum';

  @override
  String get deleteAccountTitle => 'Eyða reikningnum þínum?';

  @override
  String get deleteAccountBody =>
      'Prófílnafninu, rununni, skýjavistuninni og línum þínum á stigatöflunni er eytt. Framvindan í borðum og stjörnurykið verða eftir í þessum síma. Ekki er hægt að afturkalla þetta.';

  @override
  String get deleteAccountDone => 'Reikningnum þínum var eytt.';

  @override
  String get delete => 'Eyða';

  @override
  String dailyServerError(String code) {
    return 'Eitthvað fór úrskeiðis á þjóninum ($code). Reyndu aftur aðeins síðar.';
  }
}
