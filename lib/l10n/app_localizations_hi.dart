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
    return '$value (L$level)';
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
