// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get subtitle => 'ನಕ್ಷತ್ರಗಳು ಮತ್ತು ಚಂದ್ರರ ತರ್ಕದ ಒಗಟು';

  @override
  String get play => 'ಆಡಿ';

  @override
  String get continueGame => 'ಮುಂದುವರಿಸಿ';

  @override
  String get howToPlay => 'ಆಡುವುದು ಹೇಗೆ';

  @override
  String get ok => 'ಸರಿ';

  @override
  String get back => 'ಹಿಂದೆ';

  @override
  String level(int n) {
    return 'ಹಂತ $n';
  }

  @override
  String playLevel(int n) {
    return 'ಆಡಿ · ಹಂತ $n';
  }

  @override
  String continueLevel(int n) {
    return 'ಮುಂದುವರಿಸಿ · ಹಂತ $n';
  }

  @override
  String get levels => 'ಹಂತಗಳು';

  @override
  String get levelNotSolved => 'ಇನ್ನೂ ಬಿಡಿಸಿಲ್ಲ';

  @override
  String get levelNoRecord =>
      'ಈ ಹಂತಕ್ಕೆ ಇನ್ನೂ ದಾಖಲೆ ಇಲ್ಲ. ಮತ್ತೆ ಬಿಡಿಸಿದರೆ ಇಲ್ಲಿ ಕಾಣುತ್ತದೆ.';

  @override
  String get recordTime => 'ಅತ್ಯುತ್ತಮ ಸಮಯ';

  @override
  String get recordMoves => 'ಕಡಿಮೆ ನಡೆಗಳು';

  @override
  String get recordNoHints => 'ಸುಳಿವು ಇಲ್ಲದೆ';

  @override
  String get yes => 'ಹೌದು';

  @override
  String get no => 'ಇಲ್ಲ';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get abandonTitle => 'ಅಪೂರ್ಣ ಹಂತ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'ಹಂತ $unfinished ಪೂರ್ಣವಾಗಿಲ್ಲ. ಅದನ್ನು ಬಿಟ್ಟು ಹಂತ $next ತೆರೆಯಬೇಕೇ? ಅಪೂರ್ಣ ಹಂತದ ಪ್ರಗತಿ ಅಳಿಸಿಹೋಗುತ್ತದೆ.';
  }

  @override
  String get challenge => 'ಸವಾಲು ✦';

  @override
  String get challengeBody =>
      'ಈ ಹಂತಕ್ಕೆ ಸ್ವಲ್ಪ ಹೆಚ್ಚು ಯೋಚನೆ ಬೇಕು: ಇಡೀ ಸಾಲು ಅಥವಾ ಕಾಲಂ ಅನ್ನು ಒಮ್ಮೆಲೇ ನೋಡಬೇಕಾಗಬಹುದು.';

  @override
  String get time => 'ಸಮಯ';

  @override
  String get moves => 'ನಡೆಗಳು';

  @override
  String get levelLabel => 'ಹಂತ';

  @override
  String get hints => 'ಸುಳಿವುಗಳು';

  @override
  String get winTitle => 'ಒಗಟು ಬಿಡಿಸಲಾಯಿತು';

  @override
  String get nextLevel => 'ಮುಂದಿನ ಹಂತ';

  @override
  String get mainMenu => 'ಮುಖ್ಯ ಮೆನು';

  @override
  String get hint => 'ಸುಳಿವು';

  @override
  String get hintTitle => 'ಸುಳಿವು';

  @override
  String get hintMistakeTitle => 'ಒಂದು ತಪ್ಪಿದೆ';

  @override
  String get applyHint => 'ಇಡಿ';

  @override
  String get clearCell => 'ಅಳಿಸಿ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get undo => 'ಹಿಂಪಡೆಯಿರಿ';

  @override
  String get restart => 'ಮತ್ತೆ ಆರಂಭಿಸಿ';

  @override
  String get rewind => 'ತಪ್ಪಿಲ್ಲದ';

  @override
  String get dust => 'ನಕ್ಷತ್ರ ಧೂಳು';

  @override
  String get token => 'ಟೋಕನ್';

  @override
  String get free => 'ಉಚಿತ';

  @override
  String get shop => 'ಅಂಗಡಿ';

  @override
  String get shopThemes => 'ಥೀಮ್‌ಗಳು';

  @override
  String get shopStars => 'ನಕ್ಷತ್ರಗಳು';

  @override
  String get shopMoons => 'ಚಂದ್ರರು';

  @override
  String get shopColors => 'ಬಣ್ಣಗಳು';

  @override
  String get helpers => 'ಸಹಾಯಕರು';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ಸುಳಿವು',
      'undo': 'ಹಿಂಪಡೆಯಿರಿ',
      'other': 'ತಪ್ಪಿಲ್ಲದ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ಮುಂದಿನ ಹೆಜ್ಜೆ ಮತ್ತು ಅದರ ಕಾರಣ ತೋರಿಸುತ್ತದೆ; ಹಲಗೆಯಲ್ಲಿ ತಪ್ಪಿದ್ದರೆ ಮೊದಲು ಅದನ್ನು.',
      'undo': 'ನಿಮ್ಮ ಕೊನೆಯ ನಡೆಯನ್ನು ಹಿಂಪಡೆಯುತ್ತದೆ.',
      'other': 'ಹಲಗೆಯನ್ನು ಕೊನೆಯ ಬಾರಿ ಸಂಪೂರ್ಣ ಸರಿಯಿದ್ದ ಸ್ಥಿತಿಗೆ ತಂದು, ನಂತರದ ನಡೆಗಳನ್ನು ಹಿಂಪಡೆಯುತ್ತದೆ.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'ನಿಮ್ಮ ಬಳಿ: $n';
  }

  @override
  String get all => 'ಎಲ್ಲಾ';

  @override
  String get confirmPurchase => 'ಖರೀದಿ';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'ಖರೀದಿಸಿ · $count × $name · ಧೂಳು: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name ನಕ್ಷತ್ರ ಧೂಳು $priceಕ್ಕೆ. ಖಚಿತಪಡಿಸಬೇಕೇ?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'ಸೇರಿಸಲಾಗಿದೆ: $count × $name.';
  }

  @override
  String get colorFor => 'ಬಣ್ಣ:';

  @override
  String get forStars => 'ನಕ್ಷತ್ರಗಳು';

  @override
  String get forMoons => 'ಚಂದ್ರರು';

  @override
  String get usedOnStars => 'ನಕ್ಷತ್ರಗಳಲ್ಲಿ';

  @override
  String get usedOnMoons => 'ಚಂದ್ರರಲ್ಲಿ';

  @override
  String usedOn(String where) {
    return '$where ಬಳಕೆಯಲ್ಲಿದೆ';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'ಚಂದ್ರರಲ್ಲಿ',
      'other': 'ನಕ್ಷತ್ರಗಳಲ್ಲಿ',
    });
    return 'ಈ ಬಣ್ಣ $_temp0 ಬಳಕೆಯಲ್ಲಿದೆ. ನಕ್ಷತ್ರಗಳು ಮತ್ತು ಚಂದ್ರರು ಒಂದೇ ಬಣ್ಣದಲ್ಲಿರಲು ಸಾಧ್ಯವಿಲ್ಲ.';
  }

  @override
  String get inventory => 'ಸಂಗ್ರಹ';

  @override
  String get inUse => 'ಬಳಕೆಯಲ್ಲಿದೆ';

  @override
  String get owned => 'ನಿಮ್ಮದು';

  @override
  String get use => 'ಬಳಸಿ';

  @override
  String buyFor(int price) {
    return 'ಖರೀದಿಸಿ · ನಕ್ಷತ್ರ ಧೂಳು: $price';
  }

  @override
  String get bought => 'ಖರೀದಿಸಲಾಗಿದೆ, ಬಳಕೆಯಲ್ಲಿದೆ.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'ನೋಟ: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'ರಾತ್ರಿ',
      'sunset': 'ಸೂರ್ಯಾಸ್ತ',
      'ocean': 'ಮಹಾಸಾಗರ',
      'forest': 'ಕಾಡು',
      'lavender': 'ಲ್ಯಾವೆಂಡರ್',
      'aurora': 'ಧ್ರುವ ಪ್ರಭೆ',
      'desert': 'ಮರುಭೂಮಿ',
      'glacier': 'ಹಿಮನದಿ',
      'nebula': 'ಕ್ಷೀರಪಥ',
      'coral': 'ಹವಳದ ದಿಬ್ಬ',
      'midnight': 'ಮಧ್ಯರಾತ್ರಿ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'ಸೂರ್ಯ',
      'nova': 'ಮಿಂಚು',
      'polar': 'ಧ್ರುವ ನಕ್ಷತ್ರ',
      'vega': 'ಅಭಿಜಿತ್',
      'halo': 'ಪ್ರಭಾವಲಯ',
      'aurora': 'ಉಷೆ',
      'comet': 'ಧೂಮಕೇತು',
      'zenith': 'ಶಿರೋಬಿಂದು',
      'ember': 'ಕೆಂಡ',
      'astra': 'ಅಸ್ತ್ರ',
      'lyra': 'ವೀಣೆ',
      'sirius': 'ವ್ಯಾಧ',
      'dawn': 'ಮುಂಜಾನೆ',
      'pulse': 'ನಾಡಿ',
      'prism': 'ಪಟ್ಟಕ',
      'cosmos': 'ವಿಶ್ವ',
      'flare': 'ಜ್ವಾಲೆ',
      'arctic': 'ಹಿಮ',
      'lotus': 'ಕಮಲ',
      'ion': 'ಅಯಾನು',
      'crown': 'ಕಿರೀಟ',
      'echo': 'ಪ್ರತಿಧ್ವನಿ',
      'orbit': 'ಕಕ್ಷೆ',
      'radiant': 'ತೇಜಸ್ಸು',
      'solstice': 'ಅಯನಾಂತ',
      'mirage': 'ಮರೀಚಿಕೆ',
      'nebula': 'ನೀಹಾರಿಕೆ',
      'photon': 'ಫೋಟಾನ್',
      'celeste': 'ಆಕಾಶ',
      'equinox': 'ವಿಷುವತ್',
      'lumen': 'ಬೆಳಕು',
      'quasar': 'ಕ್ವೇಸಾರ್',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'ಅರ್ಧಚಂದ್ರ',
      'dusk': 'ಸಂಜೆಗತ್ತಲು',
      'eclipse': 'ಚಂದ್ರಗ್ರಹಣ',
      'tide': 'ಉಬ್ಬರ',
      'selene': 'ಹುಣ್ಣಿಮೆ',
      'noctis': 'ಕತ್ತಲು',
      'crescent': 'ಕುಳಿ',
      'velvet': 'ಮಖಮಲ್',
      'indigo': 'ರಾತ್ರಿ ನೀಲಿ',
      'twilight': 'ಸಂಜೆ',
      'dream': 'ಕನಸು',
      'misty': 'ಮಂಜು',
      'opal': 'ಓಪಲ್',
      'bluehour': 'ನೀಲಿ ಹೊತ್ತು',
      'iris': 'ಐರಿಸ್',
      'astral': 'ನಕ್ಷತ್ರ ರಾತ್ರಿ',
      'rosemoon': 'ಗುಲಾಬಿ ಚಂದ್ರ',
      'coral': 'ಹವಳ',
      'blush': 'ಕೆಂಪು',
      'amethyst': 'ನೇರಳೆ ಮಣಿ',
      'lavender': 'ಅಮೃತಶಿಲೆ',
      'marine': 'ಸಮುದ್ರ',
      'lagoon': 'ಕೊಲ್ಲಿ',
      'mint': 'ತಂಗಾಳಿ',
      'jade': 'ಪಚ್ಚೆ',
      'pearl': 'ಮುತ್ತು',
      'frost': 'ಇಬ್ಬನಿ',
      'silver': 'ಬೆಳ್ಳಿ',
      'cloud': 'ಹತ್ತಿ',
      'moonstone': 'ಚಂದ್ರಕಾಂತ',
      'horizon': 'ದಿಗಂತ',
      'aether': 'ಈಥರ್',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'ಚಿನ್ನ',
      'cb692f6': 'ನೇರಳೆ',
      'cfde047': 'ನಿಂಬೆ',
      'cfbbf24': 'ಸೂರ್ಯಕಾಂತಿ',
      'cf59e0b': 'ಅಂಬರ್',
      'cd97706': 'ಜೇನು',
      'cfdba74': 'ಪೀಚ್',
      'cfb923c': 'ಕಿತ್ತಳೆ ಹಣ್ಣು',
      'cf97316': 'ಕಿತ್ತಳೆ',
      'cff8a5b': 'ಸಾಲ್ಮನ್',
      'cfb7185': 'ಗುಲಾಬಿ',
      'cfda4af': 'ತಿಳಿ ಗುಲಾಬಿ',
      'cf472b6': 'ಪಿಂಕ್',
      'cf0abfc': 'ಆರ್ಕಿಡ್',
      'ce879f9': 'ಫ್ಯೂಷಿಯಾ',
      'cd8b4fe': 'ಲೈಲಾಕ್',
      'cc084fc': 'ನೇರಳೆ ರತ್ನ',
      'ca78bfa': 'ವಯೊಲೆಟ್',
      'c8b5cf6': 'ದ್ರಾಕ್ಷಿ',
      'ca5b4fc': 'ಮೋಡ',
      'c818cf8': 'ನಿತ್ಯಪುಷ್ಪ',
      'c7c83fd': 'ಐರಿಸ್',
      'c6366f1': 'ಇಂಡಿಗೋ',
      'c93c5fd': 'ಹಿಮ ನೀಲಿ',
      'c60a5fa': 'ಆಕಾಶ ನೀಲಿ',
      'c38bdf8': 'ಸಮುದ್ರ ನೀಲಿ',
      'c0ea5e9': 'ನೀಲಮಣಿ',
      'c67e8f9': 'ಅಕ್ವಾಮರೀನ್',
      'c22d3ee': 'ವೈಡೂರ್ಯ',
      'c5eead4': 'ನೀರು ಹಸಿರು',
      'c2dd4bf': 'ಕಾಯಲ್',
      'c14b8a6': 'ನೀಲಿ ಹಸಿರು',
      'c6ee7b7': 'ಪುದೀನ',
      'c86efac': 'ಮೊಳಕೆ',
      'ca3e635': 'ಲೈಮ್',
      'cbef264': 'ಪಿಸ್ತಾ',
      'cd9f99d': 'ಚಹಾ ಹಸಿರು',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ನಕ್ಷತ್ರ ಧೂಳು · ಜಾಹೀರಾತು ನೋಡಿ';

  @override
  String dustAdOffer(int dust) {
    return 'ಜಾಹೀರಾತು ನೋಡಿ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'ನಿಮಗೆ ನಕ್ಷತ್ರ ಧೂಳು ಸಿಕ್ಕಿದೆ: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'ಬಹುಮಾನ ದ್ವಿಗುಣ: ನಕ್ಷತ್ರ ಧೂಳು +$dust.';
  }

  @override
  String get adUnavailable =>
      'ಈಗ ಜಾಹೀರಾತು ಲೋಡ್ ಆಗಲಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get privacyOptions => 'ಗೌಪ್ಯತೆ ಆಯ್ಕೆಗಳು';

  @override
  String get notEnoughDust =>
      'ಸಾಕಷ್ಟು ನಕ್ಷತ್ರ ಧೂಳು ಇಲ್ಲ. ಇನ್ನಷ್ಟು ಪಡೆಯಲು ಹಂತಗಳನ್ನು ಬಿಡಿಸಿ.';

  @override
  String get noMistakes => 'ತಪ್ಪುಗಳಿಲ್ಲ, ನಿಮ್ಮ ಹಲಗೆ ಸರಿಯಾದ ದಾರಿಯಲ್ಲಿದೆ.';

  @override
  String get alreadyChecked =>
      'ಈ ಹಲಗೆಯನ್ನು ನೀವು ಈಗಾಗಲೇ ಪರಿಶೀಲಿಸಿದ್ದೀರಿ. ಮೊದಲು ಹೊಸ ನಡೆ ಮಾಡಿ.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'ನಕ್ಷತ್ರ ಧೂಳು: $dust · ಸುಳಿವು: $hintTokens · ಹಿಂಪಡೆ: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ಸುಳಿವು +$hints, ಹಿಂಪಡೆ +$undos';
  }

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get sfxVolume => 'ಧ್ವನಿ ಪರಿಣಾಮಗಳು';

  @override
  String get darkTheme => 'ಡಾರ್ಕ್ ಥೀಮ್';

  @override
  String get vibration => 'ಕಂಪನ';

  @override
  String get language => 'ಭಾಷೆ';

  @override
  String get languageSoon => 'ಶೀಘ್ರದಲ್ಲೇ';

  @override
  String get backToMenu => 'ಮುಖ್ಯ ಮೆನುಗೆ ಹಿಂತಿರುಗಿ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · ಆವೃತ್ತಿ $version';
  }

  @override
  String get tutorial => 'ಟ್ಯುಟೋರಿಯಲ್';

  @override
  String get openTutorial => 'ಟ್ಯುಟೋರಿಯಲ್ ತೆರೆಯಿರಿ';

  @override
  String get skip => 'ಬಿಟ್ಟುಬಿಡಿ';

  @override
  String get start => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get tutorialWrong => 'ಇನ್ನೂ ಅಲ್ಲ, ಮತ್ತೊಮ್ಮೆ ಟ್ಯಾಪ್ ಮಾಡಿ.';

  @override
  String get tutorialWell => 'ಅದ್ಭುತ!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ಟ್ಯಾಪ್ ಮಾಡಿ ಇಡಿ',
      'pair': 'ಪಕ್ಕಪಕ್ಕ ಗರಿಷ್ಠ ಎರಡು',
      'lineFull': 'ಅರ್ಧ ನಕ್ಷತ್ರ, ಅರ್ಧ ಚಂದ್ರ',
      'constraint': '= ಮತ್ತು × ಚಿಹ್ನೆಗಳು',
      'other': 'ನೀವು ಸಿದ್ಧ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'ಚೌಕವನ್ನು ಪ್ರತಿ ಬಾರಿ ಟ್ಯಾಪ್ ಮಾಡಿದಾಗ ಅದು ಬದಲಾಗುತ್ತದೆ: ಖಾಲಿ → ನಕ್ಷತ್ರ → ಚಂದ್ರ. ಹೊಳೆಯುವ ಚೌಕದಲ್ಲಿ ನಕ್ಷತ್ರ ಇಡಿ.',
      'pair': 'ಸಾಲಿನಲ್ಲಿ ಅಥವಾ ಕಾಲಂನಲ್ಲಿ ಒಂದೇ ರೀತಿಯ ಮೂರು ಚಿಹ್ನೆಗಳು ಪಕ್ಕಪಕ್ಕ ಇರಬಾರದು. ಸಿಲುಕಿದರೆ ಸುಳಿವು ಸಹಾಯ ಮಾಡುತ್ತದೆ: ಕೆಳಗಿನ ಸುಳಿವು ಬಟನ್ ಒತ್ತಿ.',
      'lineFull': 'ಪ್ರತಿ ಸಾಲು ಮತ್ತು ಕಾಲಂನಲ್ಲಿ 3 ನಕ್ಷತ್ರ ಮತ್ತು 3 ಚಂದ್ರರಿದ್ದಾರೆ. ಈ ಸಾಲಿನಲ್ಲಿ ತಪ್ಪಾಗಿ ನಾಲ್ಕನೇ ಚಂದ್ರನನ್ನು ಇಡಲಾಗಿದೆ. ಹಿಂಪಡೆಯಿರಿ ನಿಮ್ಮ ಕೊನೆಯ ನಡೆಯನ್ನು ಹಿಂಪಡೆಯುತ್ತದೆ: ಹಿಂಪಡೆಯಿರಿ ಬಟನ್ ಒತ್ತಿ.',
      'constraint': '= ನಿಂದ ಜೋಡಿಸಿದ ಚೌಕಗಳು ಒಂದೇ, × ನಿಂದ ಜೋಡಿಸಿದವು ಬೇರೆ. ನಿಮ್ಮ ಕೊನೆಯ ಎರಡು ನಡೆಗಳಲ್ಲಿ ತಪ್ಪಿದೆ. ತಪ್ಪಿಲ್ಲದ ಹಲಗೆಯನ್ನು ಕೊನೆಯ ಬಾರಿ ಸಂಪೂರ್ಣ ಸರಿಯಿದ್ದ ಸ್ಥಿತಿಗೆ ತರುತ್ತದೆ: ತಪ್ಪಿಲ್ಲದ ಬಟನ್ ಒತ್ತಿ.',
      'other': 'ಪ್ರತಿ ಒಗಟು ಊಹೆ ಇಲ್ಲದೆ ಕೇವಲ ತರ್ಕದಿಂದ ಬಿಡಿಸಬಹುದು. ಸುಳಿವು, ಹಿಂಪಡೆಯಿರಿ ಮತ್ತು ತಪ್ಪಿಲ್ಲದ ಪ್ರತಿ ಹಂತದಲ್ಲೂ ನಿಮ್ಮೊಂದಿಗಿವೆ. ಆನಂದಿಸಿ!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ಸುಳಿವು ಮುಂದಿನ ಹೆಜ್ಜೆ ಮತ್ತು ಕಾರಣ ತೋರಿಸುತ್ತದೆ: ಗುರುತಿಸಿದ ಎರಡು ಚಂದ್ರರ ಪಕ್ಕ ಮೂರನೇ ಚಂದ್ರ ಬರುವಂತಿಲ್ಲ. ಹೊಳೆಯುವ ಚೌಕದಲ್ಲಿ ನಕ್ಷತ್ರ ಇಡಿ.',
      'lineFull': 'ಚಂದ್ರನನ್ನು ಹಿಂಪಡೆಯಲಾಗಿದೆ. ಈ ಸಾಲಿನಲ್ಲಿ ಈಗಾಗಲೇ 3 ಚಂದ್ರರಿದ್ದಾರೆ; ಕೊನೆಯ ಚೌಕದಲ್ಲಿ ಏನು ಬರಬೇಕು?',
      'constraint': 'ತಪ್ಪು ನಡೆಗಳನ್ನು ಹಿಂಪಡೆಯಲಾಗಿದೆ. ಪಕ್ಕದ ಚೌಕ ಚಂದ್ರ, ನಡುವೆ = ಇದೆ; ಹೊಳೆಯುವ ಚೌಕದಲ್ಲಿ ಏನು ಬರಬೇಕು?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'ಸಹಾಯಕರು ಮತ್ತು ಬಹುಮಾನಗಳು';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'ಪ್ರತಿ ಹಂತದಲ್ಲಿ ಉಚಿತ: ಸುಳಿವು $hints, ಹಿಂಪಡೆ $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'ಪ್ರತಿ $every ಹಂತಗಳಿಗೆ ಮೊದಲ ಬಾರಿ ಬಿಡಿಸಿದಾಗ ಸುಳಿವು +$hints ಮತ್ತು ಹಿಂಪಡೆ +$undos ಸಿಗುತ್ತವೆ.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'ಉಚಿತ ಬಳಕೆ ಮತ್ತು ಟೋಕನ್‌ಗಳು ಮುಗಿದರೆ ಸಹಾಯಕರಿಗೆ ನಕ್ಷತ್ರ ಧೂಳು ಬೇಕು: ಸುಳಿವು $hint, ಹಿಂಪಡೆ $undo, ತಪ್ಪಿಲ್ಲದ $rewind. ಅಂಗಡಿಯ ಸಹಾಯಕರು ಟ್ಯಾಬ್‌ನಲ್ಲಿ ಮುಂಚಿತವಾಗಿಯೂ ಖರೀದಿಸಬಹುದು.';
  }

  @override
  String get helperRuleCheck =>
      'ತಪ್ಪಿಲ್ಲದ ಒಂದೇ ಹಲಗೆಯನ್ನು ಎರಡು ಬಾರಿ ಪರಿಶೀಲಿಸುವುದಿಲ್ಲ; ಮತ್ತೆ ಬಳಸುವ ಮೊದಲು ಹೊಸ ನಡೆ ಮಾಡಿ.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'ಹೊಸ ಹಂತವನ್ನು ಮೊದಲ ಬಾರಿ ಬಿಡಿಸಿದರೆ ನಕ್ಷತ್ರ ಧೂಳು: $reward, ಸುಳಿವು ಇಲ್ಲದೆ ಬಿಡಿಸಿದರೆ ಇನ್ನೂ +$bonus. ಸವಾಲು ಹಂತಗಳಲ್ಲಿ ಬಹುಮಾನ $multiplier ಪಟ್ಟು.';
  }

  @override
  String get statsTitle => 'ಅಂಕಿಅಂಶಗಳು';

  @override
  String get statSolved => 'ಬಿಡಿಸಿದವು';

  @override
  String get statBest => 'ಅತ್ಯುತ್ತಮ ಸಮಯ';

  @override
  String get statAverage => 'ಸರಾಸರಿ';

  @override
  String get statNoHints => 'ಸುಳಿವು ಇಲ್ಲದೆ ಬಿಡಿಸಿದವು';

  @override
  String get statLevel => 'ಈಗಿನ ಹಂತ';

  @override
  String get statTotal => 'ಒಟ್ಟು ಸಮಯ';

  @override
  String get statHintsUsed => 'ಬಳಸಿದ ಸುಳಿವುಗಳು';

  @override
  String get statFewestMoves => 'ಕಡಿಮೆ ನಡೆಗಳು';

  @override
  String get statAverageMoves => 'ಸರಾಸರಿ ನಡೆಗಳು';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'ಹೊಸ ದಾಖಲೆ!';

  @override
  String get record => 'ದಾಖಲೆ';

  @override
  String get statsEmpty =>
      'ಇನ್ನೂ ಯಾವುದೇ ಹಂತ ಬಿಡಿಸಿಲ್ಲ. ಮೊದಲ ಹಂತದ ನಂತರ ನಿಮ್ಮ ಅಂಕಿಅಂಶಗಳು ಇಲ್ಲಿ ಕಾಣುತ್ತವೆ.';

  @override
  String get rule1 =>
      'ಪ್ರತಿ ಚೌಕದಲ್ಲಿ ನಕ್ಷತ್ರ ಅಥವಾ ಚಂದ್ರ ಇಡಿ. ಪ್ರತಿ ಟ್ಯಾಪ್ ಅದನ್ನು ಬದಲಾಯಿಸುತ್ತದೆ: ಖಾಲಿ → ನಕ್ಷತ್ರ → ಚಂದ್ರ → ಖಾಲಿ.';

  @override
  String get rule2 =>
      'ಸಾಲಿನಲ್ಲಿ ಅಥವಾ ಕಾಲಂನಲ್ಲಿ ಗರಿಷ್ಠ ಎರಡು ಒಂದೇ ಚಿಹ್ನೆಗಳು ಪಕ್ಕಪಕ್ಕ ಇರಬಹುದು.';

  @override
  String get rule3 =>
      'ಪ್ರತಿ ಸಾಲು ಮತ್ತು ಕಾಲಂನಲ್ಲಿ 3 ನಕ್ಷತ್ರ ಮತ್ತು 3 ಚಂದ್ರರಿದ್ದಾರೆ.';

  @override
  String get rule4 =>
      '= ನಿಂದ ಜೋಡಿಸಿದ ಚೌಕಗಳು ಒಂದೇ ಆಗಿರಬೇಕು, × ನಿಂದ ಜೋಡಿಸಿದವು ಬೇರೆಯಾಗಿರಬೇಕು.';

  @override
  String get rule5 =>
      'ಪ್ರತಿ ಒಗಟನ್ನು ಊಹೆ ಇಲ್ಲದೆ ಕೇವಲ ತರ್ಕದಿಂದ ಬಿಡಿಸಬಹುದು. ಸಿಲುಕಿದರೆ ಸುಳಿವು ಮುಂದಿನ ಹೆಜ್ಜೆ ಮತ್ತು ಕಾರಣ ತೋರಿಸುತ್ತದೆ.';

  @override
  String get hintThreeInARow =>
      'ಒಂದೇ ರೀತಿಯ ಮೂರು ಚಿಹ್ನೆಗಳು ಪಕ್ಕಪಕ್ಕ ಇರಬಾರದು. ಗುರುತಿಸಿದ ಚೌಕಗಳಲ್ಲಿ ಒಂದನ್ನು ಬದಲಿಸಿ.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ಸಾಲಿನಲ್ಲಿ',
      'other': 'ಕಾಲಂನಲ್ಲಿ',
    });
    return 'ಪ್ರತಿ ಸಾಲು ಮತ್ತು ಕಾಲಂನಲ್ಲಿ 3 ನಕ್ಷತ್ರ ಮತ್ತು 3 ಚಂದ್ರರು ಇರಬೇಕು. ಗುರುತಿಸಿದ $_temp0 ಈ ಚಿಹ್ನೆ ಹೆಚ್ಚಾಗಿದೆ.';
  }

  @override
  String get hintSameBroken => '= ನಿಂದ ಜೋಡಿಸಿದ ಚೌಕಗಳಲ್ಲಿ ಒಂದೇ ಚಿಹ್ನೆ ಇರಬೇಕು.';

  @override
  String get hintDifferentBroken =>
      '× ನಿಂದ ಜೋಡಿಸಿದ ಚೌಕಗಳಲ್ಲಿ ಬೇರೆ ಬೇರೆ ಚಿಹ್ನೆಗಳು ಇರಬೇಕು.';

  @override
  String get hintWrongCell =>
      'ಗುರುತಿಸಿದ ಚೌಕ ತಪ್ಪು. ಈಗ ಯಾವುದೇ ನಿಯಮ ಮುರಿದಿಲ್ಲ, ಆದರೆ ಈ ಚಿಹ್ನೆಯಿಂದ ಒಗಟು ಬಿಡಿಸಲಾಗದು. ಚೌಕವನ್ನು ಅಳಿಸಿ.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    return 'ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲಿ $_temp0 ಇರಬೇಕು.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ನಕ್ಷತ್ರಗಳು',
      'other': 'ಚಂದ್ರರು',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    return 'ಎರಡು $_temp0 ಪಕ್ಕಪಕ್ಕ ಇವೆ. ಸತತ ಮೂರು ಇರುವಂತಿಲ್ಲ, ಆದ್ದರಿಂದ ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲಿ $_temp1 ಇರಬೇಕು.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ನಕ್ಷತ್ರಗಳ',
      'other': 'ಚಂದ್ರರ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    return 'ಎರಡು $_temp0 ನಡುವೆ ಒಂದೇ ಖಾಲಿ ಚೌಕ ಇದೆ. ಅಲ್ಲಿ $_temp1 ಇಟ್ಟರೆ ಸತತ ಮೂರು ಆಗುತ್ತವೆ, ಆದ್ದರಿಂದ ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲಿ $_temp2 ಇರಬೇಕು.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    return '= ಎಂದರೆ ಎರಡೂ ಚೌಕಗಳು ಒಂದೇ. ಪಕ್ಕದ ಚೌಕದಲ್ಲಿ $_temp0 ಇದೆ, ಆದ್ದರಿಂದ ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲೂ $_temp1 ಇರಬೇಕು.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    return '× ಎಂದರೆ ಎರಡೂ ಚೌಕಗಳು ಬೇರೆ. ಪಕ್ಕದ ಚೌಕದಲ್ಲಿ $_temp0 ಇದೆ, ಆದ್ದರಿಂದ ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲಿ $_temp1 ಇರಬೇಕು.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ಸಾಲಿನಲ್ಲಿ',
      'other': 'ಕಾಲಂನಲ್ಲಿ',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ನಕ್ಷತ್ರಗಳು',
      'other': 'ಚಂದ್ರರು',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರಗಳು',
      'other': 'ಚಂದ್ರರು',
    });
    return 'ಈ $_temp0 ಈಗಾಗಲೇ 3 $_temp1 ಇವೆ. ಉಳಿದ ಚೌಕಗಳಲ್ಲಿ $_temp2 ಇರಬೇಕು.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ಸಾಲನ್ನು',
      'other': 'ಕಾಲಂ ಅನ್ನು',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ನಕ್ಷತ್ರ',
      'other': 'ಚಂದ್ರ',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'ಸಾಲಿನ',
      'other': 'ಕಾಲಂನ',
    });
    return 'ಈ $_temp0 ನಿಯಮಗಳಂತೆ ತುಂಬುವ ಪ್ರತಿ ವಿಧಾನದಲ್ಲೂ ಗುರುತಿಸಿದ ಚೌಕದಲ್ಲಿ $_temp1 ಬರುತ್ತದೆ. $_temp2 ಖಾಲಿ ಚೌಕಗಳು ಮತ್ತು ಚಿಹ್ನೆಗಳ ಬಗ್ಗೆ ಒಟ್ಟಿಗೆ ಯೋಚಿಸಿ.';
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
