// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get subtitle => '星と月のロジックパズル';

  @override
  String get play => 'プレイ';

  @override
  String get continueGame => '続ける';

  @override
  String get howToPlay => '遊び方';

  @override
  String get ok => 'OK';

  @override
  String get back => '戻る';

  @override
  String level(int n) {
    return 'レベル$n';
  }

  @override
  String playLevel(int n) {
    return 'プレイ · レベル$n';
  }

  @override
  String continueLevel(int n) {
    return '続ける · レベル$n';
  }

  @override
  String get levels => 'レベル一覧';

  @override
  String get levelNotSolved => '未クリア';

  @override
  String get levelNoRecord => 'このレベルの記録はまだありません。もう一度解くとここに表示されます。';

  @override
  String get recordTime => 'ベストタイム';

  @override
  String get recordMoves => '最少手数';

  @override
  String get recordNoHints => 'ヒントなし';

  @override
  String get yes => 'はい';

  @override
  String get no => 'いいえ';

  @override
  String get cancel => 'キャンセル';

  @override
  String get abandonTitle => '途中のレベル';

  @override
  String abandonBody(int unfinished, int next) {
    return 'レベル$unfinishedが途中です。中断してレベル$nextを開きますか？途中のレベルの進行状況は失われます。';
  }

  @override
  String get challenge => 'チャレンジ ✦';

  @override
  String get challengeBody => 'このレベルは少し考えが必要です。行や列全体を一度に見る必要があるかもしれません。';

  @override
  String get time => 'タイム';

  @override
  String get moves => '手数';

  @override
  String get levelLabel => 'レベル';

  @override
  String get hints => 'ヒント';

  @override
  String get winTitle => 'クリア！';

  @override
  String get nextLevel => '次のレベル';

  @override
  String get mainMenu => 'メインメニュー';

  @override
  String get hint => 'ヒント';

  @override
  String get hintTitle => 'ヒント';

  @override
  String get hintMistakeTitle => '間違いがあります';

  @override
  String get applyHint => '置く';

  @override
  String get clearCell => '消す';

  @override
  String get close => '閉じる';

  @override
  String get undo => '元に戻す';

  @override
  String get restart => 'やり直し';

  @override
  String get rewind => 'ノーミス';

  @override
  String get dust => '星くず';

  @override
  String get token => 'チケット';

  @override
  String get free => '無料';

  @override
  String get shop => 'ショップ';

  @override
  String get shopThemes => 'テーマ';

  @override
  String get shopStars => '星';

  @override
  String get shopMoons => '月';

  @override
  String get shopColors => 'カラー';

  @override
  String get helpers => 'お助け';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'ヒント',
      'undo': '元に戻す',
      'other': 'ノーミス',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '次の一手とその理由を示します。盤面に間違いがあれば、まずそれを示します。',
      'undo': '最後の一手を取り消します。',
      'other': '盤面を最後に完全に正しかった状態に戻し、その後の手を取り消します。',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return '所持：$n';
  }

  @override
  String get all => 'すべて';

  @override
  String get confirmPurchase => '購入';

  @override
  String buyHelpers(int count, String name, int price) {
    return '購入 · $name×$count · 星くず$price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$name×$countを星くず$priceで購入しますか？';
  }

  @override
  String helpersBought(int count, String name) {
    return '$name×$countを追加しました。';
  }

  @override
  String get colorFor => 'カラー：';

  @override
  String get forStars => '星';

  @override
  String get forMoons => '月';

  @override
  String get usedOnStars => '星';

  @override
  String get usedOnMoons => '月';

  @override
  String usedOn(String where) {
    return '$whereで使用中';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {'moons': '月', 'other': '星'});
    return 'この色は$_temp0で使用中です。星と月を同じ色にはできません。';
  }

  @override
  String get inventory => '持ち物';

  @override
  String get inUse => '使用中';

  @override
  String get owned => '所持';

  @override
  String get use => '使う';

  @override
  String buyFor(int price) {
    return '購入 · 星くず$price';
  }

  @override
  String get bought => '購入して使用中です。';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return '見た目：$theme · $star（$starColor）· $moon（$moonColor）';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': '夜',
      'sunset': '夕焼け',
      'ocean': '大海原',
      'forest': '森',
      'lavender': 'ラベンダー',
      'aurora': 'オーロラ',
      'desert': '砂漠',
      'glacier': '氷河',
      'nebula': '銀河',
      'coral': 'サンゴ礁',
      'midnight': '真夜中',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': '太陽',
      'nova': 'きらめき',
      'polar': '北極星',
      'vega': 'ベガ',
      'halo': '後光',
      'aurora': '東雲',
      'comet': '彗星',
      'zenith': '天頂',
      'ember': '残り火',
      'astra': 'アストラ',
      'lyra': '竪琴',
      'sirius': 'シリウス',
      'dawn': '夜明け',
      'pulse': '鼓動',
      'prism': 'プリズム',
      'cosmos': '宇宙',
      'flare': '炎',
      'arctic': '霜',
      'lotus': '蓮',
      'ion': 'イオン',
      'crown': '王冠',
      'echo': 'こだま',
      'orbit': '軌道',
      'radiant': '輝き',
      'solstice': '至点',
      'mirage': '蜃気楼',
      'nebula': '星雲',
      'photon': '光子',
      'celeste': '空',
      'equinox': '分点',
      'lumen': '光',
      'quasar': 'クエーサー',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': '三日月',
      'dusk': 'たそがれ',
      'eclipse': '月食',
      'tide': '潮',
      'selene': '満月',
      'noctis': '闇',
      'crescent': 'クレーター',
      'velvet': 'ベルベット',
      'indigo': '夜空の藍',
      'twilight': '宵',
      'dream': '夢',
      'misty': 'おぼろ',
      'opal': 'オパール',
      'bluehour': 'ブルーアワー',
      'iris': 'アイリス',
      'astral': '星月夜',
      'rosemoon': 'ローズムーン',
      'coral': '珊瑚',
      'blush': 'ほの紅',
      'amethyst': 'アメジスト',
      'lavender': '大理石',
      'marine': '海',
      'lagoon': '入り江',
      'mint': 'そよ風',
      'jade': '翡翠',
      'pearl': '真珠',
      'frost': '霜柱',
      'silver': '銀',
      'cloud': '綿',
      'moonstone': 'ムーンストーン',
      'horizon': '地平線',
      'aether': 'エーテル',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': '金色',
      'cb692f6': '紫',
      'cfde047': 'レモン',
      'cfbbf24': 'ひまわり',
      'cf59e0b': '琥珀',
      'cd97706': 'はちみつ',
      'cfdba74': 'ピーチ',
      'cfb923c': 'みかん',
      'cf97316': 'オレンジ',
      'cff8a5b': 'サーモン',
      'cfb7185': 'ローズ',
      'cfda4af': 'パウダーピンク',
      'cf472b6': 'ピンク',
      'cf0abfc': 'オーキッド',
      'ce879f9': 'フューシャ',
      'cd8b4fe': 'ライラック',
      'cc084fc': 'アメジスト',
      'ca78bfa': 'すみれ',
      'c8b5cf6': 'ぶどう',
      'ca5b4fc': '雲',
      'c818cf8': 'ペリウィンクル',
      'c7c83fd': 'アイリス',
      'c6366f1': '藍',
      'c93c5fd': 'アイスブルー',
      'c60a5fa': '空色',
      'c38bdf8': '海',
      'c0ea5e9': 'サファイア',
      'c67e8f9': 'アクアマリン',
      'c22d3ee': 'ターコイズ',
      'c5eead4': '水緑',
      'c2dd4bf': 'ラグーン',
      'c14b8a6': 'ティール',
      'c6ee7b7': 'ミント',
      'c86efac': '新芽',
      'ca3e635': 'ライム',
      'cbef264': 'ピスタチオ',
      'cd9f99d': '抹茶',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '星くず2倍 · 広告を見る';

  @override
  String dustAdOffer(int dust) {
    return '広告を見る +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '星くずを+$dust獲得しました。';
  }

  @override
  String rewardDoubled(int dust) {
    return '報酬が2倍に：星くず+$dust。';
  }

  @override
  String get adUnavailable => '広告を読み込めませんでした。少し時間をおいてお試しください。';

  @override
  String get privacyOptions => 'プライバシー設定';

  @override
  String get notEnoughDust => '星くずが足りません。レベルを解いて集めましょう。';

  @override
  String get noMistakes => '間違いはありません。順調です。';

  @override
  String get alreadyChecked => 'この盤面はチェック済みです。まず新しい手を打ってください。';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '星くず$dust · ヒント：$hintTokens · 元に戻す：$undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'ヒント+$hints、元に戻す+$undos';
  }

  @override
  String get settings => '設定';

  @override
  String get sfxVolume => '効果音';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get vibration => 'バイブレーション';

  @override
  String get language => '言語';

  @override
  String get languageSoon => '近日公開';

  @override
  String get backToMenu => 'メインメニューに戻る';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · バージョン $version';
  }

  @override
  String get tutorial => 'チュートリアル';

  @override
  String get openTutorial => 'チュートリアルを開く';

  @override
  String get skip => 'スキップ';

  @override
  String get start => 'スタート';

  @override
  String get tutorialWrong => 'まだです。もう一度タップしてください。';

  @override
  String get tutorialWell => 'すばらしい！';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'タップして置く',
      'pair': '並べられるのは2つまで',
      'lineFull': '星と月は半分ずつ',
      'constraint': '＝と×の記号',
      'other': '準備完了！',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'マスをタップするたびに 空 → 星 → 月 と変わります。光っているマスに星を置きましょう。',
      'pair': '行や列で同じ記号を3つ並べることはできません。迷ったらヒントが助けてくれます。下のヒントボタンを押してください。',
      'lineFull': 'どの行と列にも星が3つ、月が3つあります。この行には間違って4つ目の月が置かれています。元に戻すで最後の一手を取り消せます。元に戻すボタンを押してください。',
      'constraint': '＝でつながったマスは同じ、×でつながったマスは違う記号です。最後の2手に間違いがあります。ノーミスは盤面を最後に完全に正しかった状態に戻します。ノーミスボタンを押してください。',
      'other': 'どのパズルも推測なしで、論理だけで解けます。ヒント、元に戻す、ノーミスはどのレベルでも使えます。楽しんでください！',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'ヒントは次の一手とその理由を示します。印の付いた2つの月の隣に3つ目の月は置けません。光っているマスに星を置きましょう。',
      'lineFull': '月を取り消しました。この行にはすでに月が3つあります。最後のマスには何が入るでしょう？',
      'constraint': '間違った手を取り消しました。隣のマスは月で、間に＝があります。光っているマスには何が入るでしょう？',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'お助けと報酬';

  @override
  String helperRuleFree(int hints, int undos) {
    return '各レベルで無料：ヒント$hints回、元に戻す$undos回。';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$everyレベルごとに、初めて解くとヒント+$hints、元に戻す+$undosがもらえます。';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return '無料分とチケットがなくなると、お助けは星くずで使えます：ヒント$hint、元に戻す$undo、ノーミス$rewind。ショップのお助けタブで先に買うこともできます。';
  }

  @override
  String get helperRuleCheck => 'ノーミスは同じ盤面を2回チェックしません。もう一度使うには新しい手を打ってください。';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return '新しいレベルを初めて解くと星くず$reward、ヒントなしならさらに+$bonus。チャレンジレベルでは報酬が$multiplier倍です。';
  }

  @override
  String get statsTitle => '統計';

  @override
  String get statSolved => 'クリア数';

  @override
  String get statBest => 'ベストタイム';

  @override
  String get statAverage => '平均';

  @override
  String get statNoHints => 'ヒントなしクリア';

  @override
  String get statLevel => '現在のレベル';

  @override
  String get statTotal => '合計時間';

  @override
  String get statHintsUsed => '使ったヒント';

  @override
  String get statFewestMoves => '最少手数';

  @override
  String get statAverageMoves => '平均手数';

  @override
  String valueWithLevel(String value, int level) {
    return '$value（Lv$level）';
  }

  @override
  String get newRecord => '新記録！';

  @override
  String get record => '記録';

  @override
  String get statsEmpty => 'まだクリアしたレベルはありません。最初のレベルをクリアすると統計がここに表示されます。';

  @override
  String get rule1 => 'すべてのマスに星か月を置きます。タップするたびに 空 → 星 → 月 → 空 と変わります。';

  @override
  String get rule2 => '行や列で同じ記号が並べられるのは2つまでです。';

  @override
  String get rule3 => 'どの行と列にも星が3つ、月が3つあります。';

  @override
  String get rule4 => '＝でつながったマスは同じ記号、×でつながったマスは違う記号です。';

  @override
  String get rule5 => 'どのパズルも推測なしで、論理だけで解けます。迷ったらヒントが次の一手とその理由を教えてくれます。';

  @override
  String get hintThreeInARow => '同じ記号を3つ並べることはできません。印の付いたマスのどれかを変えてください。';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return 'どの行と列にも星が3つ、月が3つ必要です。印の付いた$_temp0にはこの記号が多すぎます。';
  }

  @override
  String get hintSameBroken => '＝でつながったマスは同じ記号でなければなりません。';

  @override
  String get hintDifferentBroken => '×でつながったマスは違う記号でなければなりません。';

  @override
  String get hintWrongCell =>
      '印の付いたマスは間違いです。今はどのルールにも反していませんが、この記号ではパズルが解けません。マスを消してください。';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return '印の付いたマスは$_temp0です。';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星', 'other': '月'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return '$_temp0が2つ並んでいます。3つ並べることはできないので、印の付いたマスは$_temp1です。';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星', 'other': '月'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星', 'other': '月'});
    String _temp2 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return '2つの$_temp0の間に空きマスが1つだけあります。そこに$_temp1を置くと3つ並んでしまうので、印の付いたマスは$_temp2です。';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return '＝は2つのマスが同じという意味です。隣が$_temp0なので、印の付いたマスも$_temp1です。';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '星', 'other': '月'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return '×は2つのマスが違うという意味です。隣が$_temp0なので、印の付いたマスは$_temp1です。';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '星', 'other': '月'});
    String _temp2 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    return 'この$_temp0にはすでに$_temp1が3つあります。残りのマスは$_temp2です。';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '星', 'other': '月'});
    String _temp2 = intl.Intl.selectLogic(line, {'row': '行', 'other': '列'});
    return 'この$_temp0をルール通りに埋めるどの方法でも、印の付いたマスは$_temp1になります。$_temp2の空きマスと記号をまとめて考えてみましょう。';
  }

  @override
  String get daily => 'デイリーパズル';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'デイリーパズル · $difficulty';
  }

  @override
  String get continueDaily => 'デイリーパズルを続ける';

  @override
  String todaysRanking(int rank) {
    return '今日の順位 · $rank位';
  }

  @override
  String nextDailyIn(String time) {
    return '次のパズルまで $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String get difficultyEasy => 'かんたん';

  @override
  String get difficultyMedium => 'ふつう';

  @override
  String get difficultyHard => 'むずかしい';

  @override
  String get dailyLabel => 'デイリー';

  @override
  String get dailyStartBody => '最初の挑戦だけが記録されます。パズルから離れている間は時計が止まります。';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'このパズルのお助け：ヒント ×$hints、元に戻す ×$undos。ノーミスはありません。';
  }

  @override
  String get dailyStart => 'スタート';

  @override
  String get dailyOfflineTitle => 'インターネット接続なし';

  @override
  String get dailyOfflineBody =>
      'デイリーパズルにはインターネット接続が必要です。オンラインになったらもう一度お試しください。';

  @override
  String get dailyNotReady => '今日のパズルはまだ準備中です。少し後でもう一度お試しください。';

  @override
  String get dailyClosed => 'この日のパズルは終了しました。次のパズルは00:00 UTCに始まります。';

  @override
  String get dailyFailed => '問題が発生しました。少し後でもう一度お試しください。';

  @override
  String get dailyHelperUsedUp => '今日のパズルでは、このお助けを使い切りました。';

  @override
  String get profileNameTitle => 'プロフィール名';

  @override
  String profileNameBody(int min, int max) {
    return 'この名前はランキングでほかの人に表示されます。$min–$max文字の文字か数字で、単語の間の空白は1つだけです。';
  }

  @override
  String get profileNameHint => 'あなたの名前';

  @override
  String get profileNameInvalid => 'この名前はルールに合っていません。';

  @override
  String get save => '保存';

  @override
  String get dailySending => '結果を送信中…';

  @override
  String get dailySendFailed => '結果を送信できませんでした。オンラインになったら送信されます。';

  @override
  String get retry => 'もう一度';

  @override
  String dailyYourRank(int rank, int players) {
    return 'あなたの順位：$players人中$rank位';
  }

  @override
  String get leaderboard => 'ランキング';

  @override
  String get leaderboardToday => '今日';

  @override
  String get leaderboardYesterday => '昨日';

  @override
  String get leaderboardNote => '日付は00:00 UTCに変わります';

  @override
  String get leaderboardEmpty => 'まだ誰も解いていません。';

  @override
  String get leaderboardNotPlayed => 'この日のパズルは解いていません。';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return '上位3人への賞品：星くず $first / $second / $third';
  }

  @override
  String get streakTitle => 'デイリー連続記録';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n日');
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'フリーズ：$have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return '毎日デイリーパズルを解くと連続記録が伸びます。フリーズは解き逃した日を守りますが、連続記録には加算されません。$week日ごとに星くず+$bonusがもらえます。';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'あと$solves回デイリーパズルを解くとフリーズがもらえます。';
  }

  @override
  String get streakFreezeFull => 'フリーズは満タンです。1つ使うと、新しいフリーズがたまり始めます。';

  @override
  String get prizeTitle => 'おめでとうございます！';

  @override
  String prizeBody(int rank, int dust) {
    return '昨日のデイリーパズルで$rank位になりました！星くず+$dust';
  }

  @override
  String get freezeName => '連続記録フリーズ';

  @override
  String freezeInfo(int max) {
    return '1日解き逃しても連続記録を守ります。最大$max個まで持てます。';
  }

  @override
  String get freezeBuy => '購入';

  @override
  String freezeConfirm(int price) {
    return '連続記録フリーズ1つを星くず$priceで購入しますか？';
  }

  @override
  String get freezeBought => '連続記録フリーズを購入しました。';

  @override
  String get profileName => 'プロフィール名';

  @override
  String get change => '変更';

  @override
  String freezeFull(int max) {
    return 'フリーズは最大$max個までしか持てません。';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => '連携';

  @override
  String get linkedGooglePlay => '連携済み';

  @override
  String get linkedGooglePlayDone =>
      'プロフィールをGoogle Playに連携しました。新しいスマホでも連携すると、名前、連続記録、進行状況を引き継げます。';

  @override
  String get linkedGooglePlaySwitched => 'このGoogle Playアカウントのプロフィールに切り替えました。';

  @override
  String get linkFailed => 'Google Playに連携できませんでした。もう一度お試しください。';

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
  String get unlinkTitle => 'Google Playの連携を解除しますか？';

  @override
  String get unlinkBody =>
      '進行状況はこのスマホに残り、クラウドセーブ、名前、連続記録はGoogle Playアカウントに残ります。アカウントを切り替えるには、まずPlay Gamesアプリでアカウントを変更し、ここでもう一度「連携」をタップしてください。';

  @override
  String get unlink => '連携解除';

  @override
  String get unlinkDone => 'Google Playの連携を解除しました。';

  @override
  String get adFreeActive => '広告なし';

  @override
  String get redeemCode => 'コードを使う';

  @override
  String get redeemCodeBody => '受け取ったコードを入力してください。各コードは1アカウントにつき1回だけ使えます。';

  @override
  String get redeem => '使う';

  @override
  String get codeInvalid => 'このコードは無効です。文字を確認してください。';

  @override
  String get codeAlreadyUsed => 'このコードはすでに使用済みです。';

  @override
  String get codeUsedUp => 'このコードは使用上限に達しました。';

  @override
  String get codeExpired => 'このコードは有効期限が切れています。';

  @override
  String get codeOffline => 'コードを使うにはインターネット接続が必要です。';

  @override
  String get codeRedeemed => 'コードを使いました';

  @override
  String codeRewardDust(int dust) {
    return '星くず+$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => '広告を削除しました';

  @override
  String codeRewardItem(String name) {
    return '新着：$name';
  }

  @override
  String get codeRewardNothingNew => 'このコードでもらえるものはすべて持っています。';

  @override
  String get codeAdFreeLinkTip => 'Google Playに連携すると（設定）、新しいスマホでも広告なしで遊べます。';

  @override
  String get shopDust => '星くず';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '星くず$dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent%お得';
  }

  @override
  String get removeAds => '広告を削除';

  @override
  String get removeAdsBody =>
      'レベル間の広告が表示されなくなります。Googleアカウントに残るので、新しいスマホでも有効です。';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '星くず$dustStringを追加しました。';
  }

  @override
  String get storePending => '支払い待ちです。完了しだい追加されます。';

  @override
  String get storeFailed => '購入できませんでした。もう一度お試しください。';

  @override
  String get storeUnavailable =>
      '現在、購入できません。Google Playストアがインストールされ、最新であることを確認してください。';

  @override
  String get dailyReminder => 'デイリー通知';

  @override
  String get reminderTitle => '新しいデイリーパズルが登場しました';

  @override
  String get reminderBody => '今日のパズルが待っています。';

  @override
  String reminderBodyStreak(int count) {
    return '$count日の連続記録をつなげよう！';
  }

  @override
  String get reminderAskTitle => '明日お知らせしますか？';

  @override
  String get reminderAskBody => '次のデイリーパズルの準備ができたら通知を送れます。設定からいつでもオフにできます。';

  @override
  String get reminderAskYes => 'はい、お知らせして';

  @override
  String get reminderAskNo => '今はしない';

  @override
  String get reminderDenied => 'このアプリの通知はオフになっています。スマホの設定で許可できます。';

  @override
  String get cloudSaveTitle => 'クラウドセーブが見つかりました';

  @override
  String get cloudSaveBody =>
      'このGoogle Playアカウントには別の進行状況が保存されています。どちらを残しますか？もう一方は上書きされます。';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'クラウド：レベル$level · 星くず$dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'このスマホ：レベル$level · 星くず$dust';
  }

  @override
  String get cloudSaveUseCloud => 'クラウド';

  @override
  String get cloudSaveUsePhone => 'このスマホ';

  @override
  String cloudSaveRestored(int level) {
    return 'クラウドセーブを読み込みました：レベル$level。';
  }

  @override
  String get deleteAccount => 'アカウントを削除';

  @override
  String get deleteAccountTitle => 'アカウントを削除しますか？';

  @override
  String get deleteAccountBody =>
      'プロフィール名、連続記録、クラウドセーブ、ランキングの記録が削除されます。レベルの進行状況と星くずはこのスマホに残ります。この操作は元に戻せません。';

  @override
  String get deleteAccountDone => 'アカウントを削除しました。';

  @override
  String get delete => '削除';

  @override
  String dailyServerError(String code) {
    return 'サーバーで問題が発生しました（$code）。少し後でもう一度お試しください。';
  }
}
