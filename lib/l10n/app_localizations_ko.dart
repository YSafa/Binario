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
  String get daily => '일일 퍼즐';

  @override
  String dailyWithDifficulty(String difficulty) {
    return '일일 퍼즐 · $difficulty';
  }

  @override
  String get continueDaily => '일일 퍼즐 계속하기';

  @override
  String todaysRanking(int rank) {
    return '오늘의 순위 · $rank위';
  }

  @override
  String nextDailyIn(String time) {
    return '새 퍼즐까지 $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours시간 $minutes분';
  }

  @override
  String get difficultyEasy => '쉬움';

  @override
  String get difficultyMedium => '보통';

  @override
  String get difficultyHard => '어려움';

  @override
  String get dailyLabel => '일일';

  @override
  String get dailyStartBody => '첫 번째 시도만 인정됩니다. 퍼즐을 떠나 있는 동안에는 시간이 멈춥니다.';

  @override
  String dailyHelpers(int hints, int undos) {
    return '이 퍼즐의 도우미: 힌트 ×$hints, 되돌리기 ×$undos. 노미스는 없습니다.';
  }

  @override
  String get dailyStart => '시작';

  @override
  String get dailyOfflineTitle => '인터넷 연결 없음';

  @override
  String get dailyOfflineBody => '일일 퍼즐은 인터넷 연결이 필요합니다. 온라인이 되면 다시 시도해 주세요.';

  @override
  String get dailyNotReady => '오늘의 퍼즐이 아직 준비되지 않았습니다. 조금 뒤에 다시 시도해 주세요.';

  @override
  String get dailyClosed => '이날의 퍼즐은 마감되었습니다. 다음 퍼즐은 00:00 UTC에 시작됩니다.';

  @override
  String get dailyFailed => '문제가 발생했습니다. 조금 뒤에 다시 시도해 주세요.';

  @override
  String get dailyHelperUsedUp => '오늘의 퍼즐에서 이 도우미를 모두 사용했습니다.';

  @override
  String get profileNameTitle => '프로필 이름';

  @override
  String profileNameBody(int min, int max) {
    return '다른 사람들이 순위표에서 이 이름을 봅니다. 글자 또는 숫자 $min–$max자이며, 단어 사이에는 공백 한 칸만 넣을 수 있습니다.';
  }

  @override
  String get profileNameHint => '내 이름';

  @override
  String get profileNameInvalid => '이 이름은 규칙에 맞지 않습니다.';

  @override
  String get save => '저장';

  @override
  String get dailySending => '결과를 보내는 중…';

  @override
  String get dailySendFailed => '결과를 보내지 못했습니다. 온라인이 되면 전송됩니다.';

  @override
  String get retry => '다시 시도';

  @override
  String dailyYourRank(int rank, int players) {
    return '내 순위: $players명 중 $rank위';
  }

  @override
  String get leaderboard => '순위표';

  @override
  String get leaderboardToday => '오늘';

  @override
  String get leaderboardYesterday => '어제';

  @override
  String get leaderboardNote => '날짜는 00:00 UTC에 바뀝니다';

  @override
  String get leaderboardEmpty => '아직 아무도 풀지 않았습니다.';

  @override
  String get leaderboardNotPlayed => '이날의 퍼즐을 풀지 않았습니다.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return '상위 3명 상품: 별가루 $first / $second / $third';
  }

  @override
  String get streakTitle => '일일 연속 기록';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n일');
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return '프리즈: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return '매일 일일 퍼즐을 풀면 연속 기록이 늘어납니다. 프리즈는 놓친 하루를 지켜 주지만 연속 기록에 더해지지는 않습니다. $week일마다 별가루 +$bonus를 받습니다.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return '일일 퍼즐을 $solves개 더 풀면 프리즈를 받습니다.';
  }

  @override
  String get streakFreezeFull => '프리즈가 가득 찼습니다. 하나를 사용하면 새 프리즈가 다시 쌓이기 시작합니다.';

  @override
  String get prizeTitle => '축하합니다!';

  @override
  String prizeBody(int rank, int dust) {
    return '어제의 일일 퍼즐에서 $rank위를 했습니다! 별가루 +$dust';
  }

  @override
  String get freezeName => '연속 기록 프리즈';

  @override
  String freezeInfo(int max) {
    return '하루를 놓쳐도 일일 연속 기록을 지켜 줍니다. 최대 $max개까지 보유할 수 있습니다.';
  }

  @override
  String get freezeBuy => '구매';

  @override
  String freezeConfirm(int price) {
    return '별가루 $price로 연속 기록 프리즈 1개를 구매할까요?';
  }

  @override
  String get freezeBought => '연속 기록 프리즈를 구매했습니다.';

  @override
  String get profileName => '프로필 이름';

  @override
  String get change => '변경';

  @override
  String freezeFull(int max) {
    return '프리즈는 최대 $max개까지 보유할 수 있습니다.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => '연결';

  @override
  String get linkedGooglePlay => '연결됨';

  @override
  String get linkedGooglePlayDone =>
      '프로필이 Google Play에 연결되었습니다. 새 휴대폰에서도 연결하면 이름, 연속 기록, 진행 상황을 그대로 가져옵니다.';

  @override
  String get linkedGooglePlaySwitched => '이 Google Play 계정의 프로필로 전환했습니다.';

  @override
  String get linkFailed => 'Google Play에 연결하지 못했습니다. 다시 시도해 주세요.';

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
  String get unlinkTitle => 'Google Play 연결을 해제할까요?';

  @override
  String get unlinkBody =>
      '진행 상황은 이 휴대폰에 남고, 클라우드 저장, 이름, 연속 기록은 Google Play 계정에 남습니다. 계정을 바꾸려면 먼저 Play Games 앱에서 계정을 변경한 뒤 여기서 다시 연결을 누르세요.';

  @override
  String get unlink => '연결 해제';

  @override
  String get unlinkDone => 'Google Play 연결이 해제되었습니다.';

  @override
  String get adFreeActive => '광고 없음';

  @override
  String get redeemCode => '코드 사용';

  @override
  String get redeemCodeBody => '받은 코드를 입력하세요. 각 코드는 계정당 한 번만 사용할 수 있습니다.';

  @override
  String get redeem => '사용';

  @override
  String get codeInvalid => '유효하지 않은 코드입니다. 글자를 확인하세요.';

  @override
  String get codeAlreadyUsed => '이미 사용한 코드입니다.';

  @override
  String get codeUsedUp => '이 코드는 사용 한도에 도달했습니다.';

  @override
  String get codeExpired => '이 코드는 기간이 만료되었습니다.';

  @override
  String get codeOffline => '코드를 사용하려면 인터넷 연결이 필요합니다.';

  @override
  String get codeRedeemed => '코드 사용 완료';

  @override
  String codeRewardDust(int dust) {
    return '별가루 +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => '광고 제거됨';

  @override
  String codeRewardItem(String name) {
    return '새 아이템: $name';
  }

  @override
  String get codeRewardNothingNew => '이 코드로 받을 수 있는 것을 이미 모두 가지고 있습니다.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play에 연결하면(설정) 새 휴대폰에서도 광고 없이 플레이할 수 있습니다.';

  @override
  String get shopDust => '별가루';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '별가루 $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% 더';
  }

  @override
  String get removeAds => '광고 제거';

  @override
  String get removeAdsBody =>
      '레벨 사이에 더 이상 광고가 나오지 않습니다. Google 계정에 유지되어 새 휴대폰에서도 적용됩니다.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '별가루 $dustString 추가됨.';
  }

  @override
  String get storePending => '결제 대기 중입니다. 완료되는 대로 추가됩니다.';

  @override
  String get storeFailed => '구매가 완료되지 않았습니다. 다시 시도해 주세요.';

  @override
  String get storeUnavailable =>
      '지금은 구매할 수 없습니다. Google Play 스토어가 설치되어 있고 최신 버전인지 확인하세요.';

  @override
  String get dailyReminder => '일일 알림';

  @override
  String get reminderTitle => '새 일일 퍼즐이 준비되었어요';

  @override
  String get reminderBody => '오늘의 퍼즐이 기다리고 있어요.';

  @override
  String reminderBodyStreak(int count) {
    return '$count일 연속 기록을 이어 가세요!';
  }

  @override
  String get reminderAskTitle => '내일 알려 드릴까요?';

  @override
  String get reminderAskBody =>
      '다음 일일 퍼즐이 준비되면 알림을 보낼 수 있습니다. 설정에서 언제든지 끌 수 있습니다.';

  @override
  String get reminderAskYes => '네, 알려 주세요';

  @override
  String get reminderAskNo => '나중에';

  @override
  String get reminderDenied => '이 앱의 알림이 꺼져 있습니다. 휴대폰 설정에서 허용할 수 있습니다.';

  @override
  String get cloudSaveTitle => '클라우드 저장 발견';

  @override
  String get cloudSaveBody =>
      '이 Google Play 계정에 다른 진행 상황이 저장되어 있습니다. 어느 쪽을 유지할까요? 다른 쪽은 대체됩니다.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return '클라우드: 레벨 $level · 별가루 $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return '이 휴대폰: 레벨 $level · 별가루 $dust';
  }

  @override
  String get cloudSaveUseCloud => '클라우드';

  @override
  String get cloudSaveUsePhone => '이 휴대폰';

  @override
  String cloudSaveRestored(int level) {
    return '클라우드 저장을 불러왔습니다: 레벨 $level.';
  }

  @override
  String get deleteAccount => '내 계정 삭제';

  @override
  String get deleteAccountTitle => '계정을 삭제할까요?';

  @override
  String get deleteAccountBody =>
      '프로필 이름, 연속 기록, 클라우드 저장, 순위표 기록이 삭제됩니다. 레벨 진행 상황과 별가루는 이 휴대폰에 남습니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get deleteAccountDone => '계정이 삭제되었습니다.';

  @override
  String get delete => '삭제';

  @override
  String dailyServerError(String code) {
    return '서버에 문제가 발생했습니다($code). 조금 뒤에 다시 시도해 주세요.';
  }
}
