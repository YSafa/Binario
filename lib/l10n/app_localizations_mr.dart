// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get subtitle => 'तारे आणि चंद्रांचे तर्कशुद्ध कोडे';

  @override
  String get play => 'खेळा';

  @override
  String get continueGame => 'सुरू ठेवा';

  @override
  String get howToPlay => 'कसे खेळायचे';

  @override
  String get ok => 'ठीक आहे';

  @override
  String get back => 'मागे';

  @override
  String level(int n) {
    return 'स्तर $n';
  }

  @override
  String playLevel(int n) {
    return 'खेळा · स्तर $n';
  }

  @override
  String continueLevel(int n) {
    return 'सुरू ठेवा · स्तर $n';
  }

  @override
  String get levels => 'स्तर';

  @override
  String get levelNotSolved => 'अजून सोडवले नाही';

  @override
  String get levelNoRecord =>
      'या स्तराचा अजून विक्रम नाही. पुन्हा सोडवल्यावर तो इथे दिसेल.';

  @override
  String get recordTime => 'सर्वोत्तम वेळ';

  @override
  String get recordMoves => 'सर्वात कमी चाली';

  @override
  String get recordNoHints => 'संकेताशिवाय';

  @override
  String get yes => 'हो';

  @override
  String get no => 'नाही';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get abandonTitle => 'अर्धवट स्तर';

  @override
  String abandonBody(int unfinished, int next) {
    return 'स्तर $unfinished पूर्ण झालेला नाही. तो सोडून स्तर $next उघडायचा? अर्धवट स्तराची प्रगती पुसली जाईल.';
  }

  @override
  String get challenge => 'आव्हान ✦';

  @override
  String get challengeBody =>
      'या स्तरासाठी थोडा जास्त विचार लागेल: कदाचित संपूर्ण ओळ किंवा स्तंभ एकाच वेळी पाहावा लागेल.';

  @override
  String get time => 'वेळ';

  @override
  String get moves => 'चाली';

  @override
  String get levelLabel => 'स्तर';

  @override
  String get hints => 'संकेत';

  @override
  String get winTitle => 'कोडे सुटले';

  @override
  String get nextLevel => 'पुढचा स्तर';

  @override
  String get mainMenu => 'मुख्य मेनू';

  @override
  String get hint => 'संकेत';

  @override
  String get hintTitle => 'संकेत';

  @override
  String get hintMistakeTitle => 'एक चूक आहे';

  @override
  String get applyHint => 'ठेवा';

  @override
  String get clearCell => 'पुसा';

  @override
  String get close => 'बंद करा';

  @override
  String get undo => 'मागे घ्या';

  @override
  String get restart => 'पुन्हा सुरू';

  @override
  String get rewind => 'निर्दोष';

  @override
  String get dust => 'तारकाधूळ';

  @override
  String get token => 'टोकन';

  @override
  String get free => 'मोफत';

  @override
  String get shop => 'दुकान';

  @override
  String get shopThemes => 'थीम';

  @override
  String get shopStars => 'तारे';

  @override
  String get shopMoons => 'चंद्र';

  @override
  String get shopColors => 'रंग';

  @override
  String get helpers => 'मदतनीस';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'संकेत',
      'undo': 'मागे घ्या',
      'other': 'निर्दोष',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'पुढची पायरी आणि तिचे कारण दाखवतो; पटावर चूक असल्यास आधी ती.',
      'undo': 'तुमची शेवटची चाल मागे घेतो.',
      'other': 'पट शेवटच्या वेळी पूर्ण बरोबर होता त्या स्थितीत परत आणतो आणि नंतरच्या चाली मागे घेतो.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'तुमच्याकडे: $n';
  }

  @override
  String get all => 'सर्व';

  @override
  String get confirmPurchase => 'खरेदी';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'विकत घ्या · $count × $name · धूळ: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name तारकाधूळ $price ला. पुष्टी करायची?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'जोडले: $count × $name.';
  }

  @override
  String get colorFor => 'रंग:';

  @override
  String get forStars => 'तारे';

  @override
  String get forMoons => 'चंद्र';

  @override
  String get usedOnStars => 'ताऱ्यांवर';

  @override
  String get usedOnMoons => 'चंद्रांवर';

  @override
  String usedOn(String where) {
    return '$where वापरात';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'चंद्रांवर',
      'other': 'ताऱ्यांवर',
    });
    return 'हा रंग $_temp0 वापरला जात आहे. तारे आणि चंद्र एकाच रंगाचे असू शकत नाहीत.';
  }

  @override
  String get inventory => 'संग्रह';

  @override
  String get inUse => 'वापरात';

  @override
  String get owned => 'तुमचे';

  @override
  String get use => 'वापरा';

  @override
  String buyFor(int price) {
    return 'विकत घ्या · तारकाधूळ: $price';
  }

  @override
  String get bought => 'विकत घेतले आणि वापरात आहे.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'रूप: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'रात्र',
      'sunset': 'सूर्यास्त',
      'ocean': 'महासागर',
      'forest': 'जंगल',
      'lavender': 'लॅव्हेंडर',
      'aurora': 'ध्रुवीय प्रकाश',
      'desert': 'वाळवंट',
      'glacier': 'हिमनदी',
      'nebula': 'आकाशगंगा',
      'coral': 'प्रवाळ खडक',
      'midnight': 'मध्यरात्र',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'सूर्य',
      'nova': 'चमक',
      'polar': 'ध्रुवतारा',
      'vega': 'अभिजित',
      'halo': 'प्रभावळ',
      'aurora': 'उषा',
      'comet': 'धूमकेतू',
      'zenith': 'खस्वस्तिक',
      'ember': 'निखारा',
      'astra': 'अस्त्रा',
      'lyra': 'वीणा',
      'sirius': 'व्याध',
      'dawn': 'पहाट',
      'pulse': 'स्पंदन',
      'prism': 'लोलक',
      'cosmos': 'विश्व',
      'flare': 'ज्वाला',
      'arctic': 'हिम',
      'lotus': 'कमळ',
      'ion': 'आयन',
      'crown': 'मुकुट',
      'echo': 'प्रतिध्वनी',
      'orbit': 'कक्षा',
      'radiant': 'तेज',
      'solstice': 'अयनदिन',
      'mirage': 'मृगजळ',
      'nebula': 'तेजोमेघ',
      'photon': 'फोटॉन',
      'celeste': 'आकाश',
      'equinox': 'विषुवदिन',
      'lumen': 'प्रकाश',
      'quasar': 'क्वेसार',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'चंद्रकोर',
      'dusk': 'संधिप्रकाश',
      'eclipse': 'चंद्रग्रहण',
      'tide': 'भरती',
      'selene': 'पौर्णिमा',
      'noctis': 'अंधार',
      'crescent': 'विवर',
      'velvet': 'मखमल',
      'indigo': 'रात्रनिळा',
      'twilight': 'संध्याकाळ',
      'dream': 'स्वप्न',
      'misty': 'धुके',
      'opal': 'ओपल',
      'bluehour': 'निळा प्रहर',
      'iris': 'आयरिस',
      'astral': 'चांदण्यांची रात्र',
      'rosemoon': 'गुलाबी चंद्र',
      'coral': 'पोवळे',
      'blush': 'लाली',
      'amethyst': 'जांभळा मणी',
      'lavender': 'संगमरवर',
      'marine': 'समुद्र',
      'lagoon': 'खाडी',
      'mint': 'झुळूक',
      'jade': 'पाचू',
      'pearl': 'मोती',
      'frost': 'दव',
      'silver': 'चांदी',
      'cloud': 'कापूस',
      'moonstone': 'चंद्रकांत',
      'horizon': 'क्षितिज',
      'aether': 'ईथर',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'सोनेरी',
      'cb692f6': 'जांभळा',
      'cfde047': 'लिंबू',
      'cfbbf24': 'सूर्यफूल',
      'cf59e0b': 'अंबर',
      'cd97706': 'मध',
      'cfdba74': 'पीच',
      'cfb923c': 'संत्री',
      'cf97316': 'केशरी',
      'cff8a5b': 'सॅल्मन',
      'cfb7185': 'गुलाब',
      'cfda4af': 'फिकट गुलाबी',
      'cf472b6': 'गुलाबी',
      'cf0abfc': 'ऑर्किड',
      'ce879f9': 'फ्युशिया',
      'cd8b4fe': 'लायलॅक',
      'cc084fc': 'जांभूळ',
      'ca78bfa': 'व्हायोलेट',
      'c8b5cf6': 'द्राक्ष',
      'ca5b4fc': 'ढग',
      'c818cf8': 'सदाफुली',
      'c7c83fd': 'आयरिस',
      'c6366f1': 'नीळ',
      'c93c5fd': 'बर्फाळ निळा',
      'c60a5fa': 'आकाशी',
      'c38bdf8': 'सागरी',
      'c0ea5e9': 'नीलमणी',
      'c67e8f9': 'अ‍ॅक्वामरीन',
      'c22d3ee': 'पिरोजी',
      'c5eead4': 'पाणी हिरवा',
      'c2dd4bf': 'खारकच्छ',
      'c14b8a6': 'निळा-हिरवा',
      'c6ee7b7': 'पुदिना',
      'c86efac': 'अंकुर',
      'ca3e635': 'लाइम',
      'cbef264': 'पिस्ता',
      'cd9f99d': 'चहा हिरवा',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x तारकाधूळ · जाहिरात पाहा';

  @override
  String dustAdOffer(int dust) {
    return 'जाहिरात पाहा +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'तुम्हाला तारकाधूळ मिळाली: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'बक्षीस दुप्पट: तारकाधूळ +$dust.';
  }

  @override
  String get adUnavailable =>
      'आत्ता जाहिरात लोड झाली नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get privacyOptions => 'गोपनीयता पर्याय';

  @override
  String get notEnoughDust =>
      'पुरेशी तारकाधूळ नाही. अधिक मिळवण्यासाठी स्तर सोडवा.';

  @override
  String get noMistakes => 'कोणतीही चूक नाही, तुमचा पट योग्य मार्गावर आहे.';

  @override
  String get alreadyChecked => 'तुम्ही हा पट आधीच तपासला आहे. आधी नवी चाल करा.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'तारकाधूळ: $dust · संकेत: $hintTokens · मागे: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'संकेत +$hints, मागे +$undos';
  }

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get sfxVolume => 'ध्वनी प्रभाव';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get vibration => 'कंपन';

  @override
  String get language => 'भाषा';

  @override
  String get languageSoon => 'लवकरच';

  @override
  String get backToMenu => 'मुख्य मेनूवर परत';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · आवृत्ती $version';
  }

  @override
  String get tutorial => 'शिकवणी';

  @override
  String get openTutorial => 'शिकवणी उघडा';

  @override
  String get skip => 'वगळा';

  @override
  String get start => 'सुरू करा';

  @override
  String get tutorialWrong => 'अजून नाही, पुन्हा एकदा टॅप करा.';

  @override
  String get tutorialWell => 'छान!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'टॅप करून ठेवा',
      'pair': 'शेजारी जास्तीत जास्त दोन',
      'lineFull': 'अर्धे तारे, अर्धे चंद्र',
      'constraint': '= आणि × चिन्हे',
      'other': 'तुम्ही तयार आहात!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'चौकोनावर प्रत्येक टॅपने तो बदलतो: रिकामा → तारा → चंद्र. चमकणाऱ्या चौकोनात तारा ठेवा.',
      'pair': 'ओळीत किंवा स्तंभात तीन सारखी चिन्हे शेजारी असू शकत नाहीत. अडकल्यास संकेत मदत करतो: खालचे संकेत बटण दाबा.',
      'lineFull': 'प्रत्येक ओळ आणि स्तंभात 3 तारे आणि 3 चंद्र असतात. या ओळीत चुकून चौथा चंद्र ठेवला आहे. मागे घ्या तुमची शेवटची चाल मागे घेतो: मागे घ्या बटण दाबा.',
      'constraint': '= ने जोडलेले चौकोन सारखे, × ने जोडलेले वेगळे असतात. तुमच्या शेवटच्या दोन चालींत चूक आहे. निर्दोष पट शेवटच्या वेळी पूर्ण बरोबर होता त्या स्थितीत आणतो: निर्दोष बटण दाबा.',
      'other': 'प्रत्येक कोडे अंदाजाशिवाय फक्त तर्काने सुटते. संकेत, मागे घ्या आणि निर्दोष प्रत्येक स्तरावर तुमच्यासोबत आहेत. आनंद घ्या!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'संकेत पुढची पायरी आणि कारण दाखवतो: खूण केलेल्या दोन चंद्रांच्या शेजारी तिसरा चंद्र येऊ शकत नाही. चमकणाऱ्या चौकोनात तारा ठेवा.',
      'lineFull': 'चंद्र मागे घेतला. या ओळीत आधीच 3 चंद्र आहेत; शेवटच्या चौकोनात काय यावे?',
      'constraint': 'चुकीच्या चाली मागे घेतल्या. शेजारचा चौकोन चंद्र आहे आणि मध्ये = आहे; चमकणाऱ्या चौकोनात काय यावे?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'मदतनीस आणि बक्षिसे';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'प्रत्येक स्तरावर मोफत: संकेत $hints, मागे $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'दर $every स्तरांनी पहिल्यांदा सोडवल्यावर संकेत +$hints आणि मागे +$undos मिळतात.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'मोफत वापर आणि टोकन संपल्यावर मदतनिसांना तारकाधूळ लागते: संकेत $hint, मागे $undo, निर्दोष $rewind. दुकानातील मदतनीस टॅबमधून ते आधीही घेता येतात.';
  }

  @override
  String get helperRuleCheck =>
      'निर्दोष एकच पट दोनदा तपासत नाही; पुन्हा वापरण्यापूर्वी नवी चाल करा.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'नवीन स्तर पहिल्यांदा सोडवल्यावर तारकाधूळ: $reward, संकेताशिवाय सोडवल्यास आणखी +$bonus. आव्हान स्तरांवर बक्षीस $multiplier पट.';
  }

  @override
  String get statsTitle => 'आकडेवारी';

  @override
  String get statSolved => 'सोडवलेले';

  @override
  String get statBest => 'सर्वोत्तम वेळ';

  @override
  String get statAverage => 'सरासरी';

  @override
  String get statNoHints => 'संकेताशिवाय सोडवलेले';

  @override
  String get statLevel => 'सध्याचा स्तर';

  @override
  String get statTotal => 'एकूण वेळ';

  @override
  String get statHintsUsed => 'वापरलेले संकेत';

  @override
  String get statFewestMoves => 'सर्वात कमी चाली';

  @override
  String get statAverageMoves => 'सरासरी चाली';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (स्तर $level)';
  }

  @override
  String get newRecord => 'नवा विक्रम!';

  @override
  String get record => 'विक्रम';

  @override
  String get statsEmpty =>
      'अजून एकही स्तर सोडवलेला नाही. पहिल्या स्तरानंतर तुमची आकडेवारी इथे दिसेल.';

  @override
  String get rule1 =>
      'प्रत्येक चौकोनात तारा किंवा चंद्र ठेवा. प्रत्येक टॅपने तो बदलतो: रिकामा → तारा → चंद्र → रिकामा.';

  @override
  String get rule2 =>
      'ओळीत किंवा स्तंभात जास्तीत जास्त दोन सारखी चिन्हे शेजारी असू शकतात.';

  @override
  String get rule3 => 'प्रत्येक ओळ आणि स्तंभात 3 तारे आणि 3 चंद्र असतात.';

  @override
  String get rule4 =>
      '= ने जोडलेले चौकोन सारखे आणि × ने जोडलेले वेगळे असले पाहिजेत.';

  @override
  String get rule5 =>
      'प्रत्येक कोडे अंदाजाशिवाय फक्त तर्काने सोडवता येते. अडकल्यास संकेत पुढची पायरी आणि कारण दाखवतो.';

  @override
  String get hintThreeInARow =>
      'तीन सारखी चिन्हे शेजारी असू शकत नाहीत. खूण केलेल्या चौकोनांपैकी एक बदला.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ओळीत',
      'other': 'स्तंभात',
    });
    return 'प्रत्येक ओळ आणि स्तंभात 3 तारे आणि 3 चंद्र असले पाहिजेत. खूण केलेल्या $_temp0 हे चिन्ह जास्त आहे.';
  }

  @override
  String get hintSameBroken => '= ने जोडलेल्या चौकोनांत एकच चिन्ह असले पाहिजे.';

  @override
  String get hintDifferentBroken =>
      '× ने जोडलेल्या चौकोनांत वेगवेगळी चिन्हे असली पाहिजेत.';

  @override
  String get hintWrongCell =>
      'खूण केलेला चौकोन चुकीचा आहे. आत्ता कोणताही नियम मोडलेला नाही, पण या चिन्हाने कोडे सुटणार नाही. चौकोन पुसा.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    return 'खूण केलेल्या चौकोनात $_temp0 असला पाहिजे.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारे',
      'other': 'चंद्र',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    return 'दोन $_temp0 शेजारी आहेत. सलग तीन असू शकत नाहीत, म्हणून खूण केलेल्या चौकोनात $_temp1 असला पाहिजे.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ताऱ्यांमध्ये',
      'other': 'चंद्रांमध्ये',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    return 'दोन $_temp0 फक्त एक रिकामा चौकोन आहे. तिथे $_temp1 ठेवल्यास सलग तीन होतील, म्हणून खूण केलेल्या चौकोनात $_temp2 असला पाहिजे.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    return '= म्हणजे दोन्ही चौकोन सारखे आहेत. शेजारच्या चौकोनात $_temp0 आहे, म्हणून खूण केलेल्या चौकोनातही $_temp1 असला पाहिजे.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    return '× म्हणजे दोन्ही चौकोन वेगळे आहेत. शेजारच्या चौकोनात $_temp0 आहे, म्हणून खूण केलेल्या चौकोनात $_temp1 असला पाहिजे.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ओळीत',
      'other': 'स्तंभात',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारे',
      'other': 'चंद्र',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारे',
      'other': 'चंद्र',
    });
    return 'या $_temp0 आधीच 3 $_temp1 आहेत. उरलेल्या चौकोनांत $_temp2 असले पाहिजेत.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ओळ',
      'other': 'स्तंभ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चंद्र',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ओळीतील',
      'other': 'स्तंभातील',
    });
    return 'ही $_temp0 नियमांनुसार भरण्याच्या प्रत्येक मार्गात खूण केलेल्या चौकोनात $_temp1 येतो. $_temp2 रिकामे चौकोन आणि चिन्हे एकत्र विचारात घ्या.';
  }

  @override
  String get daily => 'दैनिक कोडे';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'दैनिक कोडे · $difficulty';
  }

  @override
  String get continueDaily => 'दैनिक कोडे सुरू ठेवा';

  @override
  String todaysRanking(int rank) {
    return 'आजची क्रमवारी · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'नवे कोडे $time मध्ये';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ता $minutes मि';
  }

  @override
  String get difficultyEasy => 'सोपे';

  @override
  String get difficultyMedium => 'मध्यम';

  @override
  String get difficultyHard => 'कठीण';

  @override
  String get dailyLabel => 'दैनिक';

  @override
  String get dailyStartBody =>
      'फक्त तुमचा पहिला प्रयत्न मोजला जातो. तुम्ही कोड्यापासून दूर असताना घड्याळ थांबते.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'या कोड्यातील मदतनीस: संकेत ×$hints, मागे घ्या ×$undos. निर्दोष नाही.';
  }

  @override
  String get dailyStart => 'सुरू करा';

  @override
  String get dailyOfflineTitle => 'इंटरनेट नाही';

  @override
  String get dailyOfflineBody =>
      'दैनिक कोड्यासाठी इंटरनेट कनेक्शन हवे. ऑनलाइन आल्यावर पुन्हा प्रयत्न करा.';

  @override
  String get dailyNotReady =>
      'आजचे कोडे अजून तयार नाही. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get dailyClosed =>
      'या दिवसाचे कोडे बंद झाले आहे. पुढचे 00:00 UTC ला सुरू होईल.';

  @override
  String get dailyFailed => 'काहीतरी चुकले. थोड्या वेळाने पुन्हा प्रयत्न करा.';

  @override
  String get dailyHelperUsedUp => 'आजच्या कोड्यासाठी हा मदतनीस संपला आहे.';

  @override
  String get profileNameTitle => 'प्रोफाइल नाव';

  @override
  String profileNameBody(int min, int max) {
    return 'इतर लोक हे नाव लीडरबोर्डवर पाहतात. $min–$max अक्षरे किंवा अंक, शब्दांमध्ये एकच स्पेस.';
  }

  @override
  String get profileNameHint => 'तुमचे नाव';

  @override
  String get profileNameInvalid => 'हे नाव नियमांत बसत नाही.';

  @override
  String get save => 'जतन करा';

  @override
  String get dailySending => 'तुमचा निकाल पाठवत आहोत…';

  @override
  String get dailySendFailed =>
      'तुमचा निकाल पाठवता आला नाही. ऑनलाइन आल्यावर पाठवला जाईल.';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String dailyYourRank(int rank, int players) {
    return 'तुमचे स्थान: $players पैकी $rank';
  }

  @override
  String get leaderboard => 'लीडरबोर्ड';

  @override
  String get leaderboardToday => 'आज';

  @override
  String get leaderboardYesterday => 'काल';

  @override
  String get leaderboardNote => 'दिवस 00:00 UTC ला बदलतो';

  @override
  String get leaderboardEmpty => 'अजून कोणीही हे सोडवलेले नाही.';

  @override
  String get leaderboardNotPlayed => 'तुम्ही या दिवसाचे कोडे सोडवले नाही.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'पहिल्या 3 जणांना बक्षीस: $first / $second / $third तारकाधूळ';
  }

  @override
  String get streakTitle => 'दैनिक सलगता';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिवस',
      one: '1 दिवस',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'फ्रीझ: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'सलगता वाढवण्यासाठी रोज दैनिक कोडे सोडवा. फ्रीझ चुकलेला एक दिवस वाचवतो, पण सलगतेत भर घालत नाही. दर $week दिवसांनी तुम्हाला +$bonus तारकाधूळ मिळते.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'एक फ्रीझ मिळवण्यासाठी आणखी $solves दैनिक कोडी सोडवा.';
  }

  @override
  String get streakFreezeFull =>
      'तुमचे फ्रीझ भरलेले आहेत. एक वापरल्यावर नवा जमा होऊ लागेल.';

  @override
  String get prizeTitle => 'अभिनंदन!';

  @override
  String prizeBody(int rank, int dust) {
    return 'कालच्या दैनिक कोड्यात तुम्ही #$rank आलात! +$dust तारकाधूळ';
  }

  @override
  String get freezeName => 'सलगता फ्रीझ';

  @override
  String freezeInfo(int max) {
    return 'एखादा दिवस चुकला तरी तुमची दैनिक सलगता टिकवतो. जास्तीत जास्त $max ठेवू शकता.';
  }

  @override
  String get freezeBuy => 'विकत घ्या';

  @override
  String freezeConfirm(int price) {
    return '$price तारकाधूळ देऊन 1 सलगता फ्रीझ विकत घ्यायचा?';
  }

  @override
  String get freezeBought => 'सलगता फ्रीझ विकत घेतला.';

  @override
  String get profileName => 'प्रोफाइल नाव';

  @override
  String get change => 'बदला';

  @override
  String freezeFull(int max) {
    return 'तुम्ही जास्तीत जास्त $max फ्रीझ ठेवू शकता.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'जोडा';

  @override
  String get linkedGooglePlay => 'जोडलेले';

  @override
  String get linkedGooglePlayDone =>
      'तुमचे प्रोफाइल Google Play शी जोडले आहे. नव्या फोनवरही जोडा, तुमचे नाव, सलगता आणि प्रगती सोबत येतील.';

  @override
  String get linkedGooglePlaySwitched =>
      'या Google Play खात्याच्या प्रोफाइलवर बदलले.';

  @override
  String get linkFailed => 'Google Play शी जोडता आले नाही. पुन्हा प्रयत्न करा.';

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
  String get unlinkTitle => 'Google Play वेगळे करायचे?';

  @override
  String get unlinkBody =>
      'तुमची प्रगती या फोनवर राहील; क्लाउड सेव्ह, नाव आणि सलगता Google Play खात्यासोबत राहतील. खाते बदलण्यासाठी आधी Play Games ॲपमध्ये खाते बदला, मग इथे पुन्हा जोडा वर टॅप करा.';

  @override
  String get unlink => 'वेगळे करा';

  @override
  String get unlinkDone => 'Google Play वेगळे केले.';

  @override
  String get adFreeActive => 'जाहिरातमुक्त';

  @override
  String get redeemCode => 'कोड वापरा';

  @override
  String get redeemCodeBody =>
      'तुम्हाला मिळालेला कोड टाइप करा. प्रत्येक कोड एका खात्यावर एकदाच चालतो.';

  @override
  String get redeem => 'वापरा';

  @override
  String get codeInvalid => 'हा कोड वैध नाही. अक्षरे तपासा.';

  @override
  String get codeAlreadyUsed => 'तुम्ही हा कोड आधीच वापरला आहे.';

  @override
  String get codeUsedUp => 'हा कोड पूर्ण वापरला गेला आहे.';

  @override
  String get codeExpired => 'या कोडची मुदत संपली आहे.';

  @override
  String get codeOffline => 'कोड वापरण्यासाठी इंटरनेट कनेक्शन हवे.';

  @override
  String get codeRedeemed => 'कोड वापरला';

  @override
  String codeRewardDust(int dust) {
    return '+$dust तारकाधूळ';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'जाहिराती काढल्या';

  @override
  String codeRewardItem(String name) {
    return 'नवे: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'हा कोड जे देतो ते सगळे तुमच्याकडे आधीच आहे.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play जोडा (सेटिंग्ज), मग जाहिरातमुक्त खेळ नव्या फोनवरही येईल.';

  @override
  String get shopDust => 'धूळ';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString तारकाधूळ';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% जास्त';
  }

  @override
  String get removeAds => 'जाहिराती काढा';

  @override
  String get removeAdsBody =>
      'स्तरांमध्ये आता जाहिराती नाहीत. तुमच्या Google खात्यासोबत राहते, नव्या फोनवरही.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString तारकाधूळ जोडली.';
  }

  @override
  String get storePending => 'पेमेंट प्रलंबित आहे. पूर्ण होताच जोडले जाईल.';

  @override
  String get storeFailed => 'खरेदी पूर्ण झाली नाही. पुन्हा प्रयत्न करा.';

  @override
  String get storeUnavailable =>
      'आत्ता खरेदी उपलब्ध नाही. Google Play Store इंस्टॉल आणि अपडेट केलेले आहे का ते पाहा.';

  @override
  String get dailyReminder => 'दैनिक आठवण';

  @override
  String get reminderTitle => 'नवे दैनिक कोडे तयार आहे';

  @override
  String get reminderBody => 'आजचे कोडे तुमची वाट पाहत आहे.';

  @override
  String reminderBodyStreak(int count) {
    return 'तुमची $count दिवसांची सलगता चालू ठेवा!';
  }

  @override
  String get reminderAskTitle => 'उद्या आठवण करून देऊ?';

  @override
  String get reminderAskBody =>
      'पुढचे दैनिक कोडे तयार झाल्यावर आम्ही सूचना पाठवू शकतो. सेटिंग्जमध्ये कधीही बंद करू शकता.';

  @override
  String get reminderAskYes => 'हो, आठवण करा';

  @override
  String get reminderAskNo => 'आत्ता नको';

  @override
  String get reminderDenied =>
      'या ॲपच्या सूचना बंद आहेत. फोनच्या सेटिंग्जमध्ये त्यांना परवानगी देऊ शकता.';

  @override
  String get cloudSaveTitle => 'क्लाउड सेव्ह सापडले';

  @override
  String get cloudSaveBody =>
      'या Google Play खात्यात दुसरी प्रगती जतन आहे. कोणती ठेवायची? दुसरी बदलली जाईल.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'क्लाउड: स्तर $level · $dust तारकाधूळ';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'हा फोन: स्तर $level · $dust तारकाधूळ';
  }

  @override
  String get cloudSaveUseCloud => 'क्लाउड';

  @override
  String get cloudSaveUsePhone => 'हा फोन';

  @override
  String cloudSaveRestored(int level) {
    return 'क्लाउड सेव्ह लोड झाले: स्तर $level.';
  }

  @override
  String get deleteAccount => 'माझे खाते हटवा';

  @override
  String get deleteAccountTitle => 'तुमचे खाते हटवायचे?';

  @override
  String get deleteAccountBody =>
      'तुमचे प्रोफाइल नाव, सलगता, क्लाउड सेव्ह आणि लीडरबोर्डमधील ओळी हटवल्या जातील. तुमची स्तर प्रगती आणि तारकाधूळ या फोनवर राहील. हे परत करता येणार नाही.';

  @override
  String get deleteAccountDone => 'तुमचे खाते हटवले.';

  @override
  String get delete => 'हटवा';

  @override
  String dailyServerError(String code) {
    return 'सर्व्हरवर काहीतरी चुकले ($code). थोड्या वेळाने पुन्हा प्रयत्न करा.';
  }
}
