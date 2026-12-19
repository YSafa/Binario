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
    return '$value (స్థాయి $level)';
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
  String get daily => 'రోజువారీ పజిల్';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'రోజువారీ పజిల్ · $difficulty';
  }

  @override
  String get continueDaily => 'రోజువారీ పజిల్ కొనసాగించు';

  @override
  String todaysRanking(int rank) {
    return 'నేటి ర్యాంకింగ్ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'కొత్త పజిల్ $timeలో';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours గం $minutes ని';
  }

  @override
  String get difficultyEasy => 'సులభం';

  @override
  String get difficultyMedium => 'మధ్యస్థం';

  @override
  String get difficultyHard => 'కష్టం';

  @override
  String get dailyLabel => 'రోజువారీ';

  @override
  String get dailyStartBody =>
      'మీ మొదటి ప్రయత్నం మాత్రమే లెక్కలోకి వస్తుంది. మీరు పజిల్ నుండి దూరంగా ఉన్నప్పుడు గడియారం ఆగుతుంది.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ఈ పజిల్‌లో సహాయకులు: సూచన ×$hints, వెనక్కి తీసుకో ×$undos. తప్పులేని లేదు.';
  }

  @override
  String get dailyStart => 'ప్రారంభించు';

  @override
  String get dailyOfflineTitle => 'ఇంటర్నెట్ లేదు';

  @override
  String get dailyOfflineBody =>
      'రోజువారీ పజిల్‌కు ఇంటర్నెట్ కనెక్షన్ అవసరం. ఆన్‌లైన్‌కు వచ్చాక మళ్లీ ప్రయత్నించండి.';

  @override
  String get dailyNotReady =>
      'నేటి పజిల్ ఇంకా సిద్ధం కాలేదు. కొంచెం తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get dailyClosed =>
      'ఈ రోజు పజిల్ మూసివేయబడింది. తదుపరిది 00:00 UTCకి మొదలవుతుంది.';

  @override
  String get dailyFailed =>
      'ఏదో తప్పు జరిగింది. కొంచెం తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get dailyHelperUsedUp => 'నేటి పజిల్‌కు ఈ సహాయకుడు అయిపోయాడు.';

  @override
  String get profileNameTitle => 'ప్రొఫైల్ పేరు';

  @override
  String profileNameBody(int min, int max) {
    return 'లీడర్‌బోర్డ్‌లో ఇతరులు ఈ పేరు చూస్తారు. $min–$max అక్షరాలు లేదా అంకెలు, పదాల మధ్య ఒక్కో ఖాళీ.';
  }

  @override
  String get profileNameHint => 'మీ పేరు';

  @override
  String get profileNameInvalid => 'ఈ పేరు నియమాలకు సరిపోలేదు.';

  @override
  String get save => 'సేవ్ చేయి';

  @override
  String get dailySending => 'మీ ఫలితం పంపబడుతోంది…';

  @override
  String get dailySendFailed =>
      'మీ ఫలితాన్ని పంపలేకపోయాం. ఆన్‌లైన్‌కు రాగానే పంపబడుతుంది.';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించు';

  @override
  String dailyYourRank(int rank, int players) {
    return 'మీ స్థానం: $playersలో $rank';
  }

  @override
  String get leaderboard => 'లీడర్‌బోర్డ్';

  @override
  String get leaderboardToday => 'ఈరోజు';

  @override
  String get leaderboardYesterday => 'నిన్న';

  @override
  String get leaderboardNote => 'రోజు 00:00 UTCకి మారుతుంది';

  @override
  String get leaderboardEmpty => 'ఇంకా ఎవరూ దీన్ని పరిష్కరించలేదు.';

  @override
  String get leaderboardNotPlayed => 'మీరు ఈ రోజు పజిల్‌ను పరిష్కరించలేదు.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'టాప్ 3కి బహుమతులు: $first / $second / $third నక్షత్ర ధూళి';
  }

  @override
  String get streakTitle => 'రోజువారీ వరుస';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n రోజులు',
      one: '1 రోజు',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ఫ్రీజ్‌లు: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'మీ వరుసను పెంచడానికి ప్రతిరోజూ రోజువారీ పజిల్ పరిష్కరించండి. ఫ్రీజ్ తప్పిన ఒక రోజును కాపాడుతుంది, కానీ వరుసకు జోడించదు. ప్రతి $week రోజులకు మీకు +$bonus నక్షత్ర ధూళి వస్తుంది.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ఒక ఫ్రీజ్ పొందడానికి ఇంకా $solves రోజువారీ పజిల్స్ పరిష్కరించండి.';
  }

  @override
  String get streakFreezeFull =>
      'మీ ఫ్రీజ్‌లు నిండి ఉన్నాయి. ఒకటి వాడాక కొత్తది జమ కావడం మొదలవుతుంది.';

  @override
  String get prizeTitle => 'అభినందనలు!';

  @override
  String prizeBody(int rank, int dust) {
    return 'నిన్నటి రోజువారీ పజిల్‌లో మీరు #$rank స్థానంలో నిలిచారు! +$dust నక్షత్ర ధూళి';
  }

  @override
  String get freezeName => 'వరుస ఫ్రీజ్';

  @override
  String freezeInfo(int max) {
    return 'ఒక రోజు తప్పినప్పుడు మీ రోజువారీ వరుసను కాపాడుతుంది. గరిష్ఠంగా $max ఉంచుకోవచ్చు.';
  }

  @override
  String get freezeBuy => 'కొను';

  @override
  String freezeConfirm(int price) {
    return '$price నక్షత్ర ధూళికి 1 వరుస ఫ్రీజ్ కొనాలా?';
  }

  @override
  String get freezeBought => 'వరుస ఫ్రీజ్ కొన్నారు.';

  @override
  String get profileName => 'ప్రొఫైల్ పేరు';

  @override
  String get change => 'మార్చు';

  @override
  String freezeFull(int max) {
    return 'మీరు గరిష్ఠంగా $max ఫ్రీజ్‌లు ఉంచుకోవచ్చు.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'లింక్ చేయి';

  @override
  String get linkedGooglePlay => 'లింక్ అయింది';

  @override
  String get linkedGooglePlayDone =>
      'మీ ప్రొఫైల్ Google Playకి లింక్ అయింది. కొత్త ఫోన్‌లో కూడా లింక్ చేస్తే మీ పేరు, వరుస, పురోగతి వెంట వస్తాయి.';

  @override
  String get linkedGooglePlaySwitched =>
      'ఈ Google Play ఖాతా ప్రొఫైల్‌కు మారింది.';

  @override
  String get linkFailed =>
      'Google Playకి లింక్ చేయలేకపోయాం. మళ్లీ ప్రయత్నించండి.';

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
  String get unlinkTitle => 'Google Play లింక్ తీసివేయాలా?';

  @override
  String get unlinkBody =>
      'మీ పురోగతి ఈ ఫోన్‌లోనే ఉంటుంది; మీ క్లౌడ్ సేవ్, పేరు, వరుస Google Play ఖాతాతో ఉంటాయి. ఖాతా మార్చడానికి ముందు Play Games యాప్‌లో ఖాతా మార్చి, తర్వాత ఇక్కడ మళ్లీ లింక్ చేయి నొక్కండి.';

  @override
  String get unlink => 'లింక్ తీసివేయి';

  @override
  String get unlinkDone => 'Google Play లింక్ తీసివేయబడింది.';

  @override
  String get adFreeActive => 'ప్రకటనలు లేవు';

  @override
  String get redeemCode => 'కోడ్ ఉపయోగించు';

  @override
  String get redeemCodeBody =>
      'మీకు ఇచ్చిన కోడ్‌ను టైప్ చేయండి. ప్రతి కోడ్ ఒక ఖాతాకు ఒక్కసారే పనిచేస్తుంది.';

  @override
  String get redeem => 'ఉపయోగించు';

  @override
  String get codeInvalid => 'ఈ కోడ్ చెల్లదు. అక్షరాలను తనిఖీ చేయండి.';

  @override
  String get codeAlreadyUsed => 'మీరు ఈ కోడ్‌ను ఇప్పటికే ఉపయోగించారు.';

  @override
  String get codeUsedUp => 'ఈ కోడ్ పూర్తిగా ఉపయోగించబడింది.';

  @override
  String get codeExpired => 'ఈ కోడ్ గడువు ముగిసింది.';

  @override
  String get codeOffline => 'కోడ్ ఉపయోగించడానికి ఇంటర్నెట్ కనెక్షన్ అవసరం.';

  @override
  String get codeRedeemed => 'కోడ్ ఉపయోగించబడింది';

  @override
  String codeRewardDust(int dust) {
    return '+$dust నక్షత్ర ధూళి';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'ప్రకటనలు తీసివేయబడ్డాయి';

  @override
  String codeRewardItem(String name) {
    return 'కొత్తది: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ఈ కోడ్ ఇచ్చేవన్నీ మీ వద్ద ఇప్పటికే ఉన్నాయి.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Playని లింక్ చేస్తే (సెట్టింగ్‌లు) ప్రకటనలు లేని ఆట కొత్త ఫోన్‌కు కూడా వస్తుంది.';

  @override
  String get shopDust => 'ధూళి';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString నక్షత్ర ధూళి';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ఎక్కువ';
  }

  @override
  String get removeAds => 'ప్రకటనలు తీసివేయి';

  @override
  String get removeAdsBody =>
      'స్థాయిల మధ్య ఇక ప్రకటనలు ఉండవు. మీ Google ఖాతాతో ఉంటుంది, కొత్త ఫోన్‌లో కూడా.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString నక్షత్ర ధూళి జోడించబడింది.';
  }

  @override
  String get storePending =>
      'చెల్లింపు పెండింగ్‌లో ఉంది. పూర్తయిన వెంటనే జోడించబడుతుంది.';

  @override
  String get storeFailed => 'కొనుగోలు పూర్తి కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get storeUnavailable =>
      'ఇప్పుడు కొనుగోళ్లు అందుబాటులో లేవు. Google Play Store ఇన్‌స్టాల్ చేసి, అప్‌డేట్ అయి ఉందో చూడండి.';

  @override
  String get dailyReminder => 'రోజువారీ రిమైండర్';

  @override
  String get reminderTitle => 'కొత్త రోజువారీ పజిల్ సిద్ధం';

  @override
  String get reminderBody => 'నేటి పజిల్ మీ కోసం ఎదురుచూస్తోంది.';

  @override
  String reminderBodyStreak(int count) {
    return 'మీ $count రోజుల వరుసను కొనసాగించండి!';
  }

  @override
  String get reminderAskTitle => 'రేపు గుర్తు చేయాలా?';

  @override
  String get reminderAskBody =>
      'తదుపరి రోజువారీ పజిల్ సిద్ధమైనప్పుడు మేము నోటిఫికేషన్ పంపగలం. సెట్టింగ్‌లలో ఎప్పుడైనా ఆపివేయవచ్చు.';

  @override
  String get reminderAskYes => 'అవును, గుర్తు చేయి';

  @override
  String get reminderAskNo => 'ఇప్పుడు వద్దు';

  @override
  String get reminderDenied =>
      'ఈ యాప్‌కు నోటిఫికేషన్‌లు ఆపివేయబడ్డాయి. ఫోన్ సెట్టింగ్‌లలో అనుమతించవచ్చు.';

  @override
  String get cloudSaveTitle => 'క్లౌడ్ సేవ్ కనుగొనబడింది';

  @override
  String get cloudSaveBody =>
      'ఈ Google Play ఖాతాలో వేరే పురోగతి సేవ్ అయి ఉంది. దేన్ని ఉంచాలనుకుంటున్నారు? మరొకటి భర్తీ అవుతుంది.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'క్లౌడ్: స్థాయి $level · $dust నక్షత్ర ధూళి';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ఈ ఫోన్: స్థాయి $level · $dust నక్షత్ర ధూళి';
  }

  @override
  String get cloudSaveUseCloud => 'క్లౌడ్';

  @override
  String get cloudSaveUsePhone => 'ఈ ఫోన్';

  @override
  String cloudSaveRestored(int level) {
    return 'క్లౌడ్ సేవ్ లోడ్ అయింది: స్థాయి $level.';
  }

  @override
  String get deleteAccount => 'నా ఖాతాను తొలగించు';

  @override
  String get deleteAccountTitle => 'మీ ఖాతాను తొలగించాలా?';

  @override
  String get deleteAccountBody =>
      'మీ ప్రొఫైల్ పేరు, వరుస, క్లౌడ్ సేవ్, లీడర్‌బోర్డ్ వరుసలు తొలగించబడతాయి. మీ స్థాయి పురోగతి, నక్షత్ర ధూళి ఈ ఫోన్‌లోనే ఉంటాయి. దీన్ని రద్దు చేయలేరు.';

  @override
  String get deleteAccountDone => 'మీ ఖాతా తొలగించబడింది.';

  @override
  String get delete => 'తొలగించు';

  @override
  String dailyServerError(String code) {
    return 'సర్వర్‌లో ఏదో తప్పు జరిగింది ($code). కొంచెం తర్వాత మళ్లీ ప్రయత్నించండి.';
  }
}
