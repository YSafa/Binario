// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get subtitle => 'நட்சத்திரங்களும் நிலவுகளும் கொண்ட தர்க்கப் புதிர்';

  @override
  String get play => 'விளையாடு';

  @override
  String get continueGame => 'தொடர்';

  @override
  String get howToPlay => 'எப்படி விளையாடுவது';

  @override
  String get ok => 'சரி';

  @override
  String get back => 'பின்செல்';

  @override
  String level(int n) {
    return 'நிலை $n';
  }

  @override
  String playLevel(int n) {
    return 'விளையாடு · நிலை $n';
  }

  @override
  String continueLevel(int n) {
    return 'தொடர் · நிலை $n';
  }

  @override
  String get levels => 'நிலைகள்';

  @override
  String get levelNotSolved => 'இன்னும் தீர்க்கவில்லை';

  @override
  String get levelNoRecord =>
      'இந்த நிலைக்கு இன்னும் சாதனை இல்லை. மீண்டும் தீர்த்தால் இங்கே தெரியும்.';

  @override
  String get recordTime => 'சிறந்த நேரம்';

  @override
  String get recordMoves => 'குறைந்த நகர்வுகள்';

  @override
  String get recordNoHints => 'குறிப்பு இல்லாமல்';

  @override
  String get yes => 'ஆம்';

  @override
  String get no => 'இல்லை';

  @override
  String get cancel => 'ரத்துசெய்';

  @override
  String get abandonTitle => 'முடிக்காத நிலை';

  @override
  String abandonBody(int unfinished, int next) {
    return 'நிலை $unfinished முடியவில்லை. அதை விட்டுவிட்டு நிலை $next-ஐத் திறக்கவா? முடிக்காத நிலையின் முன்னேற்றம் அழியும்.';
  }

  @override
  String get challenge => 'சவால் ✦';

  @override
  String get challengeBody =>
      'இந்த நிலைக்குச் சற்று அதிகம் யோசிக்க வேண்டும்: ஒரு முழு வரிசையையோ நெடுவரிசையையோ ஒரே நேரத்தில் பார்க்க வேண்டியிருக்கலாம்.';

  @override
  String get time => 'நேரம்';

  @override
  String get moves => 'நகர்வுகள்';

  @override
  String get levelLabel => 'நிலை';

  @override
  String get hints => 'குறிப்புகள்';

  @override
  String get winTitle => 'புதிர் தீர்ந்தது';

  @override
  String get nextLevel => 'அடுத்த நிலை';

  @override
  String get mainMenu => 'முதன்மை மெனு';

  @override
  String get hint => 'குறிப்பு';

  @override
  String get hintTitle => 'குறிப்பு';

  @override
  String get hintMistakeTitle => 'ஒரு பிழை உள்ளது';

  @override
  String get applyHint => 'வை';

  @override
  String get clearCell => 'அழி';

  @override
  String get close => 'மூடு';

  @override
  String get undo => 'திரும்பப் பெறு';

  @override
  String get restart => 'மீண்டும் தொடங்கு';

  @override
  String get rewind => 'பிழையின்றி';

  @override
  String get dust => 'நட்சத்திரத் தூசி';

  @override
  String get token => 'டோக்கன்';

  @override
  String get free => 'இலவசம்';

  @override
  String get shop => 'கடை';

  @override
  String get shopThemes => 'தீம்கள்';

  @override
  String get shopStars => 'நட்சத்திரங்கள்';

  @override
  String get shopMoons => 'நிலவுகள்';

  @override
  String get shopColors => 'நிறங்கள்';

  @override
  String get helpers => 'உதவிகள்';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'குறிப்பு',
      'undo': 'திரும்பப் பெறு',
      'other': 'பிழையின்றி',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'அடுத்த படியையும் அதன் காரணத்தையும் காட்டும்; பலகையில் பிழை இருந்தால் முதலில் அதை.',
      'undo': 'உங்கள் கடைசி நகர்வைத் திரும்பப் பெறும்.',
      'other': 'பலகை கடைசியாக முழுமையாகச் சரியாக இருந்த நிலைக்குத் திருப்பி, அதன் பிறகான நகர்வுகளைத் திரும்பப் பெறும்.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'உங்களிடம்: $n';
  }

  @override
  String get all => 'அனைத்தும்';

  @override
  String get confirmPurchase => 'வாங்குதல்';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'வாங்கு · $count × $name · தூசி: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name நட்சத்திரத் தூசி $price-க்கு. உறுதிசெய்யவா?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'சேர்க்கப்பட்டது: $count × $name.';
  }

  @override
  String get colorFor => 'நிறம்:';

  @override
  String get forStars => 'நட்சத்திரங்கள்';

  @override
  String get forMoons => 'நிலவுகள்';

  @override
  String get usedOnStars => 'நட்சத்திரங்களில்';

  @override
  String get usedOnMoons => 'நிலவுகளில்';

  @override
  String usedOn(String where) {
    return '$where பயன்பாட்டில்';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'நிலவுகளில்',
      'other': 'நட்சத்திரங்களில்',
    });
    return 'இந்த நிறம் $_temp0 பயன்பாட்டில் உள்ளது. நட்சத்திரங்களும் நிலவுகளும் ஒரே நிறத்தில் இருக்க முடியாது.';
  }

  @override
  String get inventory => 'சேமிப்பு';

  @override
  String get inUse => 'பயன்பாட்டில்';

  @override
  String get owned => 'உங்களுடையது';

  @override
  String get use => 'பயன்படுத்து';

  @override
  String buyFor(int price) {
    return 'வாங்கு · நட்சத்திரத் தூசி: $price';
  }

  @override
  String get bought => 'வாங்கப்பட்டது, பயன்பாட்டில் உள்ளது.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'தோற்றம்: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'இரவு',
      'sunset': 'சூரிய அஸ்தமனம்',
      'ocean': 'பெருங்கடல்',
      'forest': 'காடு',
      'lavender': 'லாவெண்டர்',
      'aurora': 'துருவ ஒளி',
      'desert': 'பாலைவனம்',
      'glacier': 'பனியாறு',
      'nebula': 'விண்மீன் திரள்',
      'coral': 'பவளப்பாறை',
      'midnight': 'நள்ளிரவு',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'சூரியன்',
      'nova': 'மின்னல்',
      'polar': 'துருவ நட்சத்திரம்',
      'vega': 'வேகா',
      'halo': 'ஒளிவட்டம்',
      'aurora': 'விடியல் ஒளி',
      'comet': 'வால் நட்சத்திரம்',
      'zenith': 'உச்சி',
      'ember': 'தணல்',
      'astra': 'அஸ்ட்ரா',
      'lyra': 'யாழ்',
      'sirius': 'சிரியஸ்',
      'dawn': 'விடியல்',
      'pulse': 'துடிப்பு',
      'prism': 'பட்டகம்',
      'cosmos': 'பிரபஞ்சம்',
      'flare': 'சுடர்',
      'arctic': 'உறைபனி',
      'lotus': 'தாமரை',
      'ion': 'அயனி',
      'crown': 'கிரீடம்',
      'echo': 'எதிரொலி',
      'orbit': 'சுற்றுப்பாதை',
      'radiant': 'பிரகாசம்',
      'solstice': 'கதிர்த்திருப்பம்',
      'mirage': 'கானல் நீர்',
      'nebula': 'நெபுலா',
      'photon': 'ஃபோட்டான்',
      'celeste': 'வானம்',
      'equinox': 'சம இரவு நாள்',
      'lumen': 'ஒளி',
      'quasar': 'குவாசார்',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'பிறை',
      'dusk': 'அந்தி',
      'eclipse': 'சந்திர கிரகணம்',
      'tide': 'அலை ஏற்றம்',
      'selene': 'பௌர்ணமி',
      'noctis': 'இருள்',
      'crescent': 'பள்ளம்',
      'velvet': 'வெல்வெட்',
      'indigo': 'இரவு நீலம்',
      'twilight': 'மாலை',
      'dream': 'கனவு',
      'misty': 'மூடுபனி',
      'opal': 'ஓப்பல்',
      'bluehour': 'நீல நேரம்',
      'iris': 'ஐரிஸ்',
      'astral': 'நட்சத்திர இரவு',
      'rosemoon': 'ரோஜா நிலா',
      'coral': 'பவளம்',
      'blush': 'செம்மை',
      'amethyst': 'செவ்வந்திக்கல்',
      'lavender': 'பளிங்கு',
      'marine': 'கடல்',
      'lagoon': 'விரிகுடா',
      'mint': 'தென்றல்',
      'jade': 'பச்சைக்கல்',
      'pearl': 'முத்து',
      'frost': 'பனித்துளி',
      'silver': 'வெள்ளி',
      'cloud': 'பஞ்சு',
      'moonstone': 'சந்திரகாந்தக்கல்',
      'horizon': 'அடிவானம்',
      'aether': 'ஈதர்',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'தங்கம்',
      'cb692f6': 'ஊதா',
      'cfde047': 'எலுமிச்சை',
      'cfbbf24': 'சூரியகாந்தி',
      'cf59e0b': 'அம்பர்',
      'cd97706': 'தேன்',
      'cfdba74': 'பீச்',
      'cfb923c': 'நாரத்தை',
      'cf97316': 'ஆரஞ்சு',
      'cff8a5b': 'சால்மன்',
      'cfb7185': 'ரோஜா',
      'cfda4af': 'மென் இளஞ்சிவப்பு',
      'cf472b6': 'இளஞ்சிவப்பு',
      'cf0abfc': 'ஆர்க்கிட்',
      'ce879f9': 'ஃபுஷியா',
      'cd8b4fe': 'லைலாக்',
      'cc084fc': 'செவ்வந்தி',
      'ca78bfa': 'வயலட்',
      'c8b5cf6': 'திராட்சை',
      'ca5b4fc': 'மேகம்',
      'c818cf8': 'நித்யகல்யாணி',
      'c7c83fd': 'ஐரிஸ்',
      'c6366f1': 'அவுரி',
      'c93c5fd': 'பனி நீலம்',
      'c60a5fa': 'வான நீலம்',
      'c38bdf8': 'கடல் நீலம்',
      'c0ea5e9': 'நீலக்கல்',
      'c67e8f9': 'அக்வாமரைன்',
      'c22d3ee': 'டர்க்காய்ஸ்',
      'c5eead4': 'நீர்ப் பச்சை',
      'c2dd4bf': 'காயல்',
      'c14b8a6': 'நீலப் பச்சை',
      'c6ee7b7': 'புதினா',
      'c86efac': 'முளை',
      'ca3e635': 'லைம்',
      'cbef264': 'பிஸ்தா',
      'cd9f99d': 'தேநீர்ப் பச்சை',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x நட்சத்திரத் தூசி · விளம்பரம் பார்';

  @override
  String dustAdOffer(int dust) {
    return 'விளம்பரம் பார் +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'நட்சத்திரத் தூசி கிடைத்தது: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'பரிசு இரட்டிப்பானது: நட்சத்திரத் தூசி +$dust.';
  }

  @override
  String get adUnavailable =>
      'இப்போது விளம்பரத்தை ஏற்ற முடியவில்லை. சிறிது நேரம் கழித்து முயலவும்.';

  @override
  String get privacyOptions => 'தனியுரிமை விருப்பங்கள்';

  @override
  String get notEnoughDust =>
      'போதுமான நட்சத்திரத் தூசி இல்லை. மேலும் பெற நிலைகளைத் தீர்க்கவும்.';

  @override
  String get noMistakes => 'பிழை இல்லை, உங்கள் பலகை சரியான பாதையில் உள்ளது.';

  @override
  String get alreadyChecked =>
      'இந்தப் பலகையை ஏற்கனவே சரிபார்த்துவிட்டீர்கள். முதலில் புதிய நகர்வு செய்யுங்கள்.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'நட்சத்திரத் தூசி: $dust · குறிப்புகள்: $hintTokens · திரும்பல்: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'குறிப்புகள் +$hints, திரும்பல் +$undos';
  }

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get sfxVolume => 'ஒலி விளைவுகள்';

  @override
  String get darkTheme => 'இருண்ட தீம்';

  @override
  String get vibration => 'அதிர்வு';

  @override
  String get language => 'மொழி';

  @override
  String get languageSoon => 'விரைவில்';

  @override
  String get backToMenu => 'முதன்மை மெனுவுக்குத் திரும்பு';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · பதிப்பு $version';
  }

  @override
  String get tutorial => 'பயிற்சி';

  @override
  String get openTutorial => 'பயிற்சியைத் திற';

  @override
  String get skip => 'தவிர்';

  @override
  String get start => 'தொடங்கு';

  @override
  String get tutorialWrong => 'இன்னும் இல்லை, மீண்டும் ஒருமுறை தட்டவும்.';

  @override
  String get tutorialWell => 'அருமை!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'தட்டி வை',
      'pair': 'அருகருகே அதிகபட்சம் இரண்டு',
      'lineFull': 'பாதி நட்சத்திரம், பாதி நிலா',
      'constraint': '= மற்றும் × குறிகள்',
      'other': 'நீங்கள் தயார்!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'கட்டத்தை ஒவ்வொரு முறை தட்டும்போதும் மாறும்: வெற்று → நட்சத்திரம் → நிலா. ஒளிரும் கட்டத்தில் ஒரு நட்சத்திரம் வையுங்கள்.',
      'pair': 'ஒரு வரிசையிலோ நெடுவரிசையிலோ ஒரே மாதிரியான மூன்று குறிகள் அருகருகே வர முடியாது. சிக்கிக்கொண்டால் குறிப்பு உதவும்: கீழே உள்ள குறிப்பு பொத்தானை அழுத்துங்கள்.',
      'lineFull': 'ஒவ்வொரு வரிசையிலும் நெடுவரிசையிலும் 3 நட்சத்திரங்களும் 3 நிலவுகளும் உள்ளன. இந்த வரிசையில் தவறுதலாக நான்காவது நிலா வைக்கப்பட்டுள்ளது. திரும்பப் பெறு உங்கள் கடைசி நகர்வைத் திரும்பப் பெறும்: திரும்பப் பெறு பொத்தானை அழுத்துங்கள்.',
      'constraint': '= ஆல் இணைந்த கட்டங்கள் ஒன்றே, × ஆல் இணைந்தவை வேறுபட்டவை. உங்கள் கடைசி இரண்டு நகர்வுகளில் பிழை உள்ளது. பிழையின்றி பலகையைக் கடைசியாக முழுமையாகச் சரியாக இருந்த நிலைக்குத் திருப்பும்: பிழையின்றி பொத்தானை அழுத்துங்கள்.',
      'other': 'ஒவ்வொரு புதிரும் யூகிக்காமல் தர்க்கத்தால் மட்டுமே தீரும். குறிப்பு, திரும்பப் பெறு, பிழையின்றி ஒவ்வொரு நிலையிலும் உங்களுடன் உள்ளன. மகிழ்ச்சியாக விளையாடுங்கள்!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'குறிப்பு அடுத்த படியையும் காரணத்தையும் காட்டுகிறது: குறிக்கப்பட்ட இரண்டு நிலவுகளுக்கு அருகில் மூன்றாவது நிலா வர முடியாது. ஒளிரும் கட்டத்தில் ஒரு நட்சத்திரம் வையுங்கள்.',
      'lineFull': 'நிலா திரும்பப் பெறப்பட்டது. இந்த வரிசையில் ஏற்கனவே 3 நிலவுகள் உள்ளன; கடைசிக் கட்டத்தில் என்ன வர வேண்டும்?',
      'constraint': 'தவறான நகர்வுகள் திரும்பப் பெறப்பட்டன. அருகிலுள்ள கட்டம் நிலா, இடையில் = உள்ளது; ஒளிரும் கட்டத்தில் என்ன வர வேண்டும்?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'உதவிகளும் பரிசுகளும்';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ஒவ்வொரு நிலையிலும் இலவசம்: குறிப்புகள் $hints, திரும்பல் $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ஒவ்வொரு $every நிலைகளுக்கும், முதல் தீர்வில் குறிப்புகள் +$hints, திரும்பல் +$undos கிடைக்கும்.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'இலவசப் பயன்பாடுகளும் டோக்கன்களும் தீர்ந்தால் உதவிகளுக்கு நட்சத்திரத் தூசி செலவாகும்: குறிப்பு $hint, திரும்பல் $undo, பிழையின்றி $rewind. கடையின் உதவிகள் பகுதியில் முன்கூட்டியே வாங்கலாம்.';
  }

  @override
  String get helperRuleCheck =>
      'பிழையின்றி ஒரே பலகையை இருமுறை சரிபார்க்காது; மீண்டும் பயன்படுத்தும் முன் புதிய நகர்வு செய்யுங்கள்.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'புதிய நிலையை முதல்முறை தீர்த்தால் நட்சத்திரத் தூசி: $reward, குறிப்பு இல்லாமல் தீர்த்தால் மேலும் +$bonus. சவால் நிலைகளில் பரிசு $multiplier மடங்கு.';
  }

  @override
  String get statsTitle => 'புள்ளிவிவரம்';

  @override
  String get statSolved => 'தீர்த்தவை';

  @override
  String get statBest => 'சிறந்த நேரம்';

  @override
  String get statAverage => 'சராசரி';

  @override
  String get statNoHints => 'குறிப்பின்றித் தீர்த்தவை';

  @override
  String get statLevel => 'தற்போதைய நிலை';

  @override
  String get statTotal => 'மொத்த நேரம்';

  @override
  String get statHintsUsed => 'பயன்படுத்திய குறிப்புகள்';

  @override
  String get statFewestMoves => 'குறைந்த நகர்வுகள்';

  @override
  String get statAverageMoves => 'சராசரி நகர்வுகள்';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'புதிய சாதனை!';

  @override
  String get record => 'சாதனை';

  @override
  String get statsEmpty =>
      'இன்னும் தீர்த்த நிலைகள் இல்லை. முதல் நிலைக்குப் பிறகு உங்கள் புள்ளிவிவரம் இங்கே தெரியும்.';

  @override
  String get rule1 =>
      'ஒவ்வொரு கட்டத்திலும் ஒரு நட்சத்திரம் அல்லது நிலா வையுங்கள். ஒவ்வொரு தட்டலும் மாற்றும்: வெற்று → நட்சத்திரம் → நிலா → வெற்று.';

  @override
  String get rule2 =>
      'ஒரு வரிசையிலோ நெடுவரிசையிலோ அதிகபட்சம் இரண்டு ஒரே குறிகள் அருகருகே வரலாம்.';

  @override
  String get rule3 =>
      'ஒவ்வொரு வரிசையிலும் நெடுவரிசையிலும் 3 நட்சத்திரங்களும் 3 நிலவுகளும் உள்ளன.';

  @override
  String get rule4 =>
      '= ஆல் இணைந்த கட்டங்கள் ஒன்றாகவும், × ஆல் இணைந்தவை வேறாகவும் இருக்க வேண்டும்.';

  @override
  String get rule5 =>
      'ஒவ்வொரு புதிரையும் யூகிக்காமல் தர்க்கத்தால் மட்டுமே தீர்க்கலாம். சிக்கிக்கொண்டால் குறிப்பு அடுத்த படியையும் காரணத்தையும் காட்டும்.';

  @override
  String get hintThreeInARow =>
      'ஒரே மாதிரியான மூன்று குறிகள் அருகருகே வர முடியாது. குறிக்கப்பட்ட கட்டங்களில் ஒன்றை மாற்றுங்கள்.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'வரிசையில்',
      'other': 'நெடுவரிசையில்',
    });
    return 'ஒவ்வொரு வரிசையிலும் நெடுவரிசையிலும் 3 நட்சத்திரங்களும் 3 நிலவுகளும் இருக்க வேண்டும். குறிக்கப்பட்ட $_temp0 இந்தக் குறி அதிகமாக உள்ளது.';
  }

  @override
  String get hintSameBroken =>
      '= ஆல் இணைந்த கட்டங்களில் ஒரே குறி இருக்க வேண்டும்.';

  @override
  String get hintDifferentBroken =>
      '× ஆல் இணைந்த கட்டங்களில் வெவ்வேறு குறிகள் இருக்க வேண்டும்.';

  @override
  String get hintWrongCell =>
      'குறிக்கப்பட்ட கட்டம் தவறு. இப்போது எந்த விதியும் மீறப்படவில்லை, ஆனால் இந்தக் குறியுடன் புதிரைத் தீர்க்க முடியாது. கட்டத்தை அழியுங்கள்.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    return 'குறிக்கப்பட்ட கட்டத்தில் $_temp0 இருக்க வேண்டும்.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'நட்சத்திரங்கள்',
      'other': 'நிலவுகள்',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    return 'இரண்டு $_temp0 அருகருகே உள்ளன. மூன்று தொடர்ச்சியாக வர முடியாது, எனவே குறிக்கப்பட்ட கட்டத்தில் $_temp1 இருக்க வேண்டும்.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'நட்சத்திரங்களுக்கு',
      'other': 'நிலவுகளுக்கு',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    return 'இரண்டு $_temp0 இடையே ஒரே ஒரு வெற்றுக் கட்டம் உள்ளது. அங்கே $_temp1 வைத்தால் மூன்று தொடர்ச்சியாக வரும், எனவே குறிக்கப்பட்ட கட்டத்தில் $_temp2 இருக்க வேண்டும்.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    return '= என்றால் இரண்டு கட்டங்களும் ஒன்றே. அருகிலுள்ள கட்டத்தில் $_temp0 உள்ளது, எனவே குறிக்கப்பட்ட கட்டத்திலும் $_temp1 இருக்க வேண்டும்.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    return '× என்றால் இரண்டு கட்டங்களும் வேறுபட்டவை. அருகிலுள்ள கட்டத்தில் $_temp0 உள்ளது, எனவே குறிக்கப்பட்ட கட்டத்தில் $_temp1 இருக்க வேண்டும்.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'வரிசையில்',
      'other': 'நெடுவரிசையில்',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'நட்சத்திரங்கள்',
      'other': 'நிலவுகள்',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரங்கள்',
      'other': 'நிலவுகள்',
    });
    return 'இந்த $_temp0 ஏற்கனவே 3 $_temp1 உள்ளன. மீதமுள்ள கட்டங்களில் $_temp2 இருக்க வேண்டும்.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'வரிசையை',
      'other': 'நெடுவரிசையை',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'நட்சத்திரம்',
      'other': 'நிலா',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'வரிசையின்',
      'other': 'நெடுவரிசையின்',
    });
    return 'இந்த $_temp0 விதிப்படி நிரப்பும் ஒவ்வொரு வழியிலும் குறிக்கப்பட்ட கட்டத்தில் $_temp1 வருகிறது. $_temp2 வெற்றுக் கட்டங்களையும் குறிகளையும் சேர்த்து யோசியுங்கள்.';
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
