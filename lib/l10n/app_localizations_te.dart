// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get subtitle => 'నక్షత్రాలు, చంద్రులతో తర్కపు పజిల్';

  @override
  String get play => 'ఆడండి';

  @override
  String get continueGame => 'కొనసాగించండి';

  @override
  String get howToPlay => 'ఎలా ఆడాలి';

  @override
  String get ok => 'సరే';

  @override
  String get back => 'వెనుకకు';

  @override
  String level(int n) {
    return 'స్థాయి $n';
  }

  @override
  String playLevel(int n) {
    return 'ఆడండి · స్థాయి $n';
  }

  @override
  String continueLevel(int n) {
    return 'కొనసాగించండి · స్థాయి $n';
  }

  @override
  String get levels => 'స్థాయిలు';

  @override
  String get levelNotSolved => 'ఇంకా పరిష్కరించలేదు';

  @override
  String get levelNoRecord =>
      'ఈ స్థాయికి ఇంకా రికార్డు లేదు. మళ్లీ పరిష్కరిస్తే ఇక్కడ కనిపిస్తుంది.';

  @override
  String get recordTime => 'ఉత్తమ సమయం';

  @override
  String get recordMoves => 'తక్కువ కదలికలు';

  @override
  String get recordNoHints => 'సూచనలు లేకుండా';

  @override
  String get yes => 'అవును';

  @override
  String get no => 'కాదు';

  @override
  String get cancel => 'రద్దు చేయి';

  @override
  String get abandonTitle => 'పూర్తికాని స్థాయి';

  @override
  String abandonBody(int unfinished, int next) {
    return 'స్థాయి $unfinished పూర్తి కాలేదు. దాన్ని వదిలి స్థాయి $next తెరవాలా? పూర్తికాని స్థాయిలోని పురోగతి పోతుంది.';
  }

  @override
  String get challenge => 'సవాలు ✦';

  @override
  String get challengeBody =>
      'ఈ స్థాయికి కొంచెం ఎక్కువ ఆలోచన కావాలి: మొత్తం వరుస లేదా నిలువు వరుసను ఒకేసారి చూడాల్సి రావచ్చు.';

  @override
  String get time => 'సమయం';

  @override
  String get moves => 'కదలికలు';

  @override
  String get levelLabel => 'స్థాయి';

  @override
  String get hints => 'సూచనలు';

  @override
  String get winTitle => 'పజిల్ పరిష్కారమైంది';

  @override
  String get nextLevel => 'తదుపరి స్థాయి';

  @override
  String get mainMenu => 'ప్రధాన మెనూ';

  @override
  String get hint => 'సూచన';

  @override
  String get hintTitle => 'సూచన';

  @override
  String get hintMistakeTitle => 'ఒక పొరపాటు ఉంది';

  @override
  String get applyHint => 'ఉంచు';

  @override
  String get clearCell => 'తుడిచివేయి';

  @override
  String get close => 'మూసివేయి';

  @override
  String get undo => 'వెనక్కి తీసుకో';

  @override
  String get restart => 'మళ్లీ మొదలు';

  @override
  String get rewind => 'తప్పులేని';

  @override
  String get dust => 'నక్షత్ర ధూళి';

  @override
  String get token => 'టోకెన్';

  @override
  String get free => 'ఉచితం';

  @override
  String get shop => 'దుకాణం';

  @override
  String get shopThemes => 'థీమ్‌లు';

  @override
  String get shopStars => 'నక్షత్రాలు';

  @override
  String get shopMoons => 'చంద్రులు';

  @override
  String get shopColors => 'రంగులు';

  @override
  String get helpers => 'సహాయకులు';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'సూచన',
      'undo': 'వెనక్కి తీసుకో',
      'other': 'తప్పులేని',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'తదుపరి అడుగు, దాని కారణం చూపిస్తుంది; బోర్డులో పొరపాటు ఉంటే ముందు దాన్ని.',
      'undo': 'మీ చివరి కదలికను వెనక్కి తీసుకుంటుంది.',
      'other': 'బోర్డును చివరిసారి పూర్తిగా సరిగ్గా ఉన్న స్థితికి తెచ్చి, ఆ తర్వాతి కదలికలను వెనక్కి తీసుకుంటుంది.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'మీ దగ్గర: $n';
  }

  @override
  String get all => 'అన్నీ';

  @override
  String get confirmPurchase => 'కొనుగోలు';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'కొను · $count × $name · ధూళి: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name నక్షత్ర ధూళి $priceకి. నిర్ధారించాలా?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'జోడించబడింది: $count × $name.';
  }

  @override
  String get colorFor => 'రంగు:';

  @override
  String get forStars => 'నక్షత్రాలు';

  @override
  String get forMoons => 'చంద్రులు';

  @override
  String get usedOnStars => 'నక్షత్రాలపై';

  @override
  String get usedOnMoons => 'చంద్రులపై';

  @override
  String usedOn(String where) {
    return '$where వాడుకలో ఉంది';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'చంద్రులపై',
      'other': 'నక్షత్రాలపై',
    });
    return 'ఈ రంగు $_temp0 వాడుకలో ఉంది. నక్షత్రాలు, చంద్రులు ఒకే రంగులో ఉండకూడదు.';
  }

  @override
  String get inventory => 'సేకరణ';

  @override
  String get inUse => 'వాడుకలో ఉంది';

  @override
  String get owned => 'మీది';

  @override
  String get use => 'వాడండి';

  @override
  String buyFor(int price) {
    return 'కొను · నక్షత్ర ధూళి: $price';
  }

  @override
  String get bought => 'కొన్నారు, వాడుకలో ఉంది.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'రూపం: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'రాత్రి',
      'sunset': 'సూర్యాస్తమయం',
      'ocean': 'మహాసముద్రం',
      'forest': 'అడవి',
      'lavender': 'లావెండర్',
      'aurora': 'ధ్రువ కాంతి',
      'desert': 'ఎడారి',
      'glacier': 'హిమానీనదం',
      'nebula': 'పాలపుంత',
      'coral': 'పగడపు దిబ్బ',
      'midnight': 'అర్ధరాత్రి',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'సూర్యుడు',
      'nova': 'మెరుపు',
      'polar': 'ధ్రువ నక్షత్రం',
      'vega': 'అభిజిత్',
      'halo': 'ప్రభావలయం',
      'aurora': 'ఉషస్సు',
      'comet': 'తోకచుక్క',
      'zenith': 'శిరోబిందువు',
      'ember': 'నిప్పుకణిక',
      'astra': 'అస్త్ర',
      'lyra': 'వీణ',
      'sirius': 'లుబ్ధకం',
      'dawn': 'వేకువ',
      'pulse': 'నాడి',
      'prism': 'పట్టకం',
      'cosmos': 'విశ్వం',
      'flare': 'జ్వాల',
      'arctic': 'మంచు',
      'lotus': 'కమలం',
      'ion': 'అయాను',
      'crown': 'కిరీటం',
      'echo': 'ప్రతిధ్వని',
      'orbit': 'కక్ష్య',
      'radiant': 'కాంతి పుంజం',
      'solstice': 'అయనాంతం',
      'mirage': 'ఎండమావి',
      'nebula': 'నిహారిక',
      'photon': 'ఫోటాన్',
      'celeste': 'ఆకాశం',
      'equinox': 'విషువత్తు',
      'lumen': 'వెలుగు',
      'quasar': 'క్వాసార్',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'నెలవంక',
      'dusk': 'సంధ్య',
      'eclipse': 'చంద్రగ్రహణం',
      'tide': 'పోటు',
      'selene': 'పౌర్ణమి',
      'noctis': 'చీకటి',
      'crescent': 'బిలం',
      'velvet': 'మఖమల్',
      'indigo': 'రాత్రి నీలం',
      'twilight': 'సాయంత్రం',
      'dream': 'కల',
      'misty': 'పొగమంచు',
      'opal': 'ఓపల్',
      'bluehour': 'నీలి వేళ',
      'iris': 'ఐరిస్',
      'astral': 'చుక్కల రాత్రి',
      'rosemoon': 'గులాబీ చంద్రుడు',
      'coral': 'పగడం',
      'blush': 'ఎరుపు',
      'amethyst': 'ఊదారత్నం',
      'lavender': 'పాలరాయి',
      'marine': 'సముద్రం',
      'lagoon': 'అఖాతం',
      'mint': 'పిల్లగాలి',
      'jade': 'పచ్చ',
      'pearl': 'ముత్యం',
      'frost': 'హిమబిందువు',
      'silver': 'వెండి',
      'cloud': 'దూది',
      'moonstone': 'చంద్రకాంత శిల',
      'horizon': 'దిగంతం',
      'aether': 'ఈథర్',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'బంగారు',
      'cb692f6': 'ఊదా',
      'cfde047': 'నిమ్మ',
      'cfbbf24': 'పొద్దుతిరుగుడు',
      'cf59e0b': 'కాషాయం',
      'cd97706': 'తేనె',
      'cfdba74': 'పీచ్',
      'cfb923c': 'కమలా',
      'cf97316': 'నారింజ',
      'cff8a5b': 'సాల్మన్',
      'cfb7185': 'గులాబీ',
      'cfda4af': 'లేత గులాబీ',
      'cf472b6': 'పింక్',
      'cf0abfc': 'ఆర్కిడ్',
      'ce879f9': 'ఫుషియా',
      'cd8b4fe': 'లైలాక్',
      'cc084fc': 'జామూన్',
      'ca78bfa': 'వయొలెట్',
      'c8b5cf6': 'ద్రాక్ష',
      'ca5b4fc': 'మేఘం',
      'c818cf8': 'బిళ్ళగన్నేరు',
      'c7c83fd': 'ఐరిస్',
      'c6366f1': 'నీలిమందు',
      'c93c5fd': 'మంచు నీలం',
      'c60a5fa': 'ఆకాశ నీలం',
      'c38bdf8': 'సముద్ర నీలం',
      'c0ea5e9': 'నీలమణి',
      'c67e8f9': 'ఆక్వామెరీన్',
      'c22d3ee': 'ఫిరోజా',
      'c5eead4': 'నీటి పచ్చ',
      'c2dd4bf': 'కయ్య',
      'c14b8a6': 'నీలి పచ్చ',
      'c6ee7b7': 'పుదీనా',
      'c86efac': 'మొలక',
      'ca3e635': 'లైమ్',
      'cbef264': 'పిస్తా',
      'cd9f99d': 'టీ పచ్చ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x నక్షత్ర ధూళి · ప్రకటన చూడండి';

  @override
  String dustAdOffer(int dust) {
    return 'ప్రకటన చూడండి +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'మీకు నక్షత్ర ధూళి వచ్చింది: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'బహుమతి రెట్టింపు: నక్షత్ర ధూళి +$dust.';
  }

  @override
  String get adUnavailable =>
      'ఇప్పుడు ప్రకటన లోడ్ కాలేదు. కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get privacyOptions => 'గోప్యతా ఎంపికలు';

  @override
  String get notEnoughDust =>
      'తగినంత నక్షత్ర ధూళి లేదు. మరింత పొందడానికి స్థాయిలను పరిష్కరించండి.';

  @override
  String get noMistakes => 'పొరపాట్లు లేవు, మీ బోర్డు సరైన దారిలో ఉంది.';

  @override
  String get alreadyChecked =>
      'ఈ బోర్డును మీరు ఇప్పటికే తనిఖీ చేశారు. ముందు కొత్త కదలిక చేయండి.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'నక్షత్ర ధూళి: $dust · సూచనలు: $hintTokens · వెనక్కి: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'సూచనలు +$hints, వెనక్కి +$undos';
  }

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get sfxVolume => 'ధ్వని ప్రభావాలు';

  @override
  String get darkTheme => 'డార్క్ థీమ్';

  @override
  String get vibration => 'కంపనం';

  @override
  String get language => 'భాష';

  @override
  String get languageSoon => 'త్వరలో';

  @override
  String get backToMenu => 'ప్రధాన మెనూకు తిరిగి వెళ్ళు';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · వెర్షన్ $version';
  }

  @override
  String get tutorial => 'ట్యుటోరియల్';

  @override
  String get openTutorial => 'ట్యుటోరియల్ తెరవండి';

  @override
  String get skip => 'దాటవేయి';

  @override
  String get start => 'ప్రారంభించు';

  @override
  String get tutorialWrong => 'ఇంకా కాదు, మరోసారి నొక్కండి.';

  @override
  String get tutorialWell => 'అద్భుతం!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'నొక్కి ఉంచండి',
      'pair': 'పక్కపక్కనే గరిష్టంగా రెండు',
      'lineFull': 'సగం నక్షత్రాలు, సగం చంద్రులు',
      'constraint': '= మరియు × గుర్తులు',
      'other': 'మీరు సిద్ధం!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'గడిని నొక్కిన ప్రతిసారీ మారుతుంది: ఖాళీ → నక్షత్రం → చంద్రుడు. మెరుస్తున్న గడిలో నక్షత్రం ఉంచండి.',
      'pair': 'వరుసలో లేదా నిలువు వరుసలో ఒకే రకమైన మూడు గుర్తులు పక్కపక్కనే ఉండకూడదు. చిక్కుకుంటే సూచన సహాయం చేస్తుంది: కింద ఉన్న సూచన బటన్ నొక్కండి.',
      'lineFull': 'ప్రతి వరుసలో, నిలువు వరుసలో 3 నక్షత్రాలు, 3 చంద్రులు ఉంటాయి. ఈ వరుసలో పొరపాటున నాలుగో చంద్రుడు ఉంచబడ్డాడు. వెనక్కి తీసుకో మీ చివరి కదలికను వెనక్కి తీసుకుంటుంది: వెనక్కి తీసుకో బటన్ నొక్కండి.',
      'constraint': '= తో కలిసిన గడులు ఒకేలా, × తో కలిసినవి వేరుగా ఉంటాయి. మీ చివరి రెండు కదలికల్లో పొరపాటు ఉంది. తప్పులేని బోర్డును చివరిసారి పూర్తిగా సరిగ్గా ఉన్న స్థితికి తెస్తుంది: తప్పులేని బటన్ నొక్కండి.',
      'other': 'ప్రతి పజిల్ ఊహ లేకుండా కేవలం తర్కంతోనే పరిష్కారమవుతుంది. సూచన, వెనక్కి తీసుకో, తప్పులేని ప్రతి స్థాయిలో మీతో ఉంటాయి. ఆనందించండి!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'సూచన తదుపరి అడుగు, కారణం చూపిస్తుంది: గుర్తించిన రెండు చంద్రుల పక్కన మూడో చంద్రుడు ఉండలేడు. మెరుస్తున్న గడిలో నక్షత్రం ఉంచండి.',
      'lineFull': 'చంద్రుణ్ణి వెనక్కి తీసుకున్నాం. ఈ వరుసలో ఇప్పటికే 3 చంద్రులు ఉన్నారు; చివరి గడిలో ఏం రావాలి?',
      'constraint': 'తప్పు కదలికలను వెనక్కి తీసుకున్నాం. పక్క గడి చంద్రుడు, మధ్యలో = ఉంది; మెరుస్తున్న గడిలో ఏం రావాలి?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'సహాయకులు, బహుమతులు';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ప్రతి స్థాయిలో ఉచితం: సూచనలు $hints, వెనక్కి $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ప్రతి $every స్థాయిలకు మొదటి పరిష్కారంతో సూచనలు +$hints, వెనక్కి +$undos వస్తాయి.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ఉచిత వాడకాలు, టోకెన్లు అయిపోతే సహాయకులకు నక్షత్ర ధూళి ఖర్చవుతుంది: సూచన $hint, వెనక్కి $undo, తప్పులేని $rewind. దుకాణంలోని సహాయకులు ట్యాబ్‌లో ముందే కొనవచ్చు.';
  }

  @override
  String get helperRuleCheck =>
      'తప్పులేని ఒకే బోర్డును రెండుసార్లు తనిఖీ చేయదు; మళ్లీ వాడే ముందు కొత్త కదలిక చేయండి.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'కొత్త స్థాయిని మొదటిసారి పరిష్కరిస్తే నక్షత్ర ధూళి: $reward, సూచనలు లేకుండా అయితే మరో +$bonus. సవాలు స్థాయిల్లో బహుమతి $multiplier రెట్లు.';
  }

  @override
  String get statsTitle => 'గణాంకాలు';

  @override
  String get statSolved => 'పరిష్కరించినవి';

  @override
  String get statBest => 'ఉత్తమ సమయం';

  @override
  String get statAverage => 'సగటు';

  @override
  String get statNoHints => 'సూచనలు లేకుండా పరిష్కరించినవి';

  @override
  String get statLevel => 'ప్రస్తుత స్థాయి';

  @override
  String get statTotal => 'మొత్తం సమయం';

  @override
  String get statHintsUsed => 'వాడిన సూచనలు';

  @override
  String get statFewestMoves => 'తక్కువ కదలికలు';

  @override
  String get statAverageMoves => 'సగటు కదలికలు';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'కొత్త రికార్డు!';

  @override
  String get record => 'రికార్డు';

  @override
  String get statsEmpty =>
      'ఇంకా పరిష్కరించిన స్థాయిలు లేవు. మొదటి స్థాయి తర్వాత మీ గణాంకాలు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get rule1 =>
      'ప్రతి గడిలో నక్షత్రం లేదా చంద్రుణ్ణి ఉంచండి. ప్రతి నొక్కుడుకు మారుతుంది: ఖాళీ → నక్షత్రం → చంద్రుడు → ఖాళీ.';

  @override
  String get rule2 =>
      'వరుసలో లేదా నిలువు వరుసలో గరిష్టంగా రెండు ఒకే గుర్తులు పక్కపక్కనే ఉండవచ్చు.';

  @override
  String get rule3 =>
      'ప్రతి వరుసలో, నిలువు వరుసలో 3 నక్షత్రాలు, 3 చంద్రులు ఉంటాయి.';

  @override
  String get rule4 => '= తో కలిసిన గడులు ఒకేలా, × తో కలిసినవి వేరుగా ఉండాలి.';

  @override
  String get rule5 =>
      'ప్రతి పజిల్‌ను ఊహ లేకుండా కేవలం తర్కంతో పరిష్కరించవచ్చు. చిక్కుకుంటే సూచన తదుపరి అడుగు, కారణం చూపిస్తుంది.';

  @override
  String get hintThreeInARow =>
      'ఒకే రకమైన మూడు గుర్తులు పక్కపక్కనే ఉండకూడదు. గుర్తించిన గడుల్లో ఒకదాన్ని మార్చండి.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'వరుసలో',
      'other': 'నిలువు వరుసలో',
    });
    return 'ప్రతి వరుసలో, నిలువు వరుసలో 3 నక్షత్రాలు, 3 చంద్రులు ఉండాలి. గుర్తించిన $_temp0 ఈ గుర్తు ఎక్కువగా ఉంది.';
  }

  @override
  String get hintSameBroken => '= తో కలిసిన గడుల్లో ఒకే గుర్తు ఉండాలి.';

  @override
  String get hintDifferentBroken =>
      '× తో కలిసిన గడుల్లో వేర్వేరు గుర్తులు ఉండాలి.';

  @override
  String get hintWrongCell =>
      'గుర్తించిన గడి తప్పు. ఇప్పుడు ఏ నియమమూ ఉల్లంఘించబడలేదు, కానీ ఈ గుర్తుతో పజిల్ పరిష్కారం కాదు. గడిని తుడిచివేయండి.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    return 'గుర్తించిన గడిలో $_temp0 ఉండాలి.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'నక్షత్రాలు',
      'other': 'చంద్రులు',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    return 'రెండు $_temp0 పక్కపక్కనే ఉన్నాయి. మూడు వరుసగా ఉండకూడదు, కాబట్టి గుర్తించిన గడిలో $_temp1 ఉండాలి.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'నక్షత్రాల',
      'other': 'చంద్రుల',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    return 'రెండు $_temp0 మధ్య ఒకే ఒక ఖాళీ గడి ఉంది. అక్కడ $_temp1 పెడితే మూడు వరుసగా వస్తాయి, కాబట్టి గుర్తించిన గడిలో $_temp2 ఉండాలి.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    return '= అంటే రెండు గడులు ఒకేలా ఉంటాయి. పక్క గడిలో $_temp0 ఉంది, కాబట్టి గుర్తించిన గడిలో కూడా $_temp1 ఉండాలి.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    return '× అంటే రెండు గడులు వేరుగా ఉంటాయి. పక్క గడిలో $_temp0 ఉంది, కాబట్టి గుర్తించిన గడిలో $_temp1 ఉండాలి.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'వరుసలో',
      'other': 'నిలువు వరుసలో',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'నక్షత్రాలు',
      'other': 'చంద్రులు',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రాలు',
      'other': 'చంద్రులు',
    });
    return 'ఈ $_temp0 ఇప్పటికే 3 $_temp1 ఉన్నాయి. మిగిలిన గడుల్లో $_temp2 ఉండాలి.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'వరుసను',
      'other': 'నిలువు వరుసను',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'నక్షత్రం',
      'other': 'చంద్రుడు',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'వరుసలోని',
      'other': 'నిలువు వరుసలోని',
    });
    return 'ఈ $_temp0 నియమాల ప్రకారం నింపే ప్రతి మార్గంలోనూ గుర్తించిన గడిలో $_temp1 వస్తుంది. $_temp2 ఖాళీ గడులు, గుర్తుల గురించి కలిపి ఆలోచించండి.';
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
