// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get subtitle => 'तारों और चाँदों की तर्क पहेली';

  @override
  String get play => 'खेलें';

  @override
  String get continueGame => 'जारी रखें';

  @override
  String get howToPlay => 'कैसे खेलें';

  @override
  String get ok => 'ठीक है';

  @override
  String get back => 'वापस';

  @override
  String level(int n) {
    return 'लेवल $n';
  }

  @override
  String playLevel(int n) {
    return 'खेलें · लेवल $n';
  }

  @override
  String continueLevel(int n) {
    return 'जारी रखें · लेवल $n';
  }

  @override
  String get levels => 'लेवल';

  @override
  String get levelNotSolved => 'अभी हल नहीं हुआ';

  @override
  String get levelNoRecord =>
      'इस लेवल का अभी कोई रिकॉर्ड नहीं है। इसे फिर से हल करें, रिकॉर्ड यहाँ दिखेगा।';

  @override
  String get recordTime => 'सबसे अच्छा समय';

  @override
  String get recordMoves => 'सबसे कम चालें';

  @override
  String get recordNoHints => 'बिना संकेत';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get abandonTitle => 'अधूरा लेवल';

  @override
  String abandonBody(int unfinished, int next) {
    return 'लेवल $unfinished अधूरा है। इसे छोड़कर लेवल $next खोलें? अधूरे लेवल की प्रगति मिट जाएगी।';
  }

  @override
  String get challenge => 'चुनौती ✦';

  @override
  String get challengeBody =>
      'इस लेवल में थोड़ा और सोचना होगा: शायद आपको पूरी पंक्ति या स्तंभ को एक साथ देखना पड़े।';

  @override
  String get time => 'समय';

  @override
  String get moves => 'चालें';

  @override
  String get levelLabel => 'लेवल';

  @override
  String get hints => 'संकेत';

  @override
  String get winTitle => 'पहेली हल हो गई';

  @override
  String get nextLevel => 'अगला लेवल';

  @override
  String get mainMenu => 'मुख्य मेनू';

  @override
  String get hint => 'संकेत';

  @override
  String get hintTitle => 'संकेत';

  @override
  String get hintMistakeTitle => 'एक गलती है';

  @override
  String get applyHint => 'रखें';

  @override
  String get clearCell => 'मिटाएँ';

  @override
  String get close => 'बंद करें';

  @override
  String get undo => 'वापस लें';

  @override
  String get restart => 'फिर से';

  @override
  String get rewind => 'बेदाग';

  @override
  String get dust => 'तारों की धूल';

  @override
  String get token => 'टोकन';

  @override
  String get free => 'मुफ़्त';

  @override
  String get shop => 'दुकान';

  @override
  String get shopThemes => 'थीम';

  @override
  String get shopStars => 'तारे';

  @override
  String get shopMoons => 'चाँद';

  @override
  String get shopColors => 'रंग';

  @override
  String get helpers => 'सहायक';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'संकेत',
      'undo': 'वापस लें',
      'other': 'बेदाग',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'अगली चाल और उसका कारण दिखाता है; बोर्ड पर गलती हो तो पहले वह।',
      'undo': 'आपकी आख़िरी चाल वापस लेता है।',
      'other': 'बोर्ड को उस समय पर लौटाता है जब वह आख़िरी बार पूरी तरह सही था और उसके बाद की चालें वापस लेता है।',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'आपके पास: $n';
  }

  @override
  String get all => 'सभी';

  @override
  String get confirmPurchase => 'ख़रीदारी';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ख़रीदें · $count × $name · धूल: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name तारों की धूल $price में। पुष्टि करें?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'जोड़ा गया: $count × $name।';
  }

  @override
  String get colorFor => 'रंग:';

  @override
  String get forStars => 'तारे';

  @override
  String get forMoons => 'चाँद';

  @override
  String get usedOnStars => 'तारों पर';

  @override
  String get usedOnMoons => 'चाँदों पर';

  @override
  String usedOn(String where) {
    return '$where इस्तेमाल में';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'चाँदों',
      'other': 'तारों',
    });
    return 'यह रंग $_temp0 पर इस्तेमाल हो रहा है। तारे और चाँद एक ही रंग के नहीं हो सकते।';
  }

  @override
  String get inventory => 'संग्रह';

  @override
  String get inUse => 'इस्तेमाल में';

  @override
  String get owned => 'आपका';

  @override
  String get use => 'इस्तेमाल करें';

  @override
  String buyFor(int price) {
    return 'ख़रीदें · तारों की धूल: $price';
  }

  @override
  String get bought => 'ख़रीदा गया और इस्तेमाल में है।';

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
      'forest': 'जंगल',
      'lavender': 'लैवेंडर',
      'aurora': 'उत्तरी ज्योति',
      'desert': 'रेगिस्तान',
      'glacier': 'हिमनद',
      'nebula': 'आकाशगंगा',
      'coral': 'प्रवाल भित्ति',
      'midnight': 'आधी रात',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'सूरज',
      'nova': 'चमक',
      'polar': 'ध्रुव तारा',
      'vega': 'अभिजित',
      'halo': 'प्रभामंडल',
      'aurora': 'उषा',
      'comet': 'धूमकेतु',
      'zenith': 'शिरोबिंदु',
      'ember': 'अंगारा',
      'astra': 'अस्त्रा',
      'lyra': 'वीणा',
      'sirius': 'व्याध',
      'dawn': 'भोर',
      'pulse': 'धड़कन',
      'prism': 'प्रिज़्म',
      'cosmos': 'ब्रह्मांड',
      'flare': 'ज्वाला',
      'arctic': 'पाला',
      'lotus': 'कमल',
      'ion': 'आयन',
      'crown': 'मुकुट',
      'echo': 'गूँज',
      'orbit': 'कक्षा',
      'radiant': 'आभा',
      'solstice': 'संक्रांति',
      'mirage': 'मृगतृष्णा',
      'nebula': 'निहारिका',
      'photon': 'फ़ोटॉन',
      'celeste': 'आसमान',
      'equinox': 'विषुव',
      'lumen': 'रोशनी',
      'quasar': 'क्वासर',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'अर्धचंद्र',
      'dusk': 'गोधूलि',
      'eclipse': 'चंद्रग्रहण',
      'tide': 'ज्वार',
      'selene': 'पूर्णिमा',
      'noctis': 'अंधेरा',
      'crescent': 'गड्ढा',
      'velvet': 'मख़मल',
      'indigo': 'रात का नीला',
      'twilight': 'शाम',
      'dream': 'सपना',
      'misty': 'धुंधला',
      'opal': 'ओपल',
      'bluehour': 'नीला पहर',
      'iris': 'आइरिस',
      'astral': 'तारों भरा',
      'rosemoon': 'गुलाबी चाँद',
      'coral': 'मूँगा',
      'blush': 'लालिमा',
      'amethyst': 'जामुनिया',
      'lavender': 'संगमरमर',
      'marine': 'समुद्र',
      'lagoon': 'खाड़ी',
      'mint': 'हवा का झोंका',
      'jade': 'हरिताश्म',
      'pearl': 'मोती',
      'frost': 'तुषार',
      'silver': 'चाँदी',
      'cloud': 'रुई',
      'moonstone': 'चंद्रकांत',
      'horizon': 'क्षितिज',
      'aether': 'आकाश तत्व',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'सुनहरा',
      'cb692f6': 'बैंगनी',
      'cfde047': 'नींबू',
      'cfbbf24': 'सूरजमुखी',
      'cf59e0b': 'कहरुवा',
      'cd97706': 'शहद',
      'cfdba74': 'आड़ू',
      'cfb923c': 'संतरी',
      'cf97316': 'नारंगी',
      'cff8a5b': 'सामन',
      'cfb7185': 'गुलाब',
      'cfda4af': 'हल्का गुलाबी',
      'cf472b6': 'गुलाबी',
      'cf0abfc': 'ऑर्किड',
      'ce879f9': 'फ़ुशिया',
      'cd8b4fe': 'बकाइन',
      'cc084fc': 'जामुनी',
      'ca78bfa': 'बनफ़शा',
      'c8b5cf6': 'अंगूरी',
      'ca5b4fc': 'बादल',
      'c818cf8': 'सदाबहार',
      'c7c83fd': 'आइरिस',
      'c6366f1': 'नील',
      'c93c5fd': 'बर्फ़ीला नीला',
      'c60a5fa': 'आसमानी',
      'c38bdf8': 'समुद्री',
      'c0ea5e9': 'नीलम',
      'c67e8f9': 'एक्वामरीन',
      'c22d3ee': 'फ़िरोज़ी',
      'c5eead4': 'पानी हरा',
      'c2dd4bf': 'लैगून',
      'c14b8a6': 'हरा-नीला',
      'c6ee7b7': 'पुदीना',
      'c86efac': 'अंकुर',
      'ca3e635': 'हरा नींबू',
      'cbef264': 'पिस्ता',
      'cd9f99d': 'चाय हरा',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x तारों की धूल · विज्ञापन देखें';

  @override
  String dustAdOffer(int dust) {
    return 'विज्ञापन देखें +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'आपको तारों की धूल मिली: +$dust।';
  }

  @override
  String rewardDoubled(int dust) {
    return 'इनाम दोगुना: तारों की धूल +$dust।';
  }

  @override
  String get adUnavailable =>
      'अभी विज्ञापन लोड नहीं हो सका। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get privacyOptions => 'निजता विकल्प';

  @override
  String get notEnoughDust =>
      'आपके पास पर्याप्त तारों की धूल नहीं है। और पाने के लिए लेवल हल करें।';

  @override
  String get noMistakes => 'कोई गलती नहीं, आपका बोर्ड सही राह पर है।';

  @override
  String get alreadyChecked =>
      'आप यह बोर्ड पहले ही जाँच चुके हैं। पहले नई चाल चलें।';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'तारों की धूल: $dust · संकेत: $hintTokens · वापसी: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'संकेत +$hints, वापसी +$undos';
  }

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get sfxVolume => 'ध्वनि प्रभाव';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get vibration => 'कंपन';

  @override
  String get language => 'भाषा';

  @override
  String get languageSoon => 'जल्द आ रहा है';

  @override
  String get backToMenu => 'मुख्य मेनू पर लौटें';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · संस्करण $version';
  }

  @override
  String get tutorial => 'ट्यूटोरियल';

  @override
  String get openTutorial => 'ट्यूटोरियल खोलें';

  @override
  String get skip => 'छोड़ें';

  @override
  String get start => 'शुरू करें';

  @override
  String get tutorialWrong => 'अभी नहीं, एक बार और टैप करें।';

  @override
  String get tutorialWell => 'बहुत बढ़िया!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'टैप करके रखें',
      'pair': 'एक साथ अधिकतम दो',
      'lineFull': 'आधे तारे, आधे चाँद',
      'constraint': '= और × के चिह्न',
      'other': 'आप तैयार हैं!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'खाने पर हर टैप उसे बदलता है: खाली → तारा → चाँद। चमकते खाने में एक तारा रखें।',
      'pair': 'किसी पंक्ति या स्तंभ में तीन एक जैसे चिह्न साथ-साथ नहीं हो सकते। अटक जाएँ तो संकेत मदद करता है: नीचे संकेत बटन दबाएँ।',
      'lineFull': 'हर पंक्ति और स्तंभ में 3 तारे और 3 चाँद होते हैं। इस पंक्ति में गलती से चौथा चाँद रख दिया गया है। वापस लें आपकी आख़िरी चाल वापस लेता है: वापस लें बटन दबाएँ।',
      'constraint': '= से जुड़े खाने एक जैसे होते हैं, × से जुड़े अलग। आपकी आख़िरी दो चालों में गलती है। बेदाग बोर्ड को उस समय पर लौटाता है जब वह आख़िरी बार पूरी तरह सही था: बेदाग बटन दबाएँ।',
      'other': 'हर पहेली बिना अंदाज़े, सिर्फ़ तर्क से हल होती है। संकेत, वापस लें और बेदाग हर लेवल में आपके साथ हैं। मज़े करें!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'संकेत अगली चाल और उसका कारण दिखाता है: निशान लगे दो चाँदों के बगल में तीसरा चाँद नहीं आ सकता। चमकते खाने में एक तारा रखें।',
      'lineFull': 'चाँद वापस ले लिया गया। इस पंक्ति में पहले से 3 चाँद हैं; आख़िरी खाने में क्या आएगा?',
      'constraint': 'गलत चालें वापस ले ली गईं। बगल का खाना चाँद है और दोनों के बीच = है; चमकते खाने में क्या आएगा?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'सहायक और इनाम';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'हर लेवल में मुफ़्त: संकेत $hints, वापसी $undos।';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'हर $every लेवल पर पहली बार हल करने पर संकेत +$hints और वापसी +$undos मिलते हैं।';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'मुफ़्त इस्तेमाल और टोकन ख़त्म होने पर सहायक तारों की धूल से मिलते हैं: संकेत $hint, वापसी $undo, बेदाग $rewind। आप उन्हें दुकान के सहायक टैब से पहले भी ख़रीद सकते हैं।';
  }

  @override
  String get helperRuleCheck =>
      'बेदाग एक ही बोर्ड को दो बार नहीं जाँचता; फिर से इस्तेमाल करने से पहले नई चाल चलें।';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'नया लेवल पहली बार हल करने पर तारों की धूल मिलती है: $reward, और बिना संकेत +$bonus और। चुनौती लेवल में इनाम $multiplier गुना है।';
  }

  @override
  String get statsTitle => 'आँकड़े';

  @override
  String get statSolved => 'हल किए';

  @override
  String get statBest => 'सबसे अच्छा समय';

  @override
  String get statAverage => 'औसत';

  @override
  String get statNoHints => 'बिना संकेत हल किए';

  @override
  String get statLevel => 'मौजूदा लेवल';

  @override
  String get statTotal => 'कुल समय';

  @override
  String get statHintsUsed => 'इस्तेमाल किए संकेत';

  @override
  String get statFewestMoves => 'सबसे कम चालें';

  @override
  String get statAverageMoves => 'औसत चालें';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (लेवल $level)';
  }

  @override
  String get newRecord => 'नया रिकॉर्ड!';

  @override
  String get record => 'रिकॉर्ड';

  @override
  String get statsEmpty =>
      'अभी कोई लेवल हल नहीं हुआ। पहला लेवल पूरा करने पर आपके आँकड़े यहाँ दिखेंगे।';

  @override
  String get rule1 =>
      'हर खाने में एक तारा या एक चाँद रखें। हर टैप उसे बदलता है: खाली → तारा → चाँद → खाली।';

  @override
  String get rule2 =>
      'किसी पंक्ति या स्तंभ में अधिकतम दो एक जैसे चिह्न साथ-साथ हो सकते हैं।';

  @override
  String get rule3 => 'हर पंक्ति और स्तंभ में 3 तारे और 3 चाँद होते हैं।';

  @override
  String get rule4 =>
      '= से जुड़े खाने एक जैसे और × से जुड़े खाने अलग होने चाहिए।';

  @override
  String get rule5 =>
      'हर पहेली बिना अंदाज़े, सिर्फ़ तर्क से हल हो सकती है। अटक जाएँ तो संकेत अगली चाल और उसका कारण दिखाता है।';

  @override
  String get hintThreeInARow =>
      'तीन एक जैसे चिह्न साथ-साथ नहीं हो सकते। निशान लगे खानों में से एक बदलें।';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पंक्ति',
      'other': 'स्तंभ',
    });
    return 'हर पंक्ति और स्तंभ में 3 तारे और 3 चाँद होने चाहिए। निशान लगे $_temp0 में यह चिह्न ज़्यादा है।';
  }

  @override
  String get hintSameBroken => '= से जुड़े खानों में एक ही चिह्न होना चाहिए।';

  @override
  String get hintDifferentBroken =>
      '× से जुड़े खानों में अलग-अलग चिह्न होने चाहिए।';

  @override
  String get hintWrongCell =>
      'निशान लगा खाना गलत है। अभी कोई नियम नहीं टूटा, पर इस चिह्न से पहेली हल नहीं हो सकती। खाना मिटाएँ।';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    return 'निशान लगे खाने में $_temp0 होना चाहिए।';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारे',
      'other': 'चाँद',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    return 'दो $_temp0 साथ-साथ हैं। तीन लगातार नहीं हो सकते, इसलिए निशान लगे खाने में $_temp1 होना चाहिए।';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारों',
      'other': 'चाँदों',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    return 'दो $_temp0 के बीच सिर्फ़ एक खाली खाना है। वहाँ $_temp1 रखने से तीन लगातार हो जाएँगे, इसलिए निशान लगे खाने में $_temp2 होना चाहिए।';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    return '= का मतलब है दोनों खाने एक जैसे हैं। बगल के खाने में $_temp0 है, इसलिए निशान लगे खाने में भी $_temp1 होना चाहिए।';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    return '× का मतलब है दोनों खाने अलग हैं। बगल के खाने में $_temp0 है, इसलिए निशान लगे खाने में $_temp1 होना चाहिए।';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पंक्ति',
      'other': 'स्तंभ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'तारे',
      'other': 'चाँद',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'तारे',
      'other': 'चाँद',
    });
    return 'इस $_temp0 में पहले से 3 $_temp1 हैं। बाकी खानों में $_temp2 होने चाहिए।';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'पंक्ति',
      'other': 'स्तंभ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'तारा',
      'other': 'चाँद',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'पंक्ति',
      'other': 'स्तंभ',
    });
    return 'इस $_temp0 को नियमों के अनुसार भरने के हर तरीके में निशान लगे खाने में $_temp1 आता है। $_temp2 के खाली खानों और चिह्नों पर एक साथ सोचें।';
  }

  @override
  String get daily => 'दैनिक पहेली';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'दैनिक पहेली · $difficulty';
  }

  @override
  String get continueDaily => 'दैनिक पहेली जारी रखें';

  @override
  String todaysRanking(int rank) {
    return 'आज की रैंकिंग · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'नई पहेली $time में';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String get difficultyEasy => 'आसान';

  @override
  String get difficultyMedium => 'मध्यम';

  @override
  String get difficultyHard => 'कठिन';

  @override
  String get dailyLabel => 'दैनिक';

  @override
  String get dailyStartBody =>
      'सिर्फ़ आपका पहला प्रयास गिना जाता है। जब आप पहेली से दूर होते हैं, तो घड़ी रुक जाती है।';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'इस पहेली में सहायक: संकेत ×$hints, वापस लें ×$undos। बेदाग नहीं।';
  }

  @override
  String get dailyStart => 'शुरू करें';

  @override
  String get dailyOfflineTitle => 'इंटरनेट नहीं है';

  @override
  String get dailyOfflineBody =>
      'दैनिक पहेली के लिए इंटरनेट कनेक्शन चाहिए। ऑनलाइन होने पर फिर से कोशिश करें।';

  @override
  String get dailyNotReady =>
      'आज की पहेली अभी तैयार नहीं है। थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get dailyClosed =>
      'इस दिन की पहेली बंद हो गई है। अगली 00:00 UTC पर शुरू होगी।';

  @override
  String get dailyFailed => 'कुछ गलत हो गया। थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get dailyHelperUsedUp => 'आज की पहेली के लिए यह सहायक खत्म हो गया है।';

  @override
  String get profileNameTitle => 'प्रोफ़ाइल नाम';

  @override
  String profileNameBody(int min, int max) {
    return 'दूसरे लोग यह नाम लीडरबोर्ड पर देखते हैं। $min–$max अक्षर या अंक, शब्दों के बीच एक-एक स्पेस।';
  }

  @override
  String get profileNameHint => 'आपका नाम';

  @override
  String get profileNameInvalid => 'यह नाम नियमों के अनुसार नहीं है।';

  @override
  String get save => 'सहेजें';

  @override
  String get dailySending => 'आपका नतीजा भेजा जा रहा है…';

  @override
  String get dailySendFailed =>
      'आपका नतीजा भेजा नहीं जा सका। ऑनलाइन होते ही भेज दिया जाएगा।';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String dailyYourRank(int rank, int players) {
    return 'आपका स्थान: $players में से $rank';
  }

  @override
  String get leaderboard => 'लीडरबोर्ड';

  @override
  String get leaderboardToday => 'आज';

  @override
  String get leaderboardYesterday => 'कल';

  @override
  String get leaderboardNote => 'दिन 00:00 UTC पर बदलता है';

  @override
  String get leaderboardEmpty => 'अभी तक किसी ने इसे हल नहीं किया है।';

  @override
  String get leaderboardNotPlayed => 'आपने इस दिन की पहेली हल नहीं की।';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'शीर्ष 3 के इनाम: $first / $second / $third तारों की धूल';
  }

  @override
  String get streakTitle => 'दैनिक सिलसिला';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'फ़्रीज़: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'अपना सिलसिला बढ़ाने के लिए हर दिन दैनिक पहेली हल करें। फ़्रीज़ एक छूटे दिन को बचाता है, पर सिलसिले में नहीं जुड़ता। हर $week दिन पर आपको +$bonus तारों की धूल मिलती है।';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'एक फ़्रीज़ पाने के लिए $solves और दैनिक पहेलियाँ हल करें।';
  }

  @override
  String get streakFreezeFull =>
      'आपके फ़्रीज़ भरे हुए हैं। एक इस्तेमाल करने पर नया बनना शुरू होगा।';

  @override
  String get prizeTitle => 'बधाई हो!';

  @override
  String prizeBody(int rank, int dust) {
    return 'कल की दैनिक पहेली में आप #$rank पर रहे! +$dust तारों की धूल';
  }

  @override
  String get freezeName => 'सिलसिला फ़्रीज़';

  @override
  String freezeInfo(int max) {
    return 'कोई दिन छूटने पर आपका दैनिक सिलसिला बचाए रखता है। आप अधिकतम $max रख सकते हैं।';
  }

  @override
  String get freezeBuy => 'ख़रीदें';

  @override
  String freezeConfirm(int price) {
    return '$price तारों की धूल में 1 सिलसिला फ़्रीज़ ख़रीदें?';
  }

  @override
  String get freezeBought => 'सिलसिला फ़्रीज़ ख़रीद लिया।';

  @override
  String get profileName => 'प्रोफ़ाइल नाम';

  @override
  String get change => 'बदलें';

  @override
  String freezeFull(int max) {
    return 'आप अधिकतम $max फ़्रीज़ रख सकते हैं।';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'जोड़ें';

  @override
  String get linkedGooglePlay => 'जुड़ा हुआ';

  @override
  String get linkedGooglePlayDone =>
      'आपकी प्रोफ़ाइल Google Play से जुड़ गई है। नए फ़ोन पर भी जोड़ें, आपका नाम, सिलसिला और प्रगति साथ आएँगे।';

  @override
  String get linkedGooglePlaySwitched =>
      'इस Google Play खाते की प्रोफ़ाइल पर बदल दिया गया।';

  @override
  String get linkFailed => 'Google Play से नहीं जुड़ सका। फिर से कोशिश करें।';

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
  String get unlinkTitle => 'Google Play से अलग करें?';

  @override
  String get unlinkBody =>
      'आपकी प्रगति इस फ़ोन पर रहेगी; आपका क्लाउड सेव, नाम और सिलसिला Google Play खाते के साथ रहेंगे। खाता बदलने के लिए पहले Play Games ऐप में खाता बदलें, फिर यहाँ दोबारा जोड़ें पर टैप करें।';

  @override
  String get unlink => 'अलग करें';

  @override
  String get unlinkDone => 'Google Play अलग कर दिया गया।';

  @override
  String get adFreeActive => 'विज्ञापन-मुक्त';

  @override
  String get redeemCode => 'कोड भुनाएँ';

  @override
  String get redeemCodeBody =>
      'आपको मिला कोड लिखें। हर कोड एक खाते पर एक बार चलता है।';

  @override
  String get redeem => 'भुनाएँ';

  @override
  String get codeInvalid => 'यह कोड मान्य नहीं है। अक्षर जाँचें।';

  @override
  String get codeAlreadyUsed => 'आप यह कोड पहले ही इस्तेमाल कर चुके हैं।';

  @override
  String get codeUsedUp => 'यह कोड पूरा इस्तेमाल हो चुका है।';

  @override
  String get codeExpired => 'इस कोड की अवधि ख़त्म हो गई है।';

  @override
  String get codeOffline => 'कोड भुनाने के लिए इंटरनेट कनेक्शन चाहिए।';

  @override
  String get codeRedeemed => 'कोड भुनाया गया';

  @override
  String codeRewardDust(int dust) {
    return '+$dust तारों की धूल';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'विज्ञापन हटाए गए';

  @override
  String codeRewardItem(String name) {
    return 'नया: $name';
  }

  @override
  String get codeRewardNothingNew => 'इस कोड की हर चीज़ आपके पास पहले से है।';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play जोड़ें (सेटिंग्स), तो विज्ञापन-मुक्त खेल नए फ़ोन पर भी साथ आएगा।';

  @override
  String get shopDust => 'धूल';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString तारों की धूल';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ज़्यादा';
  }

  @override
  String get removeAds => 'विज्ञापन हटाएँ';

  @override
  String get removeAdsBody =>
      'लेवल के बीच अब कोई विज्ञापन नहीं। आपके Google खाते के साथ रहता है, नए फ़ोन पर भी।';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString तारों की धूल जोड़ी गई।';
  }

  @override
  String get storePending => 'भुगतान बाकी है। पूरा होते ही जोड़ दिया जाएगा।';

  @override
  String get storeFailed => 'ख़रीदारी पूरी नहीं हुई। फिर से कोशिश करें।';

  @override
  String get storeUnavailable =>
      'अभी ख़रीदारी उपलब्ध नहीं है। पक्का करें कि Google Play Store इंस्टॉल और अपडेट है।';

  @override
  String get dailyReminder => 'दैनिक याद दिलाना';

  @override
  String get reminderTitle => 'नई दैनिक पहेली तैयार है';

  @override
  String get reminderBody => 'आज की पहेली आपका इंतज़ार कर रही है।';

  @override
  String reminderBodyStreak(int count) {
    return 'अपना $count दिन का सिलसिला जारी रखें!';
  }

  @override
  String get reminderAskTitle => 'कल याद दिलाएँ?';

  @override
  String get reminderAskBody =>
      'अगली दैनिक पहेली तैयार होने पर हम सूचना भेज सकते हैं। आप इसे कभी भी सेटिंग्स में बंद कर सकते हैं।';

  @override
  String get reminderAskYes => 'हाँ, याद दिलाएँ';

  @override
  String get reminderAskNo => 'अभी नहीं';

  @override
  String get reminderDenied =>
      'इस ऐप की सूचनाएँ बंद हैं। आप उन्हें फ़ोन की सेटिंग्स में चालू कर सकते हैं।';

  @override
  String get cloudSaveTitle => 'क्लाउड सेव मिला';

  @override
  String get cloudSaveBody =>
      'इस Google Play खाते में दूसरी प्रगति सहेजी हुई है। आप कौन-सी रखना चाहते हैं? दूसरी बदल दी जाएगी।';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'क्लाउड: लेवल $level · $dust तारों की धूल';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'यह फ़ोन: लेवल $level · $dust तारों की धूल';
  }

  @override
  String get cloudSaveUseCloud => 'क्लाउड';

  @override
  String get cloudSaveUsePhone => 'यह फ़ोन';

  @override
  String cloudSaveRestored(int level) {
    return 'क्लाउड सेव लोड हुआ: लेवल $level।';
  }

  @override
  String get deleteAccount => 'मेरा खाता हटाएँ';

  @override
  String get deleteAccountTitle => 'अपना खाता हटाएँ?';

  @override
  String get deleteAccountBody =>
      'आपका प्रोफ़ाइल नाम, सिलसिला, क्लाउड सेव और लीडरबोर्ड की पंक्तियाँ हटा दी जाएँगी। आपकी लेवल प्रगति और तारों की धूल इस फ़ोन पर रहेगी। इसे पलटा नहीं जा सकता।';

  @override
  String get deleteAccountDone => 'आपका खाता हटा दिया गया।';

  @override
  String get delete => 'हटाएँ';

  @override
  String dailyServerError(String code) {
    return 'सर्वर पर कुछ गलत हो गया ($code)। थोड़ी देर बाद फिर से कोशिश करें।';
  }
}
