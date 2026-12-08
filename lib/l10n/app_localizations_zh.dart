// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get subtitle => '星星与月亮的逻辑谜题';

  @override
  String get play => '开始';

  @override
  String get continueGame => '继续';

  @override
  String get howToPlay => '玩法说明';

  @override
  String get ok => '好';

  @override
  String get back => '返回';

  @override
  String level(int n) {
    return '第$n关';
  }

  @override
  String playLevel(int n) {
    return '开始 · 第$n关';
  }

  @override
  String continueLevel(int n) {
    return '继续 · 第$n关';
  }

  @override
  String get levels => '关卡';

  @override
  String get levelNotSolved => '尚未完成';

  @override
  String get levelNoRecord => '本关还没有记录。再完成一次就会显示在这里。';

  @override
  String get recordTime => '最佳用时';

  @override
  String get recordMoves => '最少步数';

  @override
  String get recordNoHints => '无提示';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get cancel => '取消';

  @override
  String get abandonTitle => '未完成的关卡';

  @override
  String abandonBody(int unfinished, int next) {
    return '第$unfinished关尚未完成。要放弃它并打开第$next关吗？未完成关卡的进度将会丢失。';
  }

  @override
  String get challenge => '挑战 ✦';

  @override
  String get challengeBody => '这一关需要多动动脑：可能需要同时观察整行或整列。';

  @override
  String get time => '用时';

  @override
  String get moves => '步数';

  @override
  String get levelLabel => '关卡';

  @override
  String get hints => '提示';

  @override
  String get winTitle => '谜题已解开';

  @override
  String get nextLevel => '下一关';

  @override
  String get mainMenu => '主菜单';

  @override
  String get hint => '提示';

  @override
  String get hintTitle => '提示';

  @override
  String get hintMistakeTitle => '有一处错误';

  @override
  String get applyHint => '放置';

  @override
  String get clearCell => '清除';

  @override
  String get close => '关闭';

  @override
  String get undo => '撤销';

  @override
  String get restart => '重来';

  @override
  String get rewind => '无误';

  @override
  String get dust => '星尘';

  @override
  String get token => '次数';

  @override
  String get free => '免费';

  @override
  String get shop => '商店';

  @override
  String get shopThemes => '主题';

  @override
  String get shopStars => '星星';

  @override
  String get shopMoons => '月亮';

  @override
  String get shopColors => '颜色';

  @override
  String get helpers => '助手';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '提示',
      'undo': '撤销',
      'other': '无误',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '显示下一步及原因；如果棋盘上有错误，先指出错误。',
      'undo': '撤销你的上一步。',
      'other': '把棋盘恢复到最后一次完全正确的状态，并撤销之后的步骤。',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return '拥有：$n';
  }

  @override
  String get all => '全部';

  @override
  String get confirmPurchase => '购买';

  @override
  String buyHelpers(int count, String name, int price) {
    return '购买 · $name×$count · 星尘$price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '用$price星尘购买$name×$count？';
  }

  @override
  String helpersBought(int count, String name) {
    return '已添加$name×$count。';
  }

  @override
  String get colorFor => '颜色：';

  @override
  String get forStars => '星星';

  @override
  String get forMoons => '月亮';

  @override
  String get usedOnStars => '星星';

  @override
  String get usedOnMoons => '月亮';

  @override
  String usedOn(String where) {
    return '$where正在使用';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': '月亮',
      'other': '星星',
    });
    return '这个颜色正用于$_temp0。星星和月亮不能是同一种颜色。';
  }

  @override
  String get inventory => '背包';

  @override
  String get inUse => '使用中';

  @override
  String get owned => '已拥有';

  @override
  String get use => '使用';

  @override
  String buyFor(int price) {
    return '购买 · 星尘$price';
  }

  @override
  String get bought => '已购买并使用。';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return '外观：$theme · $star（$starColor）· $moon（$moonColor）';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': '夜晚',
      'sunset': '日落',
      'ocean': '海洋',
      'forest': '森林',
      'lavender': '薰衣草',
      'aurora': '北极光',
      'desert': '沙漠',
      'glacier': '冰川',
      'nebula': '银河',
      'coral': '珊瑚礁',
      'midnight': '午夜',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': '太阳',
      'nova': '闪烁',
      'polar': '北极星',
      'vega': '织女星',
      'halo': '光环',
      'aurora': '曙光',
      'comet': '彗星',
      'zenith': '天顶',
      'ember': '余烬',
      'astra': '星辰',
      'lyra': '天琴',
      'sirius': '天狼星',
      'dawn': '黎明',
      'pulse': '脉动',
      'prism': '棱镜',
      'cosmos': '宇宙',
      'flare': '火焰',
      'arctic': '霜冻',
      'lotus': '莲花',
      'ion': '离子',
      'crown': '王冠',
      'echo': '回声',
      'orbit': '轨道',
      'radiant': '光辉',
      'solstice': '至日',
      'mirage': '海市蜃楼',
      'nebula': '星云',
      'photon': '光子',
      'celeste': '天空',
      'equinox': '分日',
      'lumen': '光',
      'quasar': '类星体',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': '新月',
      'dusk': '黄昏',
      'eclipse': '月食',
      'tide': '潮汐',
      'selene': '满月',
      'noctis': '黑暗',
      'crescent': '陨坑',
      'velvet': '天鹅绒',
      'indigo': '夜蓝',
      'twilight': '傍晚',
      'dream': '梦境',
      'misty': '朦胧',
      'opal': '蛋白石',
      'bluehour': '蓝调时刻',
      'iris': '鸢尾',
      'astral': '星夜',
      'rosemoon': '玫瑰月',
      'coral': '珊瑚',
      'blush': '红晕',
      'amethyst': '紫水晶',
      'lavender': '大理石',
      'marine': '大海',
      'lagoon': '小湾',
      'mint': '微风',
      'jade': '翡翠',
      'pearl': '珍珠',
      'frost': '白霜',
      'silver': '白银',
      'cloud': '棉花',
      'moonstone': '月光石',
      'horizon': '地平线',
      'aether': '以太',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': '金色',
      'cb692f6': '紫色',
      'cfde047': '柠檬黄',
      'cfbbf24': '向日葵',
      'cf59e0b': '琥珀色',
      'cd97706': '蜂蜜色',
      'cfdba74': '桃色',
      'cfb923c': '橘色',
      'cf97316': '橙色',
      'cff8a5b': '鲑鱼色',
      'cfb7185': '玫瑰色',
      'cfda4af': '粉扑色',
      'cf472b6': '粉色',
      'cf0abfc': '兰花紫',
      'ce879f9': '品红',
      'cd8b4fe': '丁香紫',
      'cc084fc': '紫水晶',
      'ca78bfa': '紫罗兰',
      'c8b5cf6': '葡萄紫',
      'ca5b4fc': '云色',
      'c818cf8': '长春花',
      'c7c83fd': '鸢尾蓝',
      'c6366f1': '靛蓝',
      'c93c5fd': '冰蓝',
      'c60a5fa': '天蓝',
      'c38bdf8': '海蓝',
      'c0ea5e9': '蓝宝石',
      'c67e8f9': '海蓝宝石',
      'c22d3ee': '绿松石',
      'c5eead4': '水绿',
      'c2dd4bf': '泻湖',
      'c14b8a6': '青绿',
      'c6ee7b7': '薄荷',
      'c86efac': '嫩芽',
      'ca3e635': '青柠',
      'cbef264': '开心果',
      'cd9f99d': '茶绿',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '星尘翻倍 · 观看广告';

  @override
  String dustAdOffer(int dust) {
    return '观看广告 +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '你获得了$dust星尘。';
  }

  @override
  String rewardDoubled(int dust) {
    return '奖励翻倍：+$dust星尘。';
  }

  @override
  String get adUnavailable => '暂时无法加载广告，请稍后再试。';

  @override
  String get privacyOptions => '隐私选项';

  @override
  String get notEnoughDust => '星尘不足。完成关卡即可获得更多。';

  @override
  String get noMistakes => '没有错误，你的棋盘进展顺利。';

  @override
  String get alreadyChecked => '这个棋盘已经检查过了。请先走一步新棋。';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '星尘$dust · 提示：$hintTokens · 撤销：$undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return '提示+$hints，撤销+$undos';
  }

  @override
  String get settings => '设置';

  @override
  String get sfxVolume => '音效';

  @override
  String get darkTheme => '深色主题';

  @override
  String get vibration => '振动';

  @override
  String get language => '语言';

  @override
  String get languageSoon => '即将推出';

  @override
  String get backToMenu => '返回主菜单';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · 版本 $version';
  }

  @override
  String get tutorial => '教程';

  @override
  String get openTutorial => '打开教程';

  @override
  String get skip => '跳过';

  @override
  String get start => '开始';

  @override
  String get tutorialWrong => '还不对，再点一次。';

  @override
  String get tutorialWell => '太棒了！';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '点击放置',
      'pair': '最多两个相邻',
      'lineFull': '星月各占一半',
      'constraint': '＝与×符号',
      'other': '准备好了！',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '每次点击格子都会变化：空 → 星星 → 月亮。在发光的格子里放一颗星星。',
      'pair': '同一行或同一列中不能有三个相同的符号相邻。卡住时，提示会帮你：点击下方的提示按钮。',
      'lineFull': '每行每列都有3颗星星和3个月亮。这一行误放了第四个月亮。撤销可以撤回你的上一步：点击撤销按钮。',
      'constraint':
          '用＝连接的格子相同，用×连接的格子不同。你的最后两步有错误。无误会把棋盘恢复到最后一次完全正确的状态：点击无误按钮。',
      'other': '每个谜题都只靠逻辑就能解开，无需猜测。每一关都有提示、撤销和无误陪着你。玩得开心！',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': '提示会显示下一步及原因：标记的两个月亮旁边不能再放第三个月亮。在发光的格子里放一颗星星。',
      'lineFull': '月亮已撤销。这一行已经有3个月亮了；最后一格该放什么？',
      'constraint': '错误的步骤已撤销。相邻的格子是月亮，中间有＝；发光的格子该放什么？',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => '助手与奖励';

  @override
  String helperRuleFree(int hints, int undos) {
    return '每关免费：提示$hints次，撤销$undos次。';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '每$every关首次完成时，可获得提示+$hints和撤销+$undos。';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return '免费次数和已有次数用完后，助手需要花费星尘：提示$hint，撤销$undo，无误$rewind。也可以在商店的助手页提前购买。';
  }

  @override
  String get helperRuleCheck => '无误不会重复检查同一个棋盘；再次使用前请先走一步新棋。';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return '首次完成新关卡可获得$reward星尘，不用提示再得+$bonus。挑战关卡奖励为$multiplier倍。';
  }

  @override
  String get statsTitle => '统计';

  @override
  String get statSolved => '已完成';

  @override
  String get statBest => '最佳用时';

  @override
  String get statAverage => '平均';

  @override
  String get statNoHints => '无提示完成';

  @override
  String get statLevel => '当前关卡';

  @override
  String get statTotal => '总用时';

  @override
  String get statHintsUsed => '使用的提示';

  @override
  String get statFewestMoves => '最少步数';

  @override
  String get statAverageMoves => '平均步数';

  @override
  String valueWithLevel(String value, int level) {
    return '$value（第$level关）';
  }

  @override
  String get newRecord => '新纪录！';

  @override
  String get record => '纪录';

  @override
  String get statsEmpty => '还没有完成的关卡。完成第一关后，统计数据会显示在这里。';

  @override
  String get rule1 => '在每个格子里放一颗星星或一个月亮。每次点击都会变化：空 → 星星 → 月亮 → 空。';

  @override
  String get rule2 => '同一行或同一列中，相同的符号最多只能两个相邻。';

  @override
  String get rule3 => '每行每列都有3颗星星和3个月亮。';

  @override
  String get rule4 => '用＝连接的格子必须相同，用×连接的格子必须不同。';

  @override
  String get rule5 => '每个谜题都只靠逻辑就能解开，无需猜测。卡住时，提示会告诉你下一步及原因。';

  @override
  String get hintThreeInARow => '三个相同的符号不能相邻。请改变一个标记的格子。';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return '每行每列必须有3颗星星和3个月亮。标记的这一$_temp0中这个符号太多了。';
  }

  @override
  String get hintSameBroken => '用＝连接的格子必须是相同的符号。';

  @override
  String get hintDifferentBroken => '用×连接的格子必须是不同的符号。';

  @override
  String get hintWrongCell => '标记的格子是错的。现在没有违反任何规则，但用这个符号谜题无法解开。请清除这个格子。';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '标记的格子必须是$_temp0。';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '这里有两个$_temp0相邻。不能有三个相连，所以标记的格子必须是$_temp1。';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '两个$_temp0之间只有一个空格。如果那里放$_temp1就会三个相连，所以标记的格子必须是$_temp2。';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '＝表示两个格子相同。相邻的格子是$_temp0，所以标记的格子也必须是$_temp1。';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '×表示两个格子不同。相邻的格子是$_temp0，所以标记的格子必须是$_temp1。';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '这一$_temp0已经有3个$_temp1了。其余格子必须是$_temp2。';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    String _temp2 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return '按规则填满这一$_temp0的每一种方法，都会在标记的格子里放$_temp1。把这一$_temp2的空格和符号放在一起想一想。';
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

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get subtitle => '星星與月亮的邏輯謎題';

  @override
  String get play => '開始';

  @override
  String get continueGame => '繼續';

  @override
  String get howToPlay => '玩法說明';

  @override
  String get ok => '好';

  @override
  String get back => '返回';

  @override
  String level(int n) {
    return '第$n關';
  }

  @override
  String playLevel(int n) {
    return '開始 · 第$n關';
  }

  @override
  String continueLevel(int n) {
    return '繼續 · 第$n關';
  }

  @override
  String get levels => '關卡';

  @override
  String get levelNotSolved => '尚未完成';

  @override
  String get levelNoRecord => '本關還沒有紀錄。再完成一次就會顯示在這裡。';

  @override
  String get recordTime => '最佳時間';

  @override
  String get recordMoves => '最少步數';

  @override
  String get recordNoHints => '無提示';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get cancel => '取消';

  @override
  String get abandonTitle => '未完成的關卡';

  @override
  String abandonBody(int unfinished, int next) {
    return '第$unfinished關尚未完成。要放棄它並開啟第$next關嗎？未完成關卡的進度將會遺失。';
  }

  @override
  String get challenge => '挑戰 ✦';

  @override
  String get challengeBody => '這一關需要多動動腦：可能需要同時觀察整行或整列。';

  @override
  String get time => '時間';

  @override
  String get moves => '步數';

  @override
  String get levelLabel => '關卡';

  @override
  String get hints => '提示';

  @override
  String get winTitle => '謎題已解開';

  @override
  String get nextLevel => '下一關';

  @override
  String get mainMenu => '主選單';

  @override
  String get hint => '提示';

  @override
  String get hintTitle => '提示';

  @override
  String get hintMistakeTitle => '有一處錯誤';

  @override
  String get applyHint => '放置';

  @override
  String get clearCell => '清除';

  @override
  String get close => '關閉';

  @override
  String get undo => '復原';

  @override
  String get restart => '重來';

  @override
  String get rewind => '無誤';

  @override
  String get dust => '星塵';

  @override
  String get token => '次數';

  @override
  String get free => '免費';

  @override
  String get shop => '商店';

  @override
  String get shopThemes => '主題';

  @override
  String get shopStars => '星星';

  @override
  String get shopMoons => '月亮';

  @override
  String get shopColors => '顏色';

  @override
  String get helpers => '幫手';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '提示',
      'undo': '復原',
      'other': '無誤',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '顯示下一步及原因；如果棋盤上有錯誤，先指出錯誤。',
      'undo': '復原你的上一步。',
      'other': '把棋盤恢復到最後一次完全正確的狀態，並復原之後的步驟。',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return '擁有：$n';
  }

  @override
  String get all => '全部';

  @override
  String get confirmPurchase => '購買';

  @override
  String buyHelpers(int count, String name, int price) {
    return '購買 · $name×$count · 星塵$price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '用$price星塵購買$name×$count？';
  }

  @override
  String helpersBought(int count, String name) {
    return '已新增$name×$count。';
  }

  @override
  String get colorFor => '顏色：';

  @override
  String get forStars => '星星';

  @override
  String get forMoons => '月亮';

  @override
  String get usedOnStars => '星星';

  @override
  String get usedOnMoons => '月亮';

  @override
  String usedOn(String where) {
    return '$where正在使用';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': '月亮',
      'other': '星星',
    });
    return '這個顏色正用於$_temp0。星星和月亮不能是同一種顏色。';
  }

  @override
  String get inventory => '背包';

  @override
  String get inUse => '使用中';

  @override
  String get owned => '已擁有';

  @override
  String get use => '使用';

  @override
  String buyFor(int price) {
    return '購買 · 星塵$price';
  }

  @override
  String get bought => '已購買並使用。';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return '外觀：$theme · $star（$starColor）· $moon（$moonColor）';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': '夜晚',
      'sunset': '日落',
      'ocean': '海洋',
      'forest': '森林',
      'lavender': '薰衣草',
      'aurora': '北極光',
      'desert': '沙漠',
      'glacier': '冰川',
      'nebula': '銀河',
      'coral': '珊瑚礁',
      'midnight': '午夜',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': '太陽',
      'nova': '閃爍',
      'polar': '北極星',
      'vega': '織女星',
      'halo': '光環',
      'aurora': '曙光',
      'comet': '彗星',
      'zenith': '天頂',
      'ember': '餘燼',
      'astra': '星辰',
      'lyra': '天琴',
      'sirius': '天狼星',
      'dawn': '黎明',
      'pulse': '脈動',
      'prism': '稜鏡',
      'cosmos': '宇宙',
      'flare': '火焰',
      'arctic': '霜凍',
      'lotus': '蓮花',
      'ion': '離子',
      'crown': '王冠',
      'echo': '回聲',
      'orbit': '軌道',
      'radiant': '光輝',
      'solstice': '至日',
      'mirage': '海市蜃樓',
      'nebula': '星雲',
      'photon': '光子',
      'celeste': '天空',
      'equinox': '分日',
      'lumen': '光',
      'quasar': '類星體',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': '新月',
      'dusk': '黃昏',
      'eclipse': '月食',
      'tide': '潮汐',
      'selene': '滿月',
      'noctis': '黑暗',
      'crescent': '隕坑',
      'velvet': '天鵝絨',
      'indigo': '夜藍',
      'twilight': '傍晚',
      'dream': '夢境',
      'misty': '朦朧',
      'opal': '蛋白石',
      'bluehour': '藍調時刻',
      'iris': '鳶尾',
      'astral': '星夜',
      'rosemoon': '玫瑰月',
      'coral': '珊瑚',
      'blush': '紅暈',
      'amethyst': '紫水晶',
      'lavender': '大理石',
      'marine': '大海',
      'lagoon': '小灣',
      'mint': '微風',
      'jade': '翡翠',
      'pearl': '珍珠',
      'frost': '白霜',
      'silver': '白銀',
      'cloud': '棉花',
      'moonstone': '月光石',
      'horizon': '地平線',
      'aether': '以太',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': '金色',
      'cb692f6': '紫色',
      'cfde047': '檸檬黃',
      'cfbbf24': '向日葵',
      'cf59e0b': '琥珀色',
      'cd97706': '蜂蜜色',
      'cfdba74': '桃色',
      'cfb923c': '橘色',
      'cf97316': '橙色',
      'cff8a5b': '鮭魚色',
      'cfb7185': '玫瑰色',
      'cfda4af': '粉撲色',
      'cf472b6': '粉紅',
      'cf0abfc': '蘭花紫',
      'ce879f9': '洋紅',
      'cd8b4fe': '丁香紫',
      'cc084fc': '紫水晶',
      'ca78bfa': '紫羅蘭',
      'c8b5cf6': '葡萄紫',
      'ca5b4fc': '雲色',
      'c818cf8': '長春花',
      'c7c83fd': '鳶尾藍',
      'c6366f1': '靛藍',
      'c93c5fd': '冰藍',
      'c60a5fa': '天藍',
      'c38bdf8': '海藍',
      'c0ea5e9': '藍寶石',
      'c67e8f9': '海藍寶石',
      'c22d3ee': '綠松石',
      'c5eead4': '水綠',
      'c2dd4bf': '潟湖',
      'c14b8a6': '青綠',
      'c6ee7b7': '薄荷',
      'c86efac': '嫩芽',
      'ca3e635': '青檸',
      'cbef264': '開心果',
      'cd9f99d': '茶綠',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '星塵加倍 · 觀看廣告';

  @override
  String dustAdOffer(int dust) {
    return '觀看廣告 +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '你獲得了$dust星塵。';
  }

  @override
  String rewardDoubled(int dust) {
    return '獎勵加倍：+$dust星塵。';
  }

  @override
  String get adUnavailable => '暫時無法載入廣告，請稍後再試。';

  @override
  String get privacyOptions => '隱私選項';

  @override
  String get notEnoughDust => '星塵不足。完成關卡即可獲得更多。';

  @override
  String get noMistakes => '沒有錯誤，你的棋盤進展順利。';

  @override
  String get alreadyChecked => '這個棋盤已經檢查過了。請先走一步新棋。';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '星塵$dust · 提示：$hintTokens · 復原：$undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return '提示+$hints，復原+$undos';
  }

  @override
  String get settings => '設定';

  @override
  String get sfxVolume => '音效';

  @override
  String get darkTheme => '深色主題';

  @override
  String get vibration => '震動';

  @override
  String get language => '語言';

  @override
  String get languageSoon => '即將推出';

  @override
  String get backToMenu => '返回主選單';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · 版本 $version';
  }

  @override
  String get tutorial => '教學';

  @override
  String get openTutorial => '開啟教學';

  @override
  String get skip => '略過';

  @override
  String get start => '開始';

  @override
  String get tutorialWrong => '還不對，再點一次。';

  @override
  String get tutorialWell => '太棒了！';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '點擊放置',
      'pair': '最多兩個相鄰',
      'lineFull': '星月各佔一半',
      'constraint': '＝與×符號',
      'other': '準備好了！',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '每次點擊格子都會變化：空 → 星星 → 月亮。在發光的格子裡放一顆星星。',
      'pair': '同一行或同一列中不能有三個相同的符號相鄰。卡住時，提示會幫你：點擊下方的提示按鈕。',
      'lineFull': '每行每列都有3顆星星和3個月亮。這一行誤放了第四個月亮。復原可以撤回你的上一步：點擊復原按鈕。',
      'constraint':
          '用＝連接的格子相同，用×連接的格子不同。你的最後兩步有錯誤。無誤會把棋盤恢復到最後一次完全正確的狀態：點擊無誤按鈕。',
      'other': '每個謎題都只靠邏輯就能解開，無需猜測。每一關都有提示、復原和無誤陪著你。玩得開心！',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': '提示會顯示下一步及原因：標記的兩個月亮旁邊不能再放第三個月亮。在發光的格子裡放一顆星星。',
      'lineFull': '月亮已復原。這一行已經有3個月亮了；最後一格該放什麼？',
      'constraint': '錯誤的步驟已復原。相鄰的格子是月亮，中間有＝；發光的格子該放什麼？',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => '幫手與獎勵';

  @override
  String helperRuleFree(int hints, int undos) {
    return '每關免費：提示$hints次，復原$undos次。';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '每$every關首次完成時，可獲得提示+$hints和復原+$undos。';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return '免費次數和已有次數用完後，幫手需要花費星塵：提示$hint，復原$undo，無誤$rewind。也可以在商店的幫手頁提前購買。';
  }

  @override
  String get helperRuleCheck => '無誤不會重複檢查同一個棋盤；再次使用前請先走一步新棋。';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return '首次完成新關卡可獲得$reward星塵，不用提示再得+$bonus。挑戰關卡獎勵為$multiplier倍。';
  }

  @override
  String get statsTitle => '統計';

  @override
  String get statSolved => '已完成';

  @override
  String get statBest => '最佳時間';

  @override
  String get statAverage => '平均';

  @override
  String get statNoHints => '無提示完成';

  @override
  String get statLevel => '目前關卡';

  @override
  String get statTotal => '總時間';

  @override
  String get statHintsUsed => '使用的提示';

  @override
  String get statFewestMoves => '最少步數';

  @override
  String get statAverageMoves => '平均步數';

  @override
  String valueWithLevel(String value, int level) {
    return '$value（第$level關）';
  }

  @override
  String get newRecord => '新紀錄！';

  @override
  String get record => '紀錄';

  @override
  String get statsEmpty => '還沒有完成的關卡。完成第一關後，統計資料會顯示在這裡。';

  @override
  String get rule1 => '在每個格子裡放一顆星星或一個月亮。每次點擊都會變化：空 → 星星 → 月亮 → 空。';

  @override
  String get rule2 => '同一行或同一列中，相同的符號最多只能兩個相鄰。';

  @override
  String get rule3 => '每行每列都有3顆星星和3個月亮。';

  @override
  String get rule4 => '用＝連接的格子必須相同，用×連接的格子必須不同。';

  @override
  String get rule5 => '每個謎題都只靠邏輯就能解開，無需猜測。卡住時，提示會告訴你下一步及原因。';

  @override
  String get hintThreeInARow => '三個相同的符號不能相鄰。請改變一個標記的格子。';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return '每行每列必須有3顆星星和3個月亮。標記的這一$_temp0中這個符號太多了。';
  }

  @override
  String get hintSameBroken => '用＝連接的格子必須是相同的符號。';

  @override
  String get hintDifferentBroken => '用×連接的格子必須是不同的符號。';

  @override
  String get hintWrongCell => '標記的格子是錯的。現在沒有違反任何規則，但用這個符號謎題無法解開。請清除這個格子。';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '標記的格子必須是$_temp0。';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '這裡有兩個$_temp0相鄰。不能有三個相連，所以標記的格子必須是$_temp1。';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '兩個$_temp0之間只有一個空格。如果那裡放$_temp1就會三個相連，所以標記的格子必須是$_temp2。';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '＝表示兩個格子相同。相鄰的格子是$_temp0，所以標記的格子也必須是$_temp1。';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '×表示兩個格子不同。相鄰的格子是$_temp0，所以標記的格子必須是$_temp1。';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星星', 'other': '月亮'});
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    return '這一$_temp0已經有3個$_temp1了。其餘格子必須是$_temp2。';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': '星星',
      'other': '月亮',
    });
    String _temp2 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return '按規則填滿這一$_temp0的每一種方法，都會在標記的格子裡放$_temp1。把這一$_temp2的空格和符號放在一起想一想。';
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
