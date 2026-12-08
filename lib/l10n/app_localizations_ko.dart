// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get subtitle => '별과 달의 논리 퍼즐';

  @override
  String get play => '플레이';

  @override
  String get continueGame => '계속하기';

  @override
  String get howToPlay => '게임 방법';

  @override
  String get ok => '확인';

  @override
  String get back => '뒤로';

  @override
  String level(int n) {
    return '레벨 $n';
  }

  @override
  String playLevel(int n) {
    return '플레이 · 레벨 $n';
  }

  @override
  String continueLevel(int n) {
    return '계속하기 · 레벨 $n';
  }

  @override
  String get levels => '레벨';

  @override
  String get levelNotSolved => '아직 풀지 않음';

  @override
  String get levelNoRecord => '이 레벨에는 아직 기록이 없습니다. 한 번 더 풀면 여기에 표시됩니다.';

  @override
  String get recordTime => '최고 기록';

  @override
  String get recordMoves => '최소 이동';

  @override
  String get recordNoHints => '힌트 없이';

  @override
  String get yes => '예';

  @override
  String get no => '아니요';

  @override
  String get cancel => '취소';

  @override
  String get abandonTitle => '진행 중인 레벨';

  @override
  String abandonBody(int unfinished, int next) {
    return '레벨 $unfinished이(가) 아직 끝나지 않았습니다. 이 레벨을 두고 레벨 $next을(를) 열까요? 진행 중인 레벨의 진행 상황은 사라집니다.';
  }

  @override
  String get challenge => '도전 ✦';

  @override
  String get challengeBody =>
      '이 레벨은 조금 더 생각이 필요합니다. 한 행이나 열 전체를 한꺼번에 봐야 할 수도 있어요.';

  @override
  String get time => '시간';

  @override
  String get moves => '이동';

  @override
  String get levelLabel => '레벨';

  @override
  String get hints => '힌트';

  @override
  String get winTitle => '퍼즐 완성';

  @override
  String get nextLevel => '다음 레벨';

  @override
  String get mainMenu => '메인 메뉴';

  @override
  String get hint => '힌트';

  @override
  String get hintTitle => '힌트';

  @override
  String get hintMistakeTitle => '실수가 있어요';

  @override
  String get applyHint => '놓기';

  @override
  String get clearCell => '지우기';

  @override
  String get close => '닫기';

  @override
  String get undo => '되돌리기';

  @override
  String get restart => '다시 시작';

  @override
  String get rewind => '노미스';

  @override
  String get dust => '별가루';

  @override
  String get token => '이용권';

  @override
  String get free => '무료';

  @override
  String get shop => '상점';

  @override
  String get shopThemes => '테마';

  @override
  String get shopStars => '별';

  @override
  String get shopMoons => '달';

  @override
  String get shopColors => '색상';

  @override
  String get helpers => '도우미';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '힌트',
      'undo': '되돌리기',
      'other': '노미스',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': '다음 수와 그 이유를 보여 줍니다. 판에 실수가 있으면 그것부터 알려 줍니다.',
      'undo': '마지막 수를 되돌립니다.',
      'other': '판을 마지막으로 완전히 맞았던 상태로 되돌리고 그 뒤의 수를 취소합니다.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return '보유: $n';
  }

  @override
  String get all => '전체';

  @override
  String get confirmPurchase => '구매';

  @override
  String buyHelpers(int count, String name, int price) {
    return '구매 · $name $count개 · 별가루 $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$name $count개를 별가루 $price에 구매할까요?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$name $count개가 추가되었습니다.';
  }

  @override
  String get colorFor => '색상:';

  @override
  String get forStars => '별';

  @override
  String get forMoons => '달';

  @override
  String get usedOnStars => '별';

  @override
  String get usedOnMoons => '달';

  @override
  String usedOn(String where) {
    return '$where에 사용 중';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {'moons': '달', 'other': '별'});
    return '이 색은 $_temp0에 사용 중입니다. 별과 달은 같은 색일 수 없습니다.';
  }

  @override
  String get inventory => '보관함';

  @override
  String get inUse => '사용 중';

  @override
  String get owned => '보유';

  @override
  String get use => '사용';

  @override
  String buyFor(int price) {
    return '구매 · 별가루 $price';
  }

  @override
  String get bought => '구매하여 사용 중입니다.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return '모양: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': '밤',
      'sunset': '노을',
      'ocean': '대양',
      'forest': '숲',
      'lavender': '라벤더',
      'aurora': '오로라',
      'desert': '사막',
      'glacier': '빙하',
      'nebula': '은하',
      'coral': '산호초',
      'midnight': '한밤중',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': '태양',
      'nova': '반짝임',
      'polar': '북극성',
      'vega': '직녀성',
      'halo': '후광',
      'aurora': '여명',
      'comet': '혜성',
      'zenith': '천정',
      'ember': '불씨',
      'astra': '아스트라',
      'lyra': '거문고',
      'sirius': '시리우스',
      'dawn': '새벽',
      'pulse': '맥박',
      'prism': '프리즘',
      'cosmos': '우주',
      'flare': '불꽃',
      'arctic': '서리',
      'lotus': '연꽃',
      'ion': '이온',
      'crown': '왕관',
      'echo': '메아리',
      'orbit': '궤도',
      'radiant': '광채',
      'solstice': '지점',
      'mirage': '신기루',
      'nebula': '성운',
      'photon': '광자',
      'celeste': '하늘',
      'equinox': '분점',
      'lumen': '빛',
      'quasar': '퀘이사',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': '초승달',
      'dusk': '땅거미',
      'eclipse': '월식',
      'tide': '조수',
      'selene': '보름달',
      'noctis': '어둠',
      'crescent': '분화구',
      'velvet': '벨벳',
      'indigo': '밤하늘 남색',
      'twilight': '저녁',
      'dream': '꿈',
      'misty': '안개',
      'opal': '오팔',
      'bluehour': '블루 아워',
      'iris': '붓꽃',
      'astral': '별밤',
      'rosemoon': '장미 달',
      'coral': '산호',
      'blush': '홍조',
      'amethyst': '자수정',
      'lavender': '대리석',
      'marine': '바다',
      'lagoon': '작은 만',
      'mint': '산들바람',
      'jade': '비취',
      'pearl': '진주',
      'frost': '서릿발',
      'silver': '은',
      'cloud': '솜',
      'moonstone': '월장석',
      'horizon': '지평선',
      'aether': '에테르',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': '금색',
      'cb692f6': '보라',
      'cfde047': '레몬',
      'cfbbf24': '해바라기',
      'cf59e0b': '호박색',
      'cd97706': '꿀색',
      'cfdba74': '복숭아',
      'cfb923c': '귤색',
      'cf97316': '주황',
      'cff8a5b': '연어색',
      'cfb7185': '장미색',
      'cfda4af': '파우더 핑크',
      'cf472b6': '분홍',
      'cf0abfc': '난초색',
      'ce879f9': '자홍',
      'cd8b4fe': '라일락',
      'cc084fc': '자수정',
      'ca78bfa': '제비꽃',
      'c8b5cf6': '포도색',
      'ca5b4fc': '구름',
      'c818cf8': '빙카',
      'c7c83fd': '붓꽃색',
      'c6366f1': '남색',
      'c93c5fd': '얼음 파랑',
      'c60a5fa': '하늘색',
      'c38bdf8': '바다색',
      'c0ea5e9': '사파이어',
      'c67e8f9': '아쿠아마린',
      'c22d3ee': '청록',
      'c5eead4': '물빛 초록',
      'c2dd4bf': '석호',
      'c14b8a6': '틸',
      'c6ee7b7': '민트',
      'c86efac': '새싹',
      'ca3e635': '라임',
      'cbef264': '피스타치오',
      'cd9f99d': '녹차',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '별가루 2배 · 광고 보기';

  @override
  String dustAdOffer(int dust) {
    return '광고 보기 +$dust';
  }

  @override
  String dustEarned(int dust) {
    return '별가루 +$dust을(를) 얻었습니다.';
  }

  @override
  String rewardDoubled(int dust) {
    return '보상 2배: 별가루 +$dust.';
  }

  @override
  String get adUnavailable => '지금은 광고를 불러올 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get privacyOptions => '개인정보 설정';

  @override
  String get notEnoughDust => '별가루가 부족합니다. 레벨을 풀어 더 모아 보세요.';

  @override
  String get noMistakes => '실수가 없어요. 잘 진행되고 있습니다.';

  @override
  String get alreadyChecked => '이 판은 이미 확인했습니다. 먼저 새로운 수를 두세요.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '별가루 $dust · 힌트: $hintTokens · 되돌리기: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return '힌트 +$hints, 되돌리기 +$undos';
  }

  @override
  String get settings => '설정';

  @override
  String get sfxVolume => '효과음';

  @override
  String get darkTheme => '다크 테마';

  @override
  String get vibration => '진동';

  @override
  String get language => '언어';

  @override
  String get languageSoon => '출시 예정';

  @override
  String get backToMenu => '메인 메뉴로';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · 버전 $version';
  }

  @override
  String get tutorial => '튜토리얼';

  @override
  String get openTutorial => '튜토리얼 열기';

  @override
  String get skip => '건너뛰기';

  @override
  String get start => '시작';

  @override
  String get tutorialWrong => '아직이에요. 한 번 더 탭하세요.';

  @override
  String get tutorialWell => '훌륭해요!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '탭해서 놓기',
      'pair': '나란히 최대 두 개',
      'lineFull': '별 절반, 달 절반',
      'constraint': '＝와 × 기호',
      'other': '준비 완료!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': '칸을 탭할 때마다 바뀝니다: 빈칸 → 별 → 달. 빛나는 칸에 별을 놓으세요.',
      'pair':
          '한 행이나 열에 같은 기호 세 개가 나란히 올 수 없습니다. 막히면 힌트가 도와줍니다. 아래의 힌트 버튼을 누르세요.',
      'lineFull': '모든 행과 열에는 별 3개와 달 3개가 있습니다. 이 행에 실수로 네 번째 달이 놓였습니다. 되돌리기는 마지막 수를 되돌립니다. 되돌리기 버튼을 누르세요.',
      'constraint': '＝로 이어진 칸은 같고, ×로 이어진 칸은 다릅니다. 마지막 두 수에 실수가 있습니다. 노미스는 판을 마지막으로 완전히 맞았던 상태로 되돌립니다. 노미스 버튼을 누르세요.',
      'other': '모든 퍼즐은 추측 없이 논리만으로 풀 수 있습니다. 힌트, 되돌리기, 노미스가 모든 레벨에서 함께합니다. 즐거운 시간 되세요!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': '힌트는 다음 수와 그 이유를 보여 줍니다. 표시된 두 달 옆에는 세 번째 달을 놓을 수 없습니다. 빛나는 칸에 별을 놓으세요.',
      'lineFull': '달을 되돌렸습니다. 이 행에는 이미 달이 3개 있어요. 마지막 칸에는 무엇이 들어갈까요?',
      'constraint': '잘못된 수를 되돌렸습니다. 옆 칸은 달이고 그 사이에 ＝가 있어요. 빛나는 칸에는 무엇이 들어갈까요?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => '도우미와 보상';

  @override
  String helperRuleFree(int hints, int undos) {
    return '레벨마다 무료: 힌트 $hints회, 되돌리기 $undos회.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$every레벨마다 처음 풀면 힌트 +$hints, 되돌리기 +$undos를 받습니다.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return '무료 횟수와 이용권을 다 쓰면 도우미는 별가루로 사용합니다: 힌트 $hint, 되돌리기 $undo, 노미스 $rewind. 상점의 도우미 탭에서 미리 살 수도 있습니다.';
  }

  @override
  String get helperRuleCheck =>
      '노미스는 같은 판을 두 번 확인하지 않습니다. 다시 쓰려면 먼저 새로운 수를 두세요.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return '새 레벨을 처음 풀면 별가루 $reward, 힌트 없이 풀면 +$bonus를 더 받습니다. 도전 레벨은 보상이 $multiplier배입니다.';
  }

  @override
  String get statsTitle => '통계';

  @override
  String get statSolved => '푼 레벨';

  @override
  String get statBest => '최고 기록';

  @override
  String get statAverage => '평균';

  @override
  String get statNoHints => '힌트 없이 푼 레벨';

  @override
  String get statLevel => '현재 레벨';

  @override
  String get statTotal => '총 시간';

  @override
  String get statHintsUsed => '사용한 힌트';

  @override
  String get statFewestMoves => '최소 이동';

  @override
  String get statAverageMoves => '평균 이동';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Lv$level)';
  }

  @override
  String get newRecord => '신기록!';

  @override
  String get record => '기록';

  @override
  String get statsEmpty => '아직 푼 레벨이 없습니다. 첫 레벨을 마치면 통계가 여기에 표시됩니다.';

  @override
  String get rule1 => '모든 칸에 별이나 달을 놓으세요. 탭할 때마다 바뀝니다: 빈칸 → 별 → 달 → 빈칸.';

  @override
  String get rule2 => '한 행이나 열에서 같은 기호는 최대 두 개까지만 나란히 올 수 있습니다.';

  @override
  String get rule3 => '모든 행과 열에는 별 3개와 달 3개가 있습니다.';

  @override
  String get rule4 => '＝로 이어진 칸은 같아야 하고, ×로 이어진 칸은 달라야 합니다.';

  @override
  String get rule5 =>
      '모든 퍼즐은 추측 없이 논리만으로 풀 수 있습니다. 막히면 힌트가 다음 수와 그 이유를 알려 줍니다.';

  @override
  String get hintThreeInARow => '같은 기호 세 개가 나란히 올 수 없습니다. 표시된 칸 중 하나를 바꾸세요.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '행', 'other': '열'});
    return '모든 행과 열에는 별 3개와 달 3개가 있어야 합니다. 표시된 $_temp0에 이 기호가 너무 많습니다.';
  }

  @override
  String get hintSameBroken => '＝로 이어진 칸은 같은 기호여야 합니다.';

  @override
  String get hintDifferentBroken => '×로 이어진 칸은 다른 기호여야 합니다.';

  @override
  String get hintWrongCell =>
      '표시된 칸이 틀렸습니다. 지금은 어떤 규칙도 어기지 않지만, 이 기호로는 퍼즐을 풀 수 없습니다. 칸을 지우세요.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '표시된 칸은 $_temp0이어야 합니다.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '별', 'other': '달'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '$_temp0 두 개가 나란히 있습니다. 세 개가 이어질 수 없으므로 표시된 칸은 $_temp1이어야 합니다.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '별', 'other': '달'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '별', 'other': '달'});
    String _temp2 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '$_temp0 두 개 사이에 빈칸이 하나뿐입니다. 거기에 $_temp1을 놓으면 세 개가 이어지므로 표시된 칸은 $_temp2이어야 합니다.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '＝는 두 칸이 같다는 뜻입니다. 옆 칸이 $_temp0이므로 표시된 칸도 $_temp1이어야 합니다.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {'star': '별', 'other': '달'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '×는 두 칸이 다르다는 뜻입니다. 옆 칸이 $_temp0이므로 표시된 칸은 $_temp1이어야 합니다.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '행', 'other': '열'});
    String _temp1 = intl.Intl.selectLogic(other, {'star': '별', 'other': '달'});
    String _temp2 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    return '이 $_temp0에는 이미 $_temp1이 3개 있습니다. 나머지 칸은 $_temp2이어야 합니다.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {'row': '행', 'other': '열'});
    String _temp1 = intl.Intl.selectLogic(symbol, {'star': '별', 'other': '달'});
    String _temp2 = intl.Intl.selectLogic(line, {'row': '행', 'other': '열'});
    return '이 $_temp0을 규칙대로 채우는 모든 방법에서 표시된 칸은 $_temp1이 됩니다. $_temp2의 빈칸과 기호를 함께 생각해 보세요.';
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
