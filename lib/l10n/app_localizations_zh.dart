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
  String get daily => '每日谜题';

  @override
  String dailyWithDifficulty(String difficulty) {
    return '每日谜题 · $difficulty';
  }

  @override
  String get continueDaily => '继续每日谜题';

  @override
  String todaysRanking(int rank) {
    return '今日排名 · 第$rank名';
  }

  @override
  String nextDailyIn(String time) {
    return '距新谜题 $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours小时$minutes分';
  }

  @override
  String get difficultyEasy => '简单';

  @override
  String get difficultyMedium => '中等';

  @override
  String get difficultyHard => '困难';

  @override
  String get dailyLabel => '每日';

  @override
  String get dailyStartBody => '只有第一次尝试才算数。离开谜题时计时会暂停。';

  @override
  String dailyHelpers(int hints, int undos) {
    return '本谜题的助手：提示 ×$hints，撤销 ×$undos。没有无误。';
  }

  @override
  String get dailyStart => '开始';

  @override
  String get dailyOfflineTitle => '无网络连接';

  @override
  String get dailyOfflineBody => '每日谜题需要网络连接。联网后请再试一次。';

  @override
  String get dailyNotReady => '今天的谜题还没准备好。请稍后再试。';

  @override
  String get dailyClosed => '这一天的谜题已关闭。下一个谜题在 00:00 UTC 开始。';

  @override
  String get dailyFailed => '出了点问题。请稍后再试。';

  @override
  String get dailyHelperUsedUp => '本次每日谜题中，这个助手已用完。';

  @override
  String get profileNameTitle => '昵称';

  @override
  String profileNameBody(int min, int max) {
    return '其他玩家会在排行榜上看到这个名字。$min–$max 个字母或数字，单词之间只能有一个空格。';
  }

  @override
  String get profileNameHint => '你的名字';

  @override
  String get profileNameInvalid => '这个名字不符合规则。';

  @override
  String get save => '保存';

  @override
  String get dailySending => '正在发送成绩…';

  @override
  String get dailySendFailed => '成绩发送失败。联网后会自动发送。';

  @override
  String get retry => '重试';

  @override
  String dailyYourRank(int rank, int players) {
    return '你的名次：$players 人中第 $rank 名';
  }

  @override
  String get leaderboard => '排行榜';

  @override
  String get leaderboardToday => '今天';

  @override
  String get leaderboardYesterday => '昨天';

  @override
  String get leaderboardNote => '每天 00:00 UTC 换日';

  @override
  String get leaderboardEmpty => '还没有人解开。';

  @override
  String get leaderboardNotPlayed => '你没有解开这一天的谜题。';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return '前三名奖励：$first / $second / $third 星尘';
  }

  @override
  String get streakTitle => '每日连胜';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return '冻结：$have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return '每天完成每日谜题，连胜就会增长。冻结可以保住错过的一天，但不会增加连胜天数。每 $week 天可获得 +$bonus 星尘。';
  }

  @override
  String streakFreezeRefill(int solves) {
    return '再完成 $solves 个每日谜题即可获得一个冻结。';
  }

  @override
  String get streakFreezeFull => '冻结已满。用掉一个后，新的冻结会开始积累。';

  @override
  String get prizeTitle => '恭喜！';

  @override
  String prizeBody(int rank, int dust) {
    return '你在昨天的每日谜题中获得第$rank名！+$dust 星尘';
  }

  @override
  String get freezeName => '连胜冻结';

  @override
  String freezeInfo(int max) {
    return '错过一天时保住你的每日连胜。最多可持有 $max 个。';
  }

  @override
  String get freezeBuy => '购买';

  @override
  String freezeConfirm(int price) {
    return '花 $price 星尘购买 1 个连胜冻结？';
  }

  @override
  String get freezeBought => '已购买连胜冻结。';

  @override
  String get profileName => '昵称';

  @override
  String get change => '更改';

  @override
  String freezeFull(int max) {
    return '最多只能持有 $max 个冻结。';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => '关联';

  @override
  String get linkedGooglePlay => '已关联';

  @override
  String get linkedGooglePlayDone =>
      '你的资料已关联到 Google Play。在新手机上也关联后，名字、连胜和进度都会一起带过来。';

  @override
  String get linkedGooglePlaySwitched => '已切换到此 Google Play 账号的资料。';

  @override
  String get linkFailed => '无法关联 Google Play。请重试。';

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
  String get unlinkTitle => '取消关联 Google Play？';

  @override
  String get unlinkBody =>
      '你的进度保留在这台手机上；云存档、名字和连胜保留在 Google Play 账号中。要切换账号，请先在 Play Games 应用中更换账号，然后在这里再次点按“关联”。';

  @override
  String get unlink => '取消关联';

  @override
  String get unlinkDone => '已取消关联 Google Play。';

  @override
  String get adFreeActive => '无广告';

  @override
  String get redeemCode => '使用兑换码';

  @override
  String get redeemCodeBody => '输入你收到的兑换码。每个兑换码每个账号只能使用一次。';

  @override
  String get redeem => '兑换';

  @override
  String get codeInvalid => '兑换码无效。请检查字母。';

  @override
  String get codeAlreadyUsed => '你已经使用过这个兑换码。';

  @override
  String get codeUsedUp => '这个兑换码的使用次数已满。';

  @override
  String get codeExpired => '这个兑换码已过期。';

  @override
  String get codeOffline => '使用兑换码需要网络连接。';

  @override
  String get codeRedeemed => '兑换成功';

  @override
  String codeRewardDust(int dust) {
    return '+$dust 星尘';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => '已移除广告';

  @override
  String codeRewardItem(String name) {
    return '新获得：$name';
  }

  @override
  String get codeRewardNothingNew => '这个兑换码的内容你都已拥有。';

  @override
  String get codeAdFreeLinkTip => '关联 Google Play（设置）后，换新手机也能免广告。';

  @override
  String get shopDust => '星尘';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString 星尘';
  }

  @override
  String dustBonus(int percent) {
    return '多送 $percent%';
  }

  @override
  String get removeAds => '移除广告';

  @override
  String get removeAdsBody => '关卡之间不再出现广告。保存在你的 Google 账号中，新手机上同样有效。';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '已添加 $dustString 星尘。';
  }

  @override
  String get storePending => '付款处理中。完成后会立即添加。';

  @override
  String get storeFailed => '购买未完成。请重试。';

  @override
  String get storeUnavailable => '目前无法购买。请确认已安装最新版 Google Play 商店。';

  @override
  String get dailyReminder => '每日提醒';

  @override
  String get reminderTitle => '新的每日谜题已就绪';

  @override
  String get reminderBody => '今天的谜题在等你。';

  @override
  String reminderBodyStreak(int count) {
    return '继续保持你的 $count 天连胜！';
  }

  @override
  String get reminderAskTitle => '明天提醒你？';

  @override
  String get reminderAskBody => '下一个每日谜题准备好时，我们可以发通知给你。你随时可以在设置中关闭。';

  @override
  String get reminderAskYes => '好，提醒我';

  @override
  String get reminderAskNo => '以后再说';

  @override
  String get reminderDenied => '此应用的通知已关闭。你可以在手机设置中开启。';

  @override
  String get cloudSaveTitle => '发现云存档';

  @override
  String get cloudSaveBody => '此 Google Play 账号中保存了其他进度。要保留哪一个？另一个将被替换。';

  @override
  String cloudSaveCloud(int level, int dust) {
    return '云端：第$level关 · $dust 星尘';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return '本机：第$level关 · $dust 星尘';
  }

  @override
  String get cloudSaveUseCloud => '云端';

  @override
  String get cloudSaveUsePhone => '本机';

  @override
  String cloudSaveRestored(int level) {
    return '已载入云存档：第$level关。';
  }

  @override
  String get deleteAccount => '删除我的账号';

  @override
  String get deleteAccountTitle => '删除你的账号？';

  @override
  String get deleteAccountBody =>
      '你的昵称、连胜、云存档和排行榜记录将被删除。关卡进度和星尘保留在这台手机上。此操作无法撤销。';

  @override
  String get deleteAccountDone => '你的账号已删除。';

  @override
  String get delete => '删除';

  @override
  String dailyServerError(String code) {
    return '服务器出了问题（$code）。请稍后再试。';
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
  String get daily => '每日謎題';

  @override
  String dailyWithDifficulty(String difficulty) {
    return '每日謎題 · $difficulty';
  }

  @override
  String get continueDaily => '繼續每日謎題';

  @override
  String todaysRanking(int rank) {
    return '今日排名 · 第$rank名';
  }

  @override
  String nextDailyIn(String time) {
    return '距新謎題 $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours小時$minutes分';
  }

  @override
  String get difficultyEasy => '簡單';

  @override
  String get difficultyMedium => '中等';

  @override
  String get difficultyHard => '困難';

  @override
  String get dailyLabel => '每日';

  @override
  String get dailyStartBody => '只有第一次嘗試才算數。離開謎題時計時會暫停。';

  @override
  String dailyHelpers(int hints, int undos) {
    return '本謎題的幫手：提示 ×$hints，復原 ×$undos。沒有無誤。';
  }

  @override
  String get dailyStart => '開始';

  @override
  String get dailyOfflineTitle => '沒有網路連線';

  @override
  String get dailyOfflineBody => '每日謎題需要網路連線。連上網路後請再試一次。';

  @override
  String get dailyNotReady => '今天的謎題還沒準備好。請稍後再試。';

  @override
  String get dailyClosed => '這一天的謎題已關閉。下一個謎題在 00:00 UTC 開始。';

  @override
  String get dailyFailed => '發生了一點問題。請稍後再試。';

  @override
  String get dailyHelperUsedUp => '本次每日謎題中，這個幫手已用完。';

  @override
  String get profileNameTitle => '暱稱';

  @override
  String profileNameBody(int min, int max) {
    return '其他玩家會在排行榜上看到這個名字。$min–$max 個字母或數字，單字之間只能有一個空格。';
  }

  @override
  String get profileNameHint => '你的名字';

  @override
  String get profileNameInvalid => '這個名字不符合規則。';

  @override
  String get save => '儲存';

  @override
  String get dailySending => '正在傳送成績…';

  @override
  String get dailySendFailed => '成績傳送失敗。連上網路後會自動傳送。';

  @override
  String get retry => '重試';

  @override
  String dailyYourRank(int rank, int players) {
    return '你的名次：$players 人中第 $rank 名';
  }

  @override
  String get leaderboard => '排行榜';

  @override
  String get leaderboardToday => '今天';

  @override
  String get leaderboardYesterday => '昨天';

  @override
  String get leaderboardNote => '每天 00:00 UTC 換日';

  @override
  String get leaderboardEmpty => '還沒有人解開。';

  @override
  String get leaderboardNotPlayed => '你沒有解開這一天的謎題。';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return '前三名獎勵：$first / $second / $third 星塵';
  }

  @override
  String get streakTitle => '每日連勝';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return '凍結：$have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return '每天完成每日謎題，連勝就會增長。凍結可以保住錯過的一天，但不會增加連勝天數。每 $week 天可獲得 +$bonus 星塵。';
  }

  @override
  String streakFreezeRefill(int solves) {
    return '再完成 $solves 個每日謎題即可獲得一個凍結。';
  }

  @override
  String get streakFreezeFull => '凍結已滿。用掉一個後，新的凍結會開始累積。';

  @override
  String get prizeTitle => '恭喜！';

  @override
  String prizeBody(int rank, int dust) {
    return '你在昨天的每日謎題中獲得第$rank名！+$dust 星塵';
  }

  @override
  String get freezeName => '連勝凍結';

  @override
  String freezeInfo(int max) {
    return '錯過一天時保住你的每日連勝。最多可持有 $max 個。';
  }

  @override
  String get freezeBuy => '購買';

  @override
  String freezeConfirm(int price) {
    return '花 $price 星塵購買 1 個連勝凍結？';
  }

  @override
  String get freezeBought => '已購買連勝凍結。';

  @override
  String get profileName => '暱稱';

  @override
  String get change => '變更';

  @override
  String freezeFull(int max) {
    return '最多只能持有 $max 個凍結。';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => '連結';

  @override
  String get linkedGooglePlay => '已連結';

  @override
  String get linkedGooglePlayDone =>
      '你的個人資料已連結到 Google Play。在新手機上也連結後，名字、連勝和進度都會一起帶過來。';

  @override
  String get linkedGooglePlaySwitched => '已切換到此 Google Play 帳號的個人資料。';

  @override
  String get linkFailed => '無法連結 Google Play。請重試。';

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
  String get unlinkTitle => '取消連結 Google Play？';

  @override
  String get unlinkBody =>
      '你的進度會保留在這支手機上；雲端存檔、名字和連勝保留在 Google Play 帳號中。若要切換帳號，請先在 Play Games 應用程式中更換帳號，然後在這裡再次輕觸「連結」。';

  @override
  String get unlink => '取消連結';

  @override
  String get unlinkDone => '已取消連結 Google Play。';

  @override
  String get adFreeActive => '無廣告';

  @override
  String get redeemCode => '使用兌換碼';

  @override
  String get redeemCodeBody => '輸入你收到的兌換碼。每個兌換碼每個帳號只能使用一次。';

  @override
  String get redeem => '兌換';

  @override
  String get codeInvalid => '兌換碼無效。請檢查字母。';

  @override
  String get codeAlreadyUsed => '你已經使用過這個兌換碼。';

  @override
  String get codeUsedUp => '這個兌換碼的使用次數已滿。';

  @override
  String get codeExpired => '這個兌換碼已過期。';

  @override
  String get codeOffline => '使用兌換碼需要網路連線。';

  @override
  String get codeRedeemed => '兌換成功';

  @override
  String codeRewardDust(int dust) {
    return '+$dust 星塵';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => '已移除廣告';

  @override
  String codeRewardItem(String name) {
    return '新獲得：$name';
  }

  @override
  String get codeRewardNothingNew => '這個兌換碼的內容你都已擁有。';

  @override
  String get codeAdFreeLinkTip => '連結 Google Play（設定）後，換新手機也能免廣告。';

  @override
  String get shopDust => '星塵';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString 星塵';
  }

  @override
  String dustBonus(int percent) {
    return '多送 $percent%';
  }

  @override
  String get removeAds => '移除廣告';

  @override
  String get removeAdsBody => '關卡之間不再出現廣告。保存在你的 Google 帳號中，新手機上同樣有效。';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '已新增 $dustString 星塵。';
  }

  @override
  String get storePending => '付款處理中。完成後會立即新增。';

  @override
  String get storeFailed => '購買未完成。請重試。';

  @override
  String get storeUnavailable => '目前無法購買。請確認已安裝最新版 Google Play 商店。';

  @override
  String get dailyReminder => '每日提醒';

  @override
  String get reminderTitle => '新的每日謎題已準備好';

  @override
  String get reminderBody => '今天的謎題在等你。';

  @override
  String reminderBodyStreak(int count) {
    return '繼續保持你的 $count 天連勝！';
  }

  @override
  String get reminderAskTitle => '明天提醒你？';

  @override
  String get reminderAskBody => '下一個每日謎題準備好時，我們可以傳送通知給你。你隨時可以在設定中關閉。';

  @override
  String get reminderAskYes => '好，提醒我';

  @override
  String get reminderAskNo => '以後再說';

  @override
  String get reminderDenied => '此應用程式的通知已關閉。你可以在手機設定中開啟。';

  @override
  String get cloudSaveTitle => '找到雲端存檔';

  @override
  String get cloudSaveBody => '此 Google Play 帳號中儲存了其他進度。要保留哪一個？另一個將被取代。';

  @override
  String cloudSaveCloud(int level, int dust) {
    return '雲端：第$level關 · $dust 星塵';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return '本機：第$level關 · $dust 星塵';
  }

  @override
  String get cloudSaveUseCloud => '雲端';

  @override
  String get cloudSaveUsePhone => '本機';

  @override
  String cloudSaveRestored(int level) {
    return '已載入雲端存檔：第$level關。';
  }

  @override
  String get deleteAccount => '刪除我的帳號';

  @override
  String get deleteAccountTitle => '刪除你的帳號？';

  @override
  String get deleteAccountBody =>
      '你的暱稱、連勝、雲端存檔和排行榜紀錄將被刪除。關卡進度和星塵會保留在這支手機上。此操作無法復原。';

  @override
  String get deleteAccountDone => '你的帳號已刪除。';

  @override
  String get delete => '刪除';

  @override
  String dailyServerError(String code) {
    return '伺服器發生問題（$code）。請稍後再試。';
  }
}
