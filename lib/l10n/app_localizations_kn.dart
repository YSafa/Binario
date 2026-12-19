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
    return '$value (ಹಂತ $level)';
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
  String get daily => 'ದೈನಂದಿನ ಒಗಟು';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'ದೈನಂದಿನ ಒಗಟು · $difficulty';
  }

  @override
  String get continueDaily => 'ದೈನಂದಿನ ಒಗಟು ಮುಂದುವರಿಸಿ';

  @override
  String todaysRanking(int rank) {
    return 'ಇಂದಿನ ಶ್ರೇಣಿ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'ಹೊಸ ಒಗಟು $time ನಲ್ಲಿ';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ಗಂ $minutes ನಿ';
  }

  @override
  String get difficultyEasy => 'ಸುಲಭ';

  @override
  String get difficultyMedium => 'ಮಧ್ಯಮ';

  @override
  String get difficultyHard => 'ಕಠಿಣ';

  @override
  String get dailyLabel => 'ದೈನಂದಿನ';

  @override
  String get dailyStartBody =>
      'ನಿಮ್ಮ ಮೊದಲ ಪ್ರಯತ್ನ ಮಾತ್ರ ಎಣಿಕೆಯಾಗುತ್ತದೆ. ನೀವು ಒಗಟಿನಿಂದ ದೂರವಿದ್ದಾಗ ಗಡಿಯಾರ ನಿಲ್ಲುತ್ತದೆ.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'ಈ ಒಗಟಿನಲ್ಲಿ ಸಹಾಯಕರು: ಸುಳಿವು ×$hints, ಹಿಂಪಡೆಯಿರಿ ×$undos. ತಪ್ಪಿಲ್ಲದ ಇಲ್ಲ.';
  }

  @override
  String get dailyStart => 'ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get dailyOfflineTitle => 'ಇಂಟರ್ನೆಟ್ ಇಲ್ಲ';

  @override
  String get dailyOfflineBody =>
      'ದೈನಂದಿನ ಒಗಟಿಗೆ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಬೇಕು. ಆನ್‌ಲೈನ್ ಬಂದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get dailyNotReady =>
      'ಇಂದಿನ ಒಗಟು ಇನ್ನೂ ಸಿದ್ಧವಾಗಿಲ್ಲ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get dailyClosed =>
      'ಈ ದಿನದ ಒಗಟು ಮುಚ್ಚಿದೆ. ಮುಂದಿನದು 00:00 UTC ಗೆ ಆರಂಭವಾಗುತ್ತದೆ.';

  @override
  String get dailyFailed => 'ಏನೋ ತಪ್ಪಾಗಿದೆ. ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get dailyHelperUsedUp => 'ಇಂದಿನ ಒಗಟಿಗೆ ಈ ಸಹಾಯಕ ಮುಗಿದಿದೆ.';

  @override
  String get profileNameTitle => 'ಪ್ರೊಫೈಲ್ ಹೆಸರು';

  @override
  String profileNameBody(int min, int max) {
    return 'ಲೀಡರ್‌ಬೋರ್ಡ್‌ನಲ್ಲಿ ಇತರರು ಈ ಹೆಸರನ್ನು ನೋಡುತ್ತಾರೆ. $min–$max ಅಕ್ಷರಗಳು ಅಥವಾ ಅಂಕಿಗಳು, ಪದಗಳ ನಡುವೆ ಒಂದೇ ಸ್ಪೇಸ್.';
  }

  @override
  String get profileNameHint => 'ನಿಮ್ಮ ಹೆಸರು';

  @override
  String get profileNameInvalid => 'ಈ ಹೆಸರು ನಿಯಮಗಳಿಗೆ ಹೊಂದುವುದಿಲ್ಲ.';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get dailySending => 'ನಿಮ್ಮ ಫಲಿತಾಂಶ ಕಳುಹಿಸಲಾಗುತ್ತಿದೆ…';

  @override
  String get dailySendFailed =>
      'ನಿಮ್ಮ ಫಲಿತಾಂಶ ಕಳುಹಿಸಲಾಗಲಿಲ್ಲ. ಆನ್‌ಲೈನ್ ಬಂದ ತಕ್ಷಣ ಕಳುಹಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get retry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String dailyYourRank(int rank, int players) {
    return 'ನಿಮ್ಮ ಸ್ಥಾನ: $players ರಲ್ಲಿ $rank';
  }

  @override
  String get leaderboard => 'ಲೀಡರ್‌ಬೋರ್ಡ್';

  @override
  String get leaderboardToday => 'ಇಂದು';

  @override
  String get leaderboardYesterday => 'ನಿನ್ನೆ';

  @override
  String get leaderboardNote => 'ದಿನ 00:00 UTC ಗೆ ಬದಲಾಗುತ್ತದೆ';

  @override
  String get leaderboardEmpty => 'ಇನ್ನೂ ಯಾರೂ ಇದನ್ನು ಬಿಡಿಸಿಲ್ಲ.';

  @override
  String get leaderboardNotPlayed => 'ನೀವು ಈ ದಿನದ ಒಗಟನ್ನು ಬಿಡಿಸಿಲ್ಲ.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'ಮೊದಲ 3 ಜನರಿಗೆ ಬಹುಮಾನ: $first / $second / $third ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String get streakTitle => 'ದೈನಂದಿನ ಸರಣಿ';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ದಿನಗಳು',
      one: '1 ದಿನ',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'ಫ್ರೀಜ್‌ಗಳು: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'ನಿಮ್ಮ ಸರಣಿ ಬೆಳೆಸಲು ಪ್ರತಿದಿನ ದೈನಂದಿನ ಒಗಟು ಬಿಡಿಸಿ. ಫ್ರೀಜ್ ತಪ್ಪಿದ ಒಂದು ದಿನವನ್ನು ಉಳಿಸುತ್ತದೆ, ಆದರೆ ಸರಣಿಗೆ ಸೇರುವುದಿಲ್ಲ. ಪ್ರತಿ $week ದಿನಗಳಿಗೆ +$bonus ನಕ್ಷತ್ರ ಧೂಳು ಸಿಗುತ್ತದೆ.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'ಒಂದು ಫ್ರೀಜ್ ಪಡೆಯಲು ಇನ್ನೂ $solves ದೈನಂದಿನ ಒಗಟುಗಳನ್ನು ಬಿಡಿಸಿ.';
  }

  @override
  String get streakFreezeFull =>
      'ನಿಮ್ಮ ಫ್ರೀಜ್‌ಗಳು ತುಂಬಿವೆ. ಒಂದನ್ನು ಬಳಸಿದ ನಂತರ ಹೊಸದು ಸೇರಲು ಶುರುವಾಗುತ್ತದೆ.';

  @override
  String get prizeTitle => 'ಅಭಿನಂದನೆಗಳು!';

  @override
  String prizeBody(int rank, int dust) {
    return 'ನಿನ್ನೆಯ ದೈನಂದಿನ ಒಗಟಿನಲ್ಲಿ ನೀವು #$rank ಸ್ಥಾನ ಪಡೆದಿರಿ! +$dust ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String get freezeName => 'ಸರಣಿ ಫ್ರೀಜ್';

  @override
  String freezeInfo(int max) {
    return 'ಒಂದು ದಿನ ತಪ್ಪಿದಾಗ ನಿಮ್ಮ ದೈನಂದಿನ ಸರಣಿಯನ್ನು ಉಳಿಸುತ್ತದೆ. ಗರಿಷ್ಠ $max ಇಟ್ಟುಕೊಳ್ಳಬಹುದು.';
  }

  @override
  String get freezeBuy => 'ಖರೀದಿಸಿ';

  @override
  String freezeConfirm(int price) {
    return '$price ನಕ್ಷತ್ರ ಧೂಳಿಗೆ 1 ಸರಣಿ ಫ್ರೀಜ್ ಖರೀದಿಸುವುದೇ?';
  }

  @override
  String get freezeBought => 'ಸರಣಿ ಫ್ರೀಜ್ ಖರೀದಿಸಲಾಗಿದೆ.';

  @override
  String get profileName => 'ಪ್ರೊಫೈಲ್ ಹೆಸರು';

  @override
  String get change => 'ಬದಲಿಸಿ';

  @override
  String freezeFull(int max) {
    return 'ನೀವು ಗರಿಷ್ಠ $max ಫ್ರೀಜ್‌ಗಳನ್ನು ಇಟ್ಟುಕೊಳ್ಳಬಹುದು.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'ಲಿಂಕ್ ಮಾಡಿ';

  @override
  String get linkedGooglePlay => 'ಲಿಂಕ್ ಆಗಿದೆ';

  @override
  String get linkedGooglePlayDone =>
      'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ Google Play ಗೆ ಲಿಂಕ್ ಆಗಿದೆ. ಹೊಸ ಫೋನ್‌ನಲ್ಲೂ ಲಿಂಕ್ ಮಾಡಿದರೆ ನಿಮ್ಮ ಹೆಸರು, ಸರಣಿ ಮತ್ತು ಪ್ರಗತಿ ಜೊತೆಗೆ ಬರುತ್ತವೆ.';

  @override
  String get linkedGooglePlaySwitched =>
      'ಈ Google Play ಖಾತೆಯ ಪ್ರೊಫೈಲ್‌ಗೆ ಬದಲಾಯಿಸಲಾಗಿದೆ.';

  @override
  String get linkFailed =>
      'Google Play ಗೆ ಲಿಂಕ್ ಮಾಡಲಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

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
  String get unlinkTitle => 'Google Play ಲಿಂಕ್ ತೆಗೆಯುವುದೇ?';

  @override
  String get unlinkBody =>
      'ನಿಮ್ಮ ಪ್ರಗತಿ ಈ ಫೋನ್‌ನಲ್ಲೇ ಇರುತ್ತದೆ; ಕ್ಲೌಡ್ ಸೇವ್, ಹೆಸರು ಮತ್ತು ಸರಣಿ Google Play ಖಾತೆಯಲ್ಲಿ ಇರುತ್ತವೆ. ಖಾತೆ ಬದಲಿಸಲು ಮೊದಲು Play Games ಆ್ಯಪ್‌ನಲ್ಲಿ ಖಾತೆ ಬದಲಿಸಿ, ನಂತರ ಇಲ್ಲಿ ಮತ್ತೆ ಲಿಂಕ್ ಮಾಡಿ ಒತ್ತಿ.';

  @override
  String get unlink => 'ಲಿಂಕ್ ತೆಗೆಯಿರಿ';

  @override
  String get unlinkDone => 'Google Play ಲಿಂಕ್ ತೆಗೆಯಲಾಗಿದೆ.';

  @override
  String get adFreeActive => 'ಜಾಹೀರಾತುರಹಿತ';

  @override
  String get redeemCode => 'ಕೋಡ್ ಬಳಸಿ';

  @override
  String get redeemCodeBody =>
      'ನಿಮಗೆ ನೀಡಿದ ಕೋಡ್ ಟೈಪ್ ಮಾಡಿ. ಪ್ರತಿ ಕೋಡ್ ಒಂದು ಖಾತೆಗೆ ಒಮ್ಮೆ ಮಾತ್ರ ಕೆಲಸ ಮಾಡುತ್ತದೆ.';

  @override
  String get redeem => 'ಬಳಸಿ';

  @override
  String get codeInvalid => 'ಈ ಕೋಡ್ ಮಾನ್ಯವಲ್ಲ. ಅಕ್ಷರಗಳನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get codeAlreadyUsed => 'ನೀವು ಈ ಕೋಡ್ ಅನ್ನು ಈಗಾಗಲೇ ಬಳಸಿದ್ದೀರಿ.';

  @override
  String get codeUsedUp => 'ಈ ಕೋಡ್‌ನ ಬಳಕೆ ಮುಗಿದಿದೆ.';

  @override
  String get codeExpired => 'ಈ ಕೋಡ್‌ನ ಅವಧಿ ಮುಗಿದಿದೆ.';

  @override
  String get codeOffline => 'ಕೋಡ್ ಬಳಸಲು ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕ ಬೇಕು.';

  @override
  String get codeRedeemed => 'ಕೋಡ್ ಬಳಸಲಾಗಿದೆ';

  @override
  String codeRewardDust(int dust) {
    return '+$dust ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'ಜಾಹೀರಾತುಗಳನ್ನು ತೆಗೆಯಲಾಗಿದೆ';

  @override
  String codeRewardItem(String name) {
    return 'ಹೊಸದು: $name';
  }

  @override
  String get codeRewardNothingNew =>
      'ಈ ಕೋಡ್ ನೀಡುವ ಎಲ್ಲವೂ ಈಗಾಗಲೇ ನಿಮ್ಮ ಬಳಿ ಇದೆ.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play ಲಿಂಕ್ ಮಾಡಿದರೆ (ಸೆಟ್ಟಿಂಗ್‌ಗಳು) ಜಾಹೀರಾತುರಹಿತ ಆಟ ಹೊಸ ಫೋನ್‌ಗೂ ಬರುತ್ತದೆ.';

  @override
  String get shopDust => 'ಧೂಳು';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ಹೆಚ್ಚು';
  }

  @override
  String get removeAds => 'ಜಾಹೀರಾತು ತೆಗೆಯಿರಿ';

  @override
  String get removeAdsBody =>
      'ಹಂತಗಳ ನಡುವೆ ಇನ್ನು ಜಾಹೀರಾತುಗಳಿಲ್ಲ. ನಿಮ್ಮ Google ಖಾತೆಯೊಂದಿಗೆ ಇರುತ್ತದೆ, ಹೊಸ ಫೋನ್‌ನಲ್ಲೂ.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString ನಕ್ಷತ್ರ ಧೂಳು ಸೇರಿಸಲಾಗಿದೆ.';
  }

  @override
  String get storePending => 'ಪಾವತಿ ಬಾಕಿ ಇದೆ. ಪೂರ್ಣಗೊಂಡ ತಕ್ಷಣ ಸೇರಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get storeFailed => 'ಖರೀದಿ ಪೂರ್ಣಗೊಳ್ಳಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get storeUnavailable =>
      'ಈಗ ಖರೀದಿಗಳು ಲಭ್ಯವಿಲ್ಲ. Google Play Store ಇನ್‌ಸ್ಟಾಲ್ ಆಗಿದೆಯೇ ಮತ್ತು ಅಪ್‌ಡೇಟ್ ಆಗಿದೆಯೇ ಎಂದು ನೋಡಿ.';

  @override
  String get dailyReminder => 'ದೈನಂದಿನ ಜ್ಞಾಪನೆ';

  @override
  String get reminderTitle => 'ಹೊಸ ದೈನಂದಿನ ಒಗಟು ಸಿದ್ಧವಾಗಿದೆ';

  @override
  String get reminderBody => 'ಇಂದಿನ ಒಗಟು ನಿಮಗಾಗಿ ಕಾಯುತ್ತಿದೆ.';

  @override
  String reminderBodyStreak(int count) {
    return 'ನಿಮ್ಮ $count ದಿನಗಳ ಸರಣಿಯನ್ನು ಮುಂದುವರಿಸಿ!';
  }

  @override
  String get reminderAskTitle => 'ನಾಳೆ ನೆನಪಿಸಬೇಕೇ?';

  @override
  String get reminderAskBody =>
      'ಮುಂದಿನ ದೈನಂದಿನ ಒಗಟು ಸಿದ್ಧವಾದಾಗ ನಾವು ಅಧಿಸೂಚನೆ ಕಳುಹಿಸಬಹುದು. ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಯಾವಾಗ ಬೇಕಾದರೂ ಆಫ್ ಮಾಡಬಹುದು.';

  @override
  String get reminderAskYes => 'ಹೌದು, ನೆನಪಿಸಿ';

  @override
  String get reminderAskNo => 'ಈಗ ಬೇಡ';

  @override
  String get reminderDenied =>
      'ಈ ಆ್ಯಪ್‌ಗೆ ಅಧಿಸೂಚನೆಗಳು ಆಫ್ ಆಗಿವೆ. ಫೋನ್‌ನ ಸೆಟ್ಟಿಂಗ್‌ಗಳಲ್ಲಿ ಅನುಮತಿಸಬಹುದು.';

  @override
  String get cloudSaveTitle => 'ಕ್ಲೌಡ್ ಸೇವ್ ಸಿಕ್ಕಿದೆ';

  @override
  String get cloudSaveBody =>
      'ಈ Google Play ಖಾತೆಯಲ್ಲಿ ಬೇರೆ ಪ್ರಗತಿ ಉಳಿಸಲಾಗಿದೆ. ಯಾವುದನ್ನು ಇಟ್ಟುಕೊಳ್ಳಲು ಬಯಸುತ್ತೀರಿ? ಇನ್ನೊಂದು ಬದಲಾಗುತ್ತದೆ.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'ಕ್ಲೌಡ್: ಹಂತ $level · $dust ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'ಈ ಫೋನ್: ಹಂತ $level · $dust ನಕ್ಷತ್ರ ಧೂಳು';
  }

  @override
  String get cloudSaveUseCloud => 'ಕ್ಲೌಡ್';

  @override
  String get cloudSaveUsePhone => 'ಈ ಫೋನ್';

  @override
  String cloudSaveRestored(int level) {
    return 'ಕ್ಲೌಡ್ ಸೇವ್ ಲೋಡ್ ಆಗಿದೆ: ಹಂತ $level.';
  }

  @override
  String get deleteAccount => 'ನನ್ನ ಖಾತೆ ಅಳಿಸಿ';

  @override
  String get deleteAccountTitle => 'ನಿಮ್ಮ ಖಾತೆ ಅಳಿಸುವುದೇ?';

  @override
  String get deleteAccountBody =>
      'ನಿಮ್ಮ ಪ್ರೊಫೈಲ್ ಹೆಸರು, ಸರಣಿ, ಕ್ಲೌಡ್ ಸೇವ್ ಮತ್ತು ಲೀಡರ್‌ಬೋರ್ಡ್ ಸಾಲುಗಳು ಅಳಿಸಲ್ಪಡುತ್ತವೆ. ನಿಮ್ಮ ಹಂತದ ಪ್ರಗತಿ ಮತ್ತು ನಕ್ಷತ್ರ ಧೂಳು ಈ ಫೋನ್‌ನಲ್ಲೇ ಇರುತ್ತವೆ. ಇದನ್ನು ಹಿಂಪಡೆಯಲಾಗುವುದಿಲ್ಲ.';

  @override
  String get deleteAccountDone => 'ನಿಮ್ಮ ಖಾತೆ ಅಳಿಸಲಾಗಿದೆ.';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String dailyServerError(String code) {
    return 'ಸರ್ವರ್‌ನಲ್ಲಿ ಏನೋ ತಪ್ಪಾಗಿದೆ ($code). ಸ್ವಲ್ಪ ಸಮಯದ ನಂತರ ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';
  }
}
