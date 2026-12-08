// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get subtitle => 'ताराहरू र चन्द्रमाहरूको तर्क पहेली';

  @override
  String get play => 'खेल्नुहोस्';

  @override
  String get continueGame => 'जारी राख्नुहोस्';

  @override
  String get howToPlay => 'कसरी खेल्ने';

  @override
  String get ok => 'ठीक छ';

  @override
  String get back => 'पछाडि';

  @override
  String level(int n) {
    return 'तह $n';
  }

  @override
  String playLevel(int n) {
    return 'खेल्नुहोस् · तह $n';
  }

  @override
  String continueLevel(int n) {
    return 'जारी राख्नुहोस् · तह $n';
  }

  @override
  String get levels => 'तहहरू';

  @override
  String get levelNotSolved => 'अझै हल भएको छैन';

  @override
  String get levelNoRecord =>
      'यो तहको अझै कुनै रेकर्ड छैन। फेरि हल गर्नुभयो भने यहाँ देखिन्छ।';

  @override
  String get recordTime => 'उत्कृष्ट समय';

  @override
  String get recordMoves => 'सबैभन्दा कम चाल';

  @override
  String get recordNoHints => 'संकेतविना';

  @override
  String get yes => 'हो';

  @override
  String get no => 'होइन';

  @override
  String get cancel => 'रद्द गर्नुहोस्';

  @override
  String get abandonTitle => 'अधुरो तह';

  @override
  String abandonBody(int unfinished, int next) {
    return 'तह $unfinished अधुरो छ। यसलाई छोडेर तह $next खोल्ने? अधुरो तहको प्रगति मेटिनेछ।';
  }

  @override
  String get challenge => 'चुनौती ✦';

  @override
  String get challengeBody =>
      'यो तहमा अलि बढी सोच्नुपर्छ: सायद पूरै पङ्क्ति वा स्तम्भ एकैपटक हेर्नुपर्ला।';

  @override
  String get time => 'समय';

  @override
  String get moves => 'चालहरू';

  @override
  String get levelLabel => 'तह';

  @override
  String get hints => 'संकेतहरू';

  @override
  String get winTitle => 'पहेली हल भयो';

  @override
  String get nextLevel => 'अर्को तह';

  @override
  String get mainMenu => 'मुख्य मेनु';

  @override
  String get hint => 'संकेत';

  @override
  String get hintTitle => 'संकेत';

  @override
  String get hintMistakeTitle => 'एउटा गल्ती छ';

  @override
  String get applyHint => 'राख्नुहोस्';

  @override
  String get clearCell => 'मेटाउनुहोस्';

  @override
  String get close => 'बन्द गर्नुहोस्';

  @override
  String get undo => 'फिर्ता लिनुहोस्';

  @override
  String get restart => 'फेरि सुरु';

  @override
  String get rewind => 'त्रुटिरहित';

  @override
  String get dust => 'ताराको धुलो';

  @override
  String get token => 'टोकन';

  @override
  String get free => 'निःशुल्क';

  @override
  String get shop => 'पसल';

  @override
  String get shopThemes => 'थिमहरू';

  @override
  String get shopStars => 'ताराहरू';

  @override
  String get shopMoons => 'चन्द्रमाहरू';

  @override
  String get shopColors => 'रङहरू';

  @override
  String get helpers => 'सहायकहरू';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'संकेत',
      'undo': 'फिर्ता लिनुहोस्',
      'other': 'त्रुटिरहित',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'अर्को चरण र त्यसको कारण देखाउँछ; बोर्डमा गल्ती भए पहिले त्यो।',
      'undo': 'तपाईंको अन्तिम चाल फिर्ता लिन्छ।',
      'other': 'बोर्डलाई अन्तिमपटक पूर्ण रूपमा सही भएको अवस्थामा फर्काउँछ र त्यसपछिका चालहरू फिर्ता लिन्छ।',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'तपाईंसँग: $n';
  }

  @override
  String get all => 'सबै';

  @override
  String get confirmPurchase => 'खरिद';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'किन्नुहोस् · $count × $name · धुलो: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ताराको धुलो $price मा। पुष्टि गर्ने?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'थपियो: $count × $name।';
  }

  @override
  String get colorFor => 'रङ:';

  @override
  String get forStars => 'ताराहरू';

  @override
  String get forMoons => 'चन्द्रमाहरू';

  @override
  String get usedOnStars => 'ताराहरूमा';

  @override
  String get usedOnMoons => 'चन्द्रमाहरूमा';

  @override
  String usedOn(String where) {
    return '$where प्रयोगमा';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'चन्द्रमाहरूमा',
      'other': 'ताराहरूमा',
    });
    return 'यो रङ $_temp0 प्रयोग भइरहेको छ। तारा र चन्द्रमा एउटै रङका हुन सक्दैनन्।';
  }

  @override
  String get inventory => 'सङ्ग्रह';

  @override
  String get inUse => 'प्रयोगमा';

  @override
  String get owned => 'तपाईंको';

  @override
  String get use => 'प्रयोग गर्नुहोस्';

  @override
  String buyFor(int price) {
    return 'किन्नुहोस् · ताराको धुलो: $price';
  }

  @override
  String get bought => 'किनियो र प्रयोगमा छ।';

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
      'night': 'रात',
      'sunset': 'सूर्यास्त',
      'ocean': 'महासागर',
      'forest': 'जङ्गल',
      'lavender': 'ल्याभेन्डर',
      'aurora': 'ध्रुवीय ज्योति',
      'desert': 'मरुभूमि',
      'glacier': 'हिमनदी',
      'nebula': 'आकाशगङ्गा',
      'coral': 'मूगा चट्टान',
      'midnight': 'मध्यरात',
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
      'halo': 'प्रभामण्डल',
      'aurora': 'उषा',
      'comet': 'पुच्छ्रेतारा',
      'zenith': 'शिरोबिन्दु',
      'ember': 'अङ्गार',
      'astra': 'अस्त्रा',
      'lyra': 'वीणा',
      'sirius': 'व्याध',
      'dawn': 'बिहानी',
      'pulse': 'धड्कन',
      'prism': 'प्रिज्म',
      'cosmos': 'ब्रह्माण्ड',
      'flare': 'ज्वाला',
      'arctic': 'तुसारो',
      'lotus': 'कमल',
      'ion': 'आयन',
      'crown': 'मुकुट',
      'echo': 'प्रतिध्वनि',
      'orbit': 'कक्षा',
      'radiant': 'तेज',
      'solstice': 'अयनान्त',
      'mirage': 'मृगतृष्णा',
      'nebula': 'नीहारिका',
      'photon': 'फोटोन',
      'celeste': 'आकाश',
      'equinox': 'विषुव',
      'lumen': 'उज्यालो',
      'quasar': 'क्वासार',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'अर्धचन्द्र',
      'dusk': 'साँझपख',
      'eclipse': 'चन्द्रग्रहण',
      'tide': 'ज्वारभाटा',
      'selene': 'पूर्णिमा',
      'noctis': 'अँध्यारो',
      'crescent': 'खाडल',
      'velvet': 'मखमल',
      'indigo': 'रातको नीलो',
      'twilight': 'साँझ',
      'dream': 'सपना',
      'misty': 'कुहिरो',
      'opal': 'ओपल',
      'bluehour': 'नीलो प्रहर',
      'iris': 'आइरिस',
      'astral': 'तारामय',
      'rosemoon': 'गुलाबी चन्द्रमा',
      'coral': 'मूगा',
      'blush': 'लाली',
      'amethyst': 'नीलमणि',
      'lavender': 'संगमरमर',
      'marine': 'समुद्र',
      'lagoon': 'खाडी',
      'mint': 'सिरेटो',
      'jade': 'पन्ना',
      'pearl': 'मोती',
      'frost': 'शीत',
      'silver': 'चाँदी',
      'cloud': 'कपास',
      'moonstone': 'चन्द्रकान्त',
      'horizon': 'क्षितिज',
      'aether': 'ईथर',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'सुनौलो',
      'cb692f6': 'बैजनी',
      'cfde047': 'कागती',
      'cfbbf24': 'सूर्यमुखी',
      'cf59e0b': 'एम्बर',
      'cd97706': 'मह',
      'cfdba74': 'आरु',
      'cfb923c': 'मन्दारिन',
      'cf97316': 'सुन्तले',
      'cff8a5b': 'स्यामन',
      'cfb7185': 'गुलाफ',
      'cfda4af': 'हल्का गुलाबी',
      'cf472b6': 'गुलाबी',
      'cf0abfc': 'सुनाखरी',
      'ce879f9': 'फ्युसिया',
      'cd8b4fe': 'लाइलक',
      'cc084fc': 'जामुनी',
      'ca78bfa': 'बनफ्सा',
      'c8b5cf6': 'अंगुरी',
      'ca5b4fc': 'बादल',
      'c818cf8': 'सदाबहार',
      'c7c83fd': 'आइरिस',
      'c6366f1': 'नील',
      'c93c5fd': 'हिउँ नीलो',
      'c60a5fa': 'आकाशे',
      'c38bdf8': 'समुद्री',
      'c0ea5e9': 'नीलम',
      'c67e8f9': 'एक्वामेरिन',
      'c22d3ee': 'फिरोजा',
      'c5eead4': 'पानी हरियो',
      'c2dd4bf': 'लगुन',
      'c14b8a6': 'नीलो-हरियो',
      'c6ee7b7': 'पुदिना',
      'c86efac': 'टुसा',
      'ca3e635': 'लाइम',
      'cbef264': 'पेस्ता',
      'cd9f99d': 'चिया हरियो',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ताराको धुलो · विज्ञापन हेर्नुहोस्';

  @override
  String dustAdOffer(int dust) {
    return 'विज्ञापन हेर्नुहोस् +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'तपाईंले ताराको धुलो पाउनुभयो: +$dust।';
  }

  @override
  String rewardDoubled(int dust) {
    return 'इनाम दोब्बर: ताराको धुलो +$dust।';
  }

  @override
  String get adUnavailable =>
      'अहिले विज्ञापन लोड हुन सकेन। केही बेरपछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get privacyOptions => 'गोपनीयता विकल्पहरू';

  @override
  String get notEnoughDust =>
      'पर्याप्त ताराको धुलो छैन। थप पाउन तहहरू हल गर्नुहोस्।';

  @override
  String get noMistakes => 'कुनै गल्ती छैन, तपाईंको बोर्ड सही बाटोमा छ।';

  @override
  String get alreadyChecked =>
      'तपाईंले यो बोर्ड पहिल्यै जाँच्नुभयो। पहिले नयाँ चाल चाल्नुहोस्।';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ताराको धुलो: $dust · संकेत: $hintTokens · फिर्ता: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'संकेत +$hints, फिर्ता +$undos';
  }

  @override
  String get settings => 'सेटिङहरू';

  @override
  String get sfxVolume => 'ध्वनि प्रभाव';

  @override
  String get darkTheme => 'डार्क थिम';

  @override
  String get vibration => 'कम्पन';

  @override
  String get language => 'भाषा';

  @override
  String get languageSoon => 'छिट्टै आउँदैछ';

  @override
  String get backToMenu => 'मुख्य मेनुमा फर्कनुहोस्';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · संस्करण $version';
  }

  @override
  String get tutorial => 'ट्युटोरियल';

  @override
  String get openTutorial => 'ट्युटोरियल खोल्नुहोस्';

  @override
  String get skip => 'छोड्नुहोस्';

  @override
  String get start => 'सुरु गर्नुहोस्';

  @override
  String get tutorialWrong => 'अझै होइन, एकपटक फेरि ट्याप गर्नुहोस्।';

  @override
  String get tutorialWell => 'उत्कृष्ट!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ट्याप गरेर राख्नुहोस्',
      'pair': 'छेउछेउमा बढीमा दुई',
      'lineFull': 'आधा तारा, आधा चन्द्रमा',
      'constraint': '= र × चिह्नहरू',
      'other': 'तपाईं तयार हुनुहुन्छ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'कोठामा हरेक ट्यापले त्यसलाई बदल्छ: खाली → तारा → चन्द्रमा। चम्किरहेको कोठामा एउटा तारा राख्नुहोस्।',
      'pair': 'पङ्क्ति वा स्तम्भमा तीनवटा उस्तै चिह्न छेउछेउमा हुन सक्दैनन्। अड्किनुभयो भने संकेतले मद्दत गर्छ: तलको संकेत बटन थिच्नुहोस्।',
      'lineFull': 'हरेक पङ्क्ति र स्तम्भमा 3 तारा र 3 चन्द्रमा हुन्छन्। यो पङ्क्तिमा गल्तीले चौथो चन्द्रमा राखिएको छ। फिर्ता लिनुहोस्ले तपाईंको अन्तिम चाल फिर्ता लिन्छ: फिर्ता लिनुहोस् बटन थिच्नुहोस्।',
      'constraint': '= ले जोडिएका कोठा उस्तै, × ले जोडिएका फरक हुन्छन्। तपाईंका अन्तिम दुई चालमा गल्ती छ। त्रुटिरहितले बोर्डलाई अन्तिमपटक पूर्ण सही भएको अवस्थामा फर्काउँछ: त्रुटिरहित बटन थिच्नुहोस्।',
      'other': 'हरेक पहेली अनुमानविना तर्कले मात्र हल हुन्छ। संकेत, फिर्ता लिनुहोस् र त्रुटिरहित हरेक तहमा तपाईंसँग छन्। रमाइलो गर्नुहोस्!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'संकेतले अर्को चरण र कारण देखाउँछ: चिह्न लगाइएका दुई चन्द्रमाको छेउमा तेस्रो चन्द्रमा आउन सक्दैन। चम्किरहेको कोठामा एउटा तारा राख्नुहोस्।',
      'lineFull': 'चन्द्रमा फिर्ता लिइयो। यो पङ्क्तिमा पहिल्यै 3 चन्द्रमा छन्; अन्तिम कोठामा के आउँछ?',
      'constraint': 'गलत चालहरू फिर्ता लिइए। छेउको कोठा चन्द्रमा हो र बीचमा = छ; चम्किरहेको कोठामा के आउँछ?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'सहायक र इनाम';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'हरेक तहमा निःशुल्क: संकेत $hints, फिर्ता $undos।';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'हरेक $every तहमा पहिलोपटक हल गर्दा संकेत +$hints र फिर्ता +$undos पाइन्छ।';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'निःशुल्क प्रयोग र टोकन सकिएपछि सहायकहरूका लागि ताराको धुलो लाग्छ: संकेत $hint, फिर्ता $undo, त्रुटिरहित $rewind। पसलको सहायक ट्याबबाट पहिल्यै पनि किन्न सकिन्छ।';
  }

  @override
  String get helperRuleCheck =>
      'त्रुटिरहितले एउटै बोर्ड दुईपटक जाँच्दैन; फेरि प्रयोग गर्नुअघि नयाँ चाल चाल्नुहोस्।';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'नयाँ तह पहिलोपटक हल गर्दा ताराको धुलो: $reward, संकेतविना हल गरे थप +$bonus। चुनौती तहमा इनाम $multiplier गुणा।';
  }

  @override
  String get statsTitle => 'तथ्याङ्क';

  @override
  String get statSolved => 'हल गरिएका';

  @override
  String get statBest => 'उत्कृष्ट समय';

  @override
  String get statAverage => 'औसत';

  @override
  String get statNoHints => 'संकेतविना हल गरिएका';

  @override
  String get statLevel => 'हालको तह';

  @override
  String get statTotal => 'कुल समय';

  @override
  String get statHintsUsed => 'प्रयोग गरिएका संकेत';

  @override
  String get statFewestMoves => 'सबैभन्दा कम चाल';

  @override
  String get statAverageMoves => 'औसत चाल';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'नयाँ रेकर्ड!';

  @override
  String get record => 'रेकर्ड';

  @override
  String get statsEmpty =>
      'अझै कुनै तह हल भएको छैन। पहिलो तहपछि तपाईंको तथ्याङ्क यहाँ देखिनेछ।';

  @override
  String get rule1 =>
      'हरेक कोठामा तारा वा चन्द्रमा राख्नुहोस्। हरेक ट्यापले बदल्छ: खाली → तारा → चन्द्रमा → खाली।';

  @override
  String get rule2 =>
      'पङ्क्ति वा स्तम्भमा बढीमा दुईवटा उस्तै चिह्न छेउछेउमा हुन सक्छन्।';

  @override
  String get rule3 => 'हरेक पङ्क्ति र स्तम्भमा 3 तारा र 3 चन्द्रमा हुन्छन्।';

  @override
  String get rule4 => '= ले जोडिएका कोठा उस्तै र × ले जोडिएका फरक हुनुपर्छ।';

  @override
  String get rule5 =>
      'हरेक पहेली अनुमानविना तर्कले मात्र हल गर्न सकिन्छ। अड्किनुभयो भने संकेतले अर्को चरण र कारण देखाउँछ।';

  @override
  String get hintThreeInARow =>
      'तीनवटा उस्तै चिह्न छेउछेउमा हुन सक्दैनन्। चिह्न लगाइएका कोठामध्ये एउटा बदल्नुहोस्।';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पङ्क्तिमा',
      'other': 'स्तम्भमा',
    });
    return 'हरेक पङ्क्ति र स्तम्भमा 3 तारा र 3 चन्द्रमा हुनुपर्छ। चिह्न लगाइएको $_temp0 यो चिह्न धेरै छ।';
  }

  @override
  String get hintSameBroken => '= ले जोडिएका कोठामा एउटै चिह्न हुनुपर्छ।';

  @override
  String get hintDifferentBroken => '× ले जोडिएका कोठामा फरक चिह्न हुनुपर्छ।';

  @override
  String get hintWrongCell =>
      'चिह्न लगाइएको कोठा गलत छ। अहिले कुनै नियम तोडिएको छैन, तर यो चिह्नले पहेली हल हुँदैन। कोठा मेटाउनुहोस्।';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return 'चिह्न लगाइएको कोठामा $_temp0 हुनुपर्छ।';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return 'दुईवटा $_temp0 छेउछेउमा छन्। लगातार तीन हुन सक्दैनन्, त्यसैले चिह्न लगाइएको कोठामा $_temp1 हुनुपर्छ।';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ताराको',
      'other': 'चन्द्रमाको',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return 'दुईवटा $_temp0 बीचमा एउटा मात्र खाली कोठा छ। त्यहाँ $_temp1 राखे लगातार तीन हुन्छन्, त्यसैले चिह्न लगाइएको कोठामा $_temp2 हुनुपर्छ।';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return '= को अर्थ दुवै कोठा उस्तै हुन्। छेउको कोठामा $_temp0 छ, त्यसैले चिह्न लगाइएको कोठामा पनि $_temp1 हुनुपर्छ।';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return '× को अर्थ दुवै कोठा फरक हुन्। छेउको कोठामा $_temp0 छ, त्यसैले चिह्न लगाइएको कोठामा $_temp1 हुनुपर्छ।';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पङ्क्तिमा',
      'other': 'स्तम्भमा',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    return 'यो $_temp0 पहिल्यै 3 $_temp1 छन्। बाँकी कोठामा $_temp2 हुनुपर्छ।';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पङ्क्ति',
      'other': 'स्तम्भ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चन्द्रमा',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'पङ्क्तिका',
      'other': 'स्तम्भका',
    });
    return 'यो $_temp0 नियमअनुसार भर्ने हरेक तरिकामा चिह्न लगाइएको कोठामा $_temp1 आउँछ। $_temp2 खाली कोठा र चिह्नहरूबारे सँगै सोच्नुहोस्।';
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
