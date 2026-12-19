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
    return '$value (நிலை $level)';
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
  String get daily => 'தினசரி புதிர்';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'தினசரி புதிர் · $difficulty';
  }

  @override
  String get continueDaily => 'தினசரி புதிரைத் தொடர்';

  @override
  String todaysRanking(int rank) {
    return 'இன்றைய தரவரிசை · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'புதிய புதிர் $time இல்';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours மணி $minutes நிமி';
  }

  @override
  String get difficultyEasy => 'எளிது';

  @override
  String get difficultyMedium => 'நடுத்தரம்';

  @override
  String get difficultyHard => 'கடினம்';

  @override
  String get dailyLabel => 'தினசரி';

  @override
  String get dailyStartBody =>
      'உங்கள் முதல் முயற்சி மட்டுமே கணக்கில் கொள்ளப்படும். புதிரை விட்டு விலகி இருக்கும்போது கடிகாரம் நின்றுவிடும்.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'இந்தப் புதிரில் உதவிகள்: குறிப்பு ×$hints, திரும்பப் பெறு ×$undos. பிழையின்றி இல்லை.';
  }

  @override
  String get dailyStart => 'தொடங்கு';

  @override
  String get dailyOfflineTitle => 'இணையம் இல்லை';

  @override
  String get dailyOfflineBody =>
      'தினசரி புதிருக்கு இணைய இணைப்பு தேவை. இணையத்தில் இணைந்ததும் மீண்டும் முயலவும்.';

  @override
  String get dailyNotReady =>
      'இன்றைய புதிர் இன்னும் தயாராகவில்லை. சிறிது நேரம் கழித்து மீண்டும் முயலவும்.';

  @override
  String get dailyClosed =>
      'இந்த நாளின் புதிர் மூடப்பட்டது. அடுத்தது 00:00 UTC இல் தொடங்கும்.';

  @override
  String get dailyFailed =>
      'ஏதோ தவறு நடந்தது. சிறிது நேரம் கழித்து மீண்டும் முயலவும்.';

  @override
  String get dailyHelperUsedUp =>
      'இன்றைய புதிருக்கு இந்த உதவி தீர்ந்துவிட்டது.';

  @override
  String get profileNameTitle => 'சுயவிவரப் பெயர்';

  @override
  String profileNameBody(int min, int max) {
    return 'தரவரிசைப் பட்டியலில் மற்றவர்கள் இந்தப் பெயரைப் பார்ப்பார்கள். $min–$max எழுத்துகள் அல்லது எண்கள், சொற்களுக்கு இடையே ஒற்றை இடைவெளி.';
  }

  @override
  String get profileNameHint => 'உங்கள் பெயர்';

  @override
  String get profileNameInvalid => 'இந்தப் பெயர் விதிகளுக்குப் பொருந்தவில்லை.';

  @override
  String get save => 'சேமி';

  @override
  String get dailySending => 'உங்கள் முடிவு அனுப்பப்படுகிறது…';

  @override
  String get dailySendFailed =>
      'உங்கள் முடிவை அனுப்ப முடியவில்லை. இணையத்தில் இணைந்ததும் அனுப்பப்படும்.';

  @override
  String get retry => 'மீண்டும் முயல்';

  @override
  String dailyYourRank(int rank, int players) {
    return 'உங்கள் இடம்: $players இல் $rank';
  }

  @override
  String get leaderboard => 'தரவரிசைப் பட்டியல்';

  @override
  String get leaderboardToday => 'இன்று';

  @override
  String get leaderboardYesterday => 'நேற்று';

  @override
  String get leaderboardNote => 'நாள் 00:00 UTC இல் மாறும்';

  @override
  String get leaderboardEmpty => 'இதுவரை யாரும் தீர்க்கவில்லை.';

  @override
  String get leaderboardNotPlayed =>
      'இந்த நாளின் புதிரை நீங்கள் தீர்க்கவில்லை.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'முதல் 3 பேருக்குப் பரிசுகள்: $first / $second / $third நட்சத்திரத் தூசி';
  }

  @override
  String get streakTitle => 'தினசரி தொடர்';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n நாட்கள்',
      one: '1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'உறைவுகள்: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'உங்கள் தொடரை வளர்க்க ஒவ்வொரு நாளும் தினசரி புதிரைத் தீர்க்கவும். உறைவு தவறிய ஒரு நாளைக் காக்கும், ஆனால் தொடரில் சேராது. ஒவ்வொரு $week நாட்களுக்கும் +$bonus நட்சத்திரத் தூசி கிடைக்கும்.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ஒரு உறைவைப் பெற இன்னும் $solves தினசரி புதிர்களைத் தீர்க்கவும்.';
  }

  @override
  String get streakFreezeFull =>
      'உங்கள் உறைவுகள் நிறைந்துள்ளன. ஒன்றைப் பயன்படுத்தியதும் புதியது சேரத் தொடங்கும்.';

  @override
  String get prizeTitle => 'வாழ்த்துகள்!';

  @override
  String prizeBody(int rank, int dust) {
    return 'நேற்றைய தினசரி புதிரில் நீங்கள் #$rank இடம் பெற்றீர்கள்! +$dust நட்சத்திரத் தூசி';
  }

  @override
  String get freezeName => 'தொடர் உறைவு';

  @override
  String freezeInfo(int max) {
    return 'ஒரு நாளைத் தவறவிட்டால் உங்கள் தினசரி தொடரைக் காக்கும். அதிகபட்சம் $max வைத்திருக்கலாம்.';
  }

  @override
  String get freezeBuy => 'வாங்கு';

  @override
  String freezeConfirm(int price) {
    return '$price நட்சத்திரத் தூசிக்கு 1 தொடர் உறைவை வாங்கவா?';
  }

  @override
  String get freezeBought => 'தொடர் உறைவு வாங்கப்பட்டது.';

  @override
  String get profileName => 'சுயவிவரப் பெயர்';

  @override
  String get change => 'மாற்று';

  @override
  String freezeFull(int max) {
    return 'அதிகபட்சம் $max உறைவுகளை வைத்திருக்கலாம்.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'இணை';

  @override
  String get linkedGooglePlay => 'இணைக்கப்பட்டது';

  @override
  String get linkedGooglePlayDone =>
      'உங்கள் சுயவிவரம் Google Play உடன் இணைக்கப்பட்டது. புதிய தொலைபேசியிலும் இணைத்தால் உங்கள் பெயர், தொடர், முன்னேற்றம் கூடவே வரும்.';

  @override
  String get linkedGooglePlaySwitched =>
      'இந்த Google Play கணக்கின் சுயவிவரத்திற்கு மாற்றப்பட்டது.';

  @override
  String get linkFailed =>
      'Google Play உடன் இணைக்க முடியவில்லை. மீண்டும் முயலவும்.';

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
  String get unlinkTitle => 'Google Play இணைப்பை நீக்கவா?';

  @override
  String get unlinkBody =>
      'உங்கள் முன்னேற்றம் இந்தத் தொலைபேசியில் இருக்கும்; கிளவுட் சேமிப்பு, பெயர், தொடர் Google Play கணக்கில் இருக்கும். கணக்கை மாற்ற, முதலில் Play Games செயலியில் கணக்கை மாற்றி, பின் இங்கே மீண்டும் இணை என்பதைத் தட்டவும்.';

  @override
  String get unlink => 'இணைப்பை நீக்கு';

  @override
  String get unlinkDone => 'Google Play இணைப்பு நீக்கப்பட்டது.';

  @override
  String get adFreeActive => 'விளம்பரமில்லை';

  @override
  String get redeemCode => 'குறியீட்டைப் பயன்படுத்து';

  @override
  String get redeemCodeBody =>
      'உங்களுக்குக் கிடைத்த குறியீட்டை உள்ளிடவும். ஒவ்வொரு குறியீடும் ஒரு கணக்கில் ஒருமுறை மட்டுமே வேலை செய்யும்.';

  @override
  String get redeem => 'பயன்படுத்து';

  @override
  String get codeInvalid =>
      'இந்தக் குறியீடு செல்லாது. எழுத்துகளைச் சரிபார்க்கவும்.';

  @override
  String get codeAlreadyUsed =>
      'இந்தக் குறியீட்டை ஏற்கெனவே பயன்படுத்திவிட்டீர்கள்.';

  @override
  String get codeUsedUp =>
      'இந்தக் குறியீடு முழுவதும் பயன்படுத்தப்பட்டுவிட்டது.';

  @override
  String get codeExpired => 'இந்தக் குறியீட்டின் காலம் முடிந்துவிட்டது.';

  @override
  String get codeOffline => 'குறியீட்டைப் பயன்படுத்த இணைய இணைப்பு தேவை.';

  @override
  String get codeRedeemed => 'குறியீடு பயன்படுத்தப்பட்டது';

  @override
  String codeRewardDust(int dust) {
    return '+$dust நட்சத்திரத் தூசி';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'விளம்பரங்கள் நீக்கப்பட்டன';

  @override
  String codeRewardItem(String name) {
    return 'புதியது: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'இந்தக் குறியீடு தருவது அனைத்தும் ஏற்கெனவே உங்களிடம் உள்ளது.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ஐ இணைத்தால் (அமைப்புகள்) விளம்பரமில்லா விளையாட்டு புதிய தொலைபேசிக்கும் வரும்.';

  @override
  String get shopDust => 'தூசி';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString நட்சத்திரத் தூசி';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% கூடுதல்';
  }

  @override
  String get removeAds => 'விளம்பரங்களை நீக்கு';

  @override
  String get removeAdsBody =>
      'நிலைகளுக்கு இடையே இனி விளம்பரங்கள் இல்லை. உங்கள் Google கணக்குடன் இருக்கும், புதிய தொலைபேசியிலும்.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString நட்சத்திரத் தூசி சேர்க்கப்பட்டது.';
  }

  @override
  String get storePending =>
      'கட்டணம் நிலுவையில் உள்ளது. முடிந்ததும் சேர்க்கப்படும்.';

  @override
  String get storeFailed => 'வாங்குதல் நடைபெறவில்லை. மீண்டும் முயலவும்.';

  @override
  String get storeUnavailable =>
      'இப்போது வாங்க முடியாது. Google Play Store நிறுவப்பட்டு புதுப்பிக்கப்பட்டுள்ளதா எனப் பார்க்கவும்.';

  @override
  String get dailyReminder => 'தினசரி நினைவூட்டல்';

  @override
  String get reminderTitle => 'புதிய தினசரி புதிர் தயார்';

  @override
  String get reminderBody => 'இன்றைய புதிர் உங்களுக்காகக் காத்திருக்கிறது.';

  @override
  String reminderBodyStreak(int count) {
    return 'உங்கள் $count நாள் தொடரைத் தொடருங்கள்!';
  }

  @override
  String get reminderAskTitle => 'நாளை நினைவூட்டவா?';

  @override
  String get reminderAskBody =>
      'அடுத்த தினசரி புதிர் தயாரானதும் அறிவிப்பு அனுப்பலாம். அமைப்புகளில் எப்போது வேண்டுமானாலும் அணைக்கலாம்.';

  @override
  String get reminderAskYes => 'ஆம், நினைவூட்டு';

  @override
  String get reminderAskNo => 'இப்போது வேண்டாம்';

  @override
  String get reminderDenied =>
      'இந்தச் செயலிக்கான அறிவிப்புகள் அணைக்கப்பட்டுள்ளன. தொலைபேசியின் அமைப்புகளில் அனுமதிக்கலாம்.';

  @override
  String get cloudSaveTitle => 'கிளவுட் சேமிப்பு கண்டறியப்பட்டது';

  @override
  String get cloudSaveBody =>
      'இந்த Google Play கணக்கில் வேறு முன்னேற்றம் சேமிக்கப்பட்டுள்ளது. எதை வைத்திருக்க விரும்புகிறீர்கள்? மற்றது மாற்றப்படும்.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'கிளவுட்: நிலை $level · $dust நட்சத்திரத் தூசி';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'இந்தத் தொலைபேசி: நிலை $level · $dust நட்சத்திரத் தூசி';
  }

  @override
  String get cloudSaveUseCloud => 'கிளவுட்';

  @override
  String get cloudSaveUsePhone => 'இந்தத் தொலைபேசி';

  @override
  String cloudSaveRestored(int level) {
    return 'கிளவுட் சேமிப்பு ஏற்றப்பட்டது: நிலை $level.';
  }

  @override
  String get deleteAccount => 'என் கணக்கை நீக்கு';

  @override
  String get deleteAccountTitle => 'உங்கள் கணக்கை நீக்கவா?';

  @override
  String get deleteAccountBody =>
      'உங்கள் சுயவிவரப் பெயர், தொடர், கிளவுட் சேமிப்பு, தரவரிசை வரிசைகள் நீக்கப்படும். நிலை முன்னேற்றமும் நட்சத்திரத் தூசியும் இந்தத் தொலைபேசியில் இருக்கும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get deleteAccountDone => 'உங்கள் கணக்கு நீக்கப்பட்டது.';

  @override
  String get delete => 'நீக்கு';

  @override
  String dailyServerError(String code) {
    return 'சர்வரில் ஏதோ தவறு நடந்தது ($code). சிறிது நேரம் கழித்து மீண்டும் முயலவும்.';
  }
}
