// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get subtitle => 'A logic puzzle of stars and moons';

  @override
  String get play => 'Play';

  @override
  String get continueGame => 'Continue';

  @override
  String get howToPlay => 'How to play';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Back';

  @override
  String level(int n) {
    return 'Level $n';
  }

  @override
  String playLevel(int n) {
    return 'Play · Level $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continue · Level $n';
  }

  @override
  String get levels => 'Levels';

  @override
  String get levelNotSolved => 'Not solved yet';

  @override
  String get levelNoRecord =>
      'No record for this level yet. Solve it again to see one here.';

  @override
  String get recordTime => 'Best time';

  @override
  String get recordMoves => 'Fewest moves';

  @override
  String get recordNoHints => 'No hints';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Cancel';

  @override
  String get abandonTitle => 'Unfinished level';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Level $unfinished is unfinished. Leave it and open Level $next? Your progress in the unfinished level will be lost.';
  }

  @override
  String get challenge => 'Challenge ✦';

  @override
  String get challengeBody =>
      'This level takes a little more thought: you may need to look at a whole row or column at once.';

  @override
  String get time => 'Time';

  @override
  String get moves => 'Moves';

  @override
  String get levelLabel => 'Level';

  @override
  String get hints => 'Hints';

  @override
  String get winTitle => 'Puzzle solved';

  @override
  String get nextLevel => 'Next level';

  @override
  String get mainMenu => 'Main menu';

  @override
  String get hint => 'Hint';

  @override
  String get hintTitle => 'Hint';

  @override
  String get hintMistakeTitle => 'There is a mistake';

  @override
  String get applyHint => 'Place it';

  @override
  String get clearCell => 'Clear';

  @override
  String get close => 'Close';

  @override
  String get undo => 'Undo';

  @override
  String get restart => 'Restart';

  @override
  String get rewind => 'Flawless';

  @override
  String get dust => 'Stardust';

  @override
  String get token => 'Token';

  @override
  String get free => 'Free';

  @override
  String get shop => 'Shop';

  @override
  String get shopThemes => 'Themes';

  @override
  String get shopStars => 'Stars';

  @override
  String get shopMoons => 'Moons';

  @override
  String get shopColors => 'Colours';

  @override
  String get helpers => 'Helpers';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Hint',
      'undo': 'Undo',
      'other': 'Flawless',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Shows the next step and why; if the board has a mistake, that first.',
      'undo': 'Takes back your last move.',
      'other': 'Takes the board back to when it was last fully correct, undoing the moves after it.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'You have: $n';
  }

  @override
  String get all => 'All';

  @override
  String get confirmPurchase => 'Purchase';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Buy · $count × $name · $price dust';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name for $price stardust. Confirm?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name added.';
  }

  @override
  String get colorFor => 'Colour:';

  @override
  String get forStars => 'Stars';

  @override
  String get forMoons => 'Moons';

  @override
  String get usedOnStars => 'on stars';

  @override
  String get usedOnMoons => 'on moons';

  @override
  String usedOn(String where) {
    return 'Used $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'moons',
      'other': 'stars',
    });
    return 'This colour is used on the $_temp0. Stars and moons can\'t have the same colour.';
  }

  @override
  String get inventory => 'Inventory';

  @override
  String get inUse => 'In use';

  @override
  String get owned => 'Owned';

  @override
  String get use => 'Use';

  @override
  String buyFor(int price) {
    return 'Buy · $price stardust';
  }

  @override
  String get bought => 'Bought and in use.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Look: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Night',
      'sunset': 'Sunset',
      'ocean': 'Ocean',
      'forest': 'Forest',
      'lavender': 'Lavender',
      'aurora': 'Northern lights',
      'desert': 'Desert',
      'glacier': 'Glacier',
      'nebula': 'Galaxy',
      'coral': 'Reef',
      'midnight': 'Midnight',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sun',
      'nova': 'Sparkle',
      'polar': 'Polaris',
      'vega': 'Vega',
      'halo': 'Halo',
      'aurora': 'Daybreak',
      'comet': 'Comet',
      'zenith': 'Zenith',
      'ember': 'Ember',
      'astra': 'Astra',
      'lyra': 'Lyre',
      'sirius': 'Sirius',
      'dawn': 'Dawn',
      'pulse': 'Pulse',
      'prism': 'Prism',
      'cosmos': 'Cosmos',
      'flare': 'Flare',
      'arctic': 'Frost',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Crown',
      'echo': 'Echo',
      'orbit': 'Orbit',
      'radiant': 'Radiance',
      'solstice': 'Solstice',
      'mirage': 'Mirage',
      'nebula': 'Nebula',
      'photon': 'Photon',
      'celeste': 'Sky',
      'equinox': 'Equinox',
      'lumen': 'Light',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Crescent',
      'dusk': 'Dusk',
      'eclipse': 'Eclipse',
      'tide': 'Tide',
      'selene': 'Full moon',
      'noctis': 'Darkness',
      'crescent': 'Crater',
      'velvet': 'Velvet',
      'indigo': 'Night blue',
      'twilight': 'Evening',
      'dream': 'Dream',
      'misty': 'Misty',
      'opal': 'Opal',
      'bluehour': 'Blue hour',
      'iris': 'Iris',
      'astral': 'Starry',
      'rosemoon': 'Rose moon',
      'coral': 'Coral',
      'blush': 'Blush',
      'amethyst': 'Amethyst',
      'lavender': 'Marble',
      'marine': 'Sea',
      'lagoon': 'Cove',
      'mint': 'Breeze',
      'jade': 'Jade',
      'pearl': 'Pearl',
      'frost': 'Hoarfrost',
      'silver': 'Silver',
      'cloud': 'Cotton',
      'moonstone': 'Moonstone',
      'horizon': 'Horizon',
      'aether': 'Aether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Gold',
      'cb692f6': 'Purple',
      'cfde047': 'Lemon',
      'cfbbf24': 'Sunflower',
      'cf59e0b': 'Amber',
      'cd97706': 'Honey',
      'cfdba74': 'Peach',
      'cfb923c': 'Tangerine',
      'cf97316': 'Orange',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Rose',
      'cfda4af': 'Powder pink',
      'cf472b6': 'Pink',
      'cf0abfc': 'Orchid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Amethyst',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Grape',
      'ca5b4fc': 'Cloud',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Iris',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ice blue',
      'c60a5fa': 'Sky blue',
      'c38bdf8': 'Sea',
      'c0ea5e9': 'Sapphire',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Turquoise',
      'c5eead4': 'Aqua',
      'c2dd4bf': 'Lagoon',
      'c14b8a6': 'Teal',
      'c6ee7b7': 'Mint',
      'c86efac': 'Sprout',
      'ca3e635': 'Lime',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Tea green',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x stardust · Watch an ad';

  @override
  String dustAdOffer(int dust) {
    return 'Watch an ad +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'You earned +$dust stardust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Reward doubled: +$dust stardust.';
  }

  @override
  String get adUnavailable =>
      'The ad couldn\'t load right now. Try again in a little while.';

  @override
  String get privacyOptions => 'Privacy options';

  @override
  String get notEnoughDust =>
      'You don\'t have enough stardust. Solve levels to earn more.';

  @override
  String get noMistakes => 'No mistakes, your board is on the right track.';

  @override
  String get alreadyChecked =>
      'You already checked this board. Make a new move first.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    String _temp0 = intl.Intl.pluralLogic(
      hintTokens,
      locale: localeName,
      other: '$hintTokens hint tokens',
      one: '1 hint token',
    );
    String _temp1 = intl.Intl.pluralLogic(
      undoTokens,
      locale: localeName,
      other: '$undoTokens undo tokens',
      one: '1 undo token',
    );
    return '$dust stardust · $_temp0 · $_temp1';
  }

  @override
  String rewardTokens(int hints, int undos) {
    String _temp0 = intl.Intl.pluralLogic(
      hints,
      locale: localeName,
      other: '$hints hint tokens',
      one: '1 hint token',
    );
    String _temp1 = intl.Intl.pluralLogic(
      undos,
      locale: localeName,
      other: '$undos undo tokens',
      one: '1 undo token',
    );
    return '+$_temp0, +$_temp1';
  }

  @override
  String get settings => 'Settings';

  @override
  String get sfxVolume => 'Sound effects';

  @override
  String get darkTheme => 'Dark theme';

  @override
  String get vibration => 'Vibration';

  @override
  String get language => 'Language';

  @override
  String get languageSoon => 'Coming soon';

  @override
  String get backToMenu => 'Back to main menu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Version $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Open the tutorial';

  @override
  String get skip => 'Skip';

  @override
  String get start => 'Start';

  @override
  String get tutorialWrong => 'Not yet, tap once more.';

  @override
  String get tutorialWell => 'Great!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Tap to place',
      'pair': 'No more than two in a row',
      'lineFull': 'Half stars, half moons',
      'constraint': 'The = and × signs',
      'other': 'You\'re ready!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Each tap on a cell changes it: empty → star → moon. Put a star in the glowing cell.',
      'pair': 'Three of the same symbol can\'t be next to each other in a row or column. When you\'re stuck, Hint helps: press the Hint button below.',
      'lineFull': 'Every row and column has 3 stars and 3 moons. A fourth moon was put in this row by mistake. Undo takes back your last move: press the Undo button.',
      'constraint': 'Cells joined by = are the same, cells joined by × are different. Your last two moves have a mistake. Flawless takes the board back to when it was last fully correct: press the Flawless button.',
      'other': 'Every puzzle is solved by logic alone, without guessing. Hint, Undo and Flawless are with you in every level. Have fun!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Hint shows the next step and why: a third moon can\'t go next to the two marked moons. Put a star in the glowing cell.',
      'lineFull': 'The moon was taken back. The row already has 3 moons; what goes in the last cell?',
      'constraint': 'The wrong moves were taken back. The neighbouring cell is a moon and there is an = between them; what goes in the glowing cell?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Helpers and rewards';

  @override
  String helperRuleFree(int hints, int undos) {
    String _temp0 = intl.Intl.pluralLogic(
      hints,
      locale: localeName,
      other: '$hints free hints',
      one: '1 free hint',
    );
    String _temp1 = intl.Intl.pluralLogic(
      undos,
      locale: localeName,
      other: '$undos free undos',
      one: '1 free undo',
    );
    return 'Every level gives you $_temp0 and $_temp1.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    String _temp0 = intl.Intl.pluralLogic(
      hints,
      locale: localeName,
      other: '$hints hint tokens',
      one: '1 hint token',
    );
    String _temp1 = intl.Intl.pluralLogic(
      undos,
      locale: localeName,
      other: '$undos undo tokens',
      one: '1 undo token',
    );
    return 'Solve every ${every}th level for the first time to earn +$_temp0 and +$_temp1.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Once your free uses and tokens run out, helpers cost stardust: hint $hint, undo $undo, Flawless $rewind dust. You can also buy them in advance in the Helpers tab of the shop.';
  }

  @override
  String get helperRuleCheck =>
      'Flawless doesn\'t check the same board twice; make a new move before using it again.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Solving a new level for the first time earns $reward stardust, and +$bonus more without hints. Challenge levels pay $multiplier times as much.';
  }

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statSolved => 'Solved';

  @override
  String get statBest => 'Best time';

  @override
  String get statAverage => 'Average';

  @override
  String get statNoHints => 'Solved without hints';

  @override
  String get statLevel => 'Current level';

  @override
  String get statTotal => 'Total time';

  @override
  String get statHintsUsed => 'Hints used';

  @override
  String get statFewestMoves => 'Fewest moves';

  @override
  String get statAverageMoves => 'Average moves';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'New record!';

  @override
  String get record => 'Record';

  @override
  String get statsEmpty =>
      'No solved levels yet. Your statistics will show up here once you finish the first level.';

  @override
  String get rule1 =>
      'Put a star or a moon in every cell. Each tap changes it: empty → star → moon → empty.';

  @override
  String get rule2 =>
      'No more than two of the same symbol can be next to each other in a row or column.';

  @override
  String get rule3 => 'Every row and column has 3 stars and 3 moons.';

  @override
  String get rule4 =>
      'Cells joined by = must be the same, cells joined by × must be different.';

  @override
  String get rule5 =>
      'Every puzzle can be solved by logic alone, without guessing. If you\'re stuck, Hint shows you the next step and why.';

  @override
  String get hintThreeInARow =>
      'Three of the same symbol can\'t be next to each other. Change one of the marked cells.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'row',
      'other': 'column',
    });
    return 'Every row and column must have 3 stars and 3 moons. The marked $_temp0 has too many of this symbol.';
  }

  @override
  String get hintSameBroken => 'Cells joined by = must have the same symbol.';

  @override
  String get hintDifferentBroken =>
      'Cells joined by × must have different symbols.';

  @override
  String get hintWrongCell =>
      'The marked cell is wrong. No rule is broken right now, but the puzzle can\'t be solved with this symbol. Clear the cell.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    return 'The marked cell must be a $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stars',
      'other': 'moons',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stars',
      'other': 'moons',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    return 'There are two $_temp0 next to each other. Three $_temp1 can\'t be in a row, so the marked cell must be a $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'stars',
      'other': 'moons',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'star',
      'other': 'moon',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'stars',
      'other': 'moons',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    return 'There is a single gap between two $_temp0. A $_temp1 there would make three $_temp2 in a row, so the marked cell must be a $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    return 'The = sign means both cells are the same. Its neighbour is a $_temp0, so the marked cell must be a $_temp1 too.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'star',
      'other': 'moon',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    return 'The × sign means the two cells are different. Its neighbour is a $_temp0, so the marked cell must be a $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'row',
      'other': 'column',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'stars',
      'other': 'moons',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'stars',
      'other': 'moons',
    });
    return 'This $_temp0 already has 3 $_temp1. The remaining cells must be $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'row',
      'other': 'column',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'star',
      'other': 'moon',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'row',
      'other': 'column',
    });
    return 'Every way of filling this $_temp0 by the rules puts a $_temp1 in the marked cell. Think about the gaps and signs in the $_temp2 together.';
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
