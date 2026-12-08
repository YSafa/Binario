// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class AppLocalizationsMk extends AppLocalizations {
  AppLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get subtitle => 'Логичка загатка со ѕвезди и месечини';

  @override
  String get play => 'Играј';

  @override
  String get continueGame => 'Продолжи';

  @override
  String get howToPlay => 'Како се игра';

  @override
  String get ok => 'Во ред';

  @override
  String get back => 'Назад';

  @override
  String level(int n) {
    return 'Ниво $n';
  }

  @override
  String playLevel(int n) {
    return 'Играј · Ниво $n';
  }

  @override
  String continueLevel(int n) {
    return 'Продолжи · Ниво $n';
  }

  @override
  String get levels => 'Нивоа';

  @override
  String get levelNotSolved => 'Сè уште не е решено';

  @override
  String get levelNoRecord =>
      'Ова ниво сè уште нема рекорд. Реши го повторно за да го видиш тука.';

  @override
  String get recordTime => 'Најдобро време';

  @override
  String get recordMoves => 'Најмалку потези';

  @override
  String get recordNoHints => 'Без совети';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Не';

  @override
  String get cancel => 'Откажи';

  @override
  String get abandonTitle => 'Недовршено ниво';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Нивото $unfinished не е завршено. Да го оставиш и да го отвориш нивото $next? Напредокот во недовршеното ниво ќе се изгуби.';
  }

  @override
  String get challenge => 'Предизвик ✦';

  @override
  String get challengeBody =>
      'Ова ниво бара малку повеќе размислување: можеби ќе треба да гледаш цел ред или колона одеднаш.';

  @override
  String get time => 'Време';

  @override
  String get moves => 'Потези';

  @override
  String get levelLabel => 'Ниво';

  @override
  String get hints => 'Совети';

  @override
  String get winTitle => 'Загатката е решена';

  @override
  String get nextLevel => 'Следно ниво';

  @override
  String get mainMenu => 'Главно мени';

  @override
  String get hint => 'Совет';

  @override
  String get hintTitle => 'Совет';

  @override
  String get hintMistakeTitle => 'Има грешка';

  @override
  String get applyHint => 'Постави';

  @override
  String get clearCell => 'Исчисти';

  @override
  String get close => 'Затвори';

  @override
  String get undo => 'Врати';

  @override
  String get restart => 'Одново';

  @override
  String get rewind => 'Без грешка';

  @override
  String get dust => 'Ѕвезден прав';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Бесплатно';

  @override
  String get shop => 'Продавница';

  @override
  String get shopThemes => 'Теми';

  @override
  String get shopStars => 'Ѕвезди';

  @override
  String get shopMoons => 'Месечини';

  @override
  String get shopColors => 'Бои';

  @override
  String get helpers => 'Помагала';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Совет',
      'undo': 'Врати',
      'other': 'Без грешка',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Го покажува следниот чекор и зошто; ако на таблата има грешка, прво неа.',
      'undo': 'Го враќа твојот последен потез.',
      'other': 'Ја враќа таблата во последната целосно точна состојба и ги враќа подоцнежните потези.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Имаш: $n';
  }

  @override
  String get all => 'Сите';

  @override
  String get confirmPurchase => 'Купување';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купи · $count × $name · прав: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name за ѕвезден прав: $price. Потврдуваш?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Додадено: $count × $name.';
  }

  @override
  String get colorFor => 'Боја:';

  @override
  String get forStars => 'Ѕвезди';

  @override
  String get forMoons => 'Месечини';

  @override
  String get usedOnStars => 'на ѕвездите';

  @override
  String get usedOnMoons => 'на месечините';

  @override
  String usedOn(String where) {
    return 'Се користи $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'месечините',
      'other': 'ѕвездите',
    });
    return 'Оваа боја се користи на $_temp0. Ѕвездите и месечините не може да бидат во иста боја.';
  }

  @override
  String get inventory => 'Инвентар';

  @override
  String get inUse => 'Се користи';

  @override
  String get owned => 'Твое';

  @override
  String get use => 'Користи';

  @override
  String buyFor(int price) {
    return 'Купи · ѕвезден прав: $price';
  }

  @override
  String get bought => 'Купено и во употреба.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Изглед: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ноќ',
      'sunset': 'Зајдисонце',
      'ocean': 'Океан',
      'forest': 'Шума',
      'lavender': 'Лаванда',
      'aurora': 'Поларна светлина',
      'desert': 'Пустина',
      'glacier': 'Глечер',
      'nebula': 'Галаксија',
      'coral': 'Гребен',
      'midnight': 'Полноќ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Сонце',
      'nova': 'Искра',
      'polar': 'Северница',
      'vega': 'Вега',
      'halo': 'Ореол',
      'aurora': 'Зора',
      'comet': 'Комета',
      'zenith': 'Зенит',
      'ember': 'Жар',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сириус',
      'dawn': 'Разденување',
      'pulse': 'Пулс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Пламен',
      'arctic': 'Мраз',
      'lotus': 'Лотос',
      'ion': 'Јон',
      'crown': 'Круна',
      'echo': 'Ехо',
      'orbit': 'Орбита',
      'radiant': 'Сјај',
      'solstice': 'Сонцестоење',
      'mirage': 'Фатаморгана',
      'nebula': 'Маглина',
      'photon': 'Фотон',
      'celeste': 'Небо',
      'equinox': 'Рамноденица',
      'lumen': 'Светлина',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Срп',
      'dusk': 'Самрак',
      'eclipse': 'Затемнување',
      'tide': 'Плима',
      'selene': 'Полна месечина',
      'noctis': 'Темнина',
      'crescent': 'Кратер',
      'velvet': 'Кадифе',
      'indigo': 'Ноќно сина',
      'twilight': 'Вечер',
      'dream': 'Сон',
      'misty': 'Маглива',
      'opal': 'Опал',
      'bluehour': 'Син час',
      'iris': 'Перуника',
      'astral': 'Ѕвездена',
      'rosemoon': 'Розова месечина',
      'coral': 'Корал',
      'blush': 'Руменило',
      'amethyst': 'Аметист',
      'lavender': 'Мермер',
      'marine': 'Море',
      'lagoon': 'Залив',
      'mint': 'Ветрец',
      'jade': 'Жад',
      'pearl': 'Бисер',
      'frost': 'Слана',
      'silver': 'Сребро',
      'cloud': 'Памук',
      'moonstone': 'Месечев камен',
      'horizon': 'Хоризонт',
      'aether': 'Етер',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Златна',
      'cb692f6': 'Виолетова',
      'cfde047': 'Лимон',
      'cfbbf24': 'Сончоглед',
      'cf59e0b': 'Килибар',
      'cd97706': 'Мед',
      'cfdba74': 'Праска',
      'cfb923c': 'Мандарина',
      'cf97316': 'Портокалова',
      'cff8a5b': 'Лосос',
      'cfb7185': 'Роза',
      'cfda4af': 'Пудра розова',
      'cf472b6': 'Розова',
      'cf0abfc': 'Орхидеја',
      'ce879f9': 'Фуксија',
      'cd8b4fe': 'Јоргован',
      'cc084fc': 'Аметист',
      'ca78bfa': 'Темјанушка',
      'c8b5cf6': 'Грозје',
      'ca5b4fc': 'Облак',
      'c818cf8': 'Зимзелен',
      'c7c83fd': 'Перуника',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Ледено сина',
      'c60a5fa': 'Небесно сина',
      'c38bdf8': 'Море',
      'c0ea5e9': 'Сафир',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Тиркизна',
      'c5eead4': 'Водено зелена',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Синозелена',
      'c6ee7b7': 'Нане',
      'c86efac': 'Никулец',
      'ca3e635': 'Лимета',
      'cbef264': 'Ф\'стак',
      'cd9f99d': 'Чајно зелена',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x ѕвезден прав · Гледај реклама';

  @override
  String dustAdOffer(int dust) {
    return 'Гледај реклама +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Доби ѕвезден прав: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Наградата е удвоена: ѕвезден прав +$dust.';
  }

  @override
  String get adUnavailable =>
      'Рекламата не можеше да се вчита сега. Обиди се повторно малку подоцна.';

  @override
  String get privacyOptions => 'Поставки за приватност';

  @override
  String get notEnoughDust =>
      'Немаш доволно ѕвезден прав. Решавај нивоа за да заработиш повеќе.';

  @override
  String get noMistakes => 'Нема грешки, таблата ти е на добар пат.';

  @override
  String get alreadyChecked =>
      'Ја провери веќе оваа табла. Прво направи нов потез.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Ѕвезден прав: $dust · Совети: $hintTokens · Враќања: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Совети +$hints, Враќања +$undos';
  }

  @override
  String get settings => 'Поставки';

  @override
  String get sfxVolume => 'Звучни ефекти';

  @override
  String get darkTheme => 'Темна тема';

  @override
  String get vibration => 'Вибрација';

  @override
  String get language => 'Јазик';

  @override
  String get languageSoon => 'Наскоро';

  @override
  String get backToMenu => 'Назад во главното мени';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Верзија $version';
  }

  @override
  String get tutorial => 'Упатство';

  @override
  String get openTutorial => 'Отвори упатство';

  @override
  String get skip => 'Прескокни';

  @override
  String get start => 'Започни';

  @override
  String get tutorialWrong => 'Сè уште не, допри уште еднаш.';

  @override
  String get tutorialWell => 'Одлично!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Допри и постави',
      'pair': 'Најмногу две една до друга',
      'lineFull': 'Половина ѕвезди, половина месечини',
      'constraint': 'Знаците = и ×',
      'other': 'Подготвен си!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Секое допирање го менува полето: празно → ѕвезда → месечина. Стави ѕвезда во полето што свети.',
      'pair': 'Во ред или колона не смеат да стојат три исти симболи еден до друг. Ако заглавиш, помага Совет: притисни го копчето Совет долу.',
      'lineFull': 'Секој ред и колона имаат 3 ѕвезди и 3 месечини. Во овој ред по грешка е ставена четврта месечина. Врати го враќа твојот последен потез: притисни го копчето Врати.',
      'constraint': 'Полињата поврзани со = се исти, а со × различни. Во твоите последни два потези има грешка. Без грешка ја враќа таблата во последната целосно точна состојба: притисни го копчето Без грешка.',
      'other': 'Секоја загатка се решава само со логика, без погодување. Совет, Врати и Без грешка се со тебе на секое ниво. Уживај!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Совет го покажува следниот чекор и зошто: до двете означени месечини не може да стои трета. Стави ѕвезда во полето што свети.',
      'lineFull': 'Месечината е вратена. Редот веќе има 3 месечини; што оди во последното поле?',
      'constraint': 'Погрешните потези се вратени. Соседното поле е месечина и меѓу нив има =; што оди во полето што свети?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Помагала и награди';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На секое ниво имаш бесплатно: совети $hints, враќања $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'На секои $every нивоа, првото решавање носи совети +$hints и враќања +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Кога ќе ги потрошиш бесплатните користења и жетоните, помагалата чинат ѕвезден прав: совет $hint, враќање $undo, Без грешка $rewind. Можеш да ги купиш и однапред во картичката Помагала во продавницата.';
  }

  @override
  String get helperRuleCheck =>
      'Без грешка не ја проверува истата табла двапати; направи нов потез пред повторна употреба.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Првото решавање на ново ниво носи ѕвезден прав: $reward, а без совети уште +$bonus. Предизвиците носат $multiplier пати повеќе.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Решени';

  @override
  String get statBest => 'Најдобро време';

  @override
  String get statAverage => 'Просек';

  @override
  String get statNoHints => 'Решени без совети';

  @override
  String get statLevel => 'Тековно ниво';

  @override
  String get statTotal => 'Вкупно време';

  @override
  String get statHintsUsed => 'Искористени совети';

  @override
  String get statFewestMoves => 'Најмалку потези';

  @override
  String get statAverageMoves => 'Просечно потези';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Н$level)';
  }

  @override
  String get newRecord => 'Нов рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Сè уште нема решени нивоа. Статистиката ќе се појави тука по првото ниво.';

  @override
  String get rule1 =>
      'Во секое поле стави ѕвезда или месечина. Секое допирање го менува: празно → ѕвезда → месечина → празно.';

  @override
  String get rule2 =>
      'Во ред или колона може да стојат најмногу два исти симболи еден до друг.';

  @override
  String get rule3 => 'Секој ред и колона имаат 3 ѕвезди и 3 месечини.';

  @override
  String get rule4 =>
      'Полињата поврзани со = мора да бидат исти, а со × различни.';

  @override
  String get rule5 =>
      'Секоја загатка може да се реши само со логика, без погодување. Ако заглавиш, Совет ти го покажува следниот чекор и зошто.';

  @override
  String get hintThreeInARow =>
      'Три исти симболи не смеат да стојат еден до друг. Смени едно од означените полиња.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'иот ред',
      'other': 'ата колона',
    });
    return 'Секој ред и колона мора да имаат 3 ѕвезди и 3 месечини. Во означен$_temp0 има премногу од овој симбол.';
  }

  @override
  String get hintSameBroken =>
      'Полињата поврзани со = мора да имаат ист симбол.';

  @override
  String get hintDifferentBroken =>
      'Полињата поврзани со × мора да имаат различни симболи.';

  @override
  String get hintWrongCell =>
      'Означеното поле е погрешно. Сега не се крши ниедно правило, но со овој симбол загатката нема решение. Исчисти го полето.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    return 'Во означеното поле мора да има $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ѕвезди',
      'other': 'месечини',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    return 'Една до друга стојат две $_temp0. Три по ред не смее, па во означеното поле мора да има $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ѕвезди',
      'other': 'месечини',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    return 'Меѓу две $_temp0 има само едно празно поле. Уште една $_temp1 таму би дала три по ред, па во означеното поле мора да има $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    return 'Знакот = значи дека полињата се исти. Во соседното поле има $_temp0, па и во означеното поле мора да има $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    return 'Знакот × значи дека полињата се различни. Во соседното поле има $_temp0, па во означеното поле мора да има $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Овој ред',
      'other': 'Оваа колона',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'ѕвезди',
      'other': 'месечини',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезди',
      'other': 'месечини',
    });
    return '$_temp0 веќе има 3 $_temp1. Во преостанатите полиња мора да има $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'овој ред',
      'other': 'оваа колона',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'ѕвезда',
      'other': 'месечина',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'редот',
      'other': 'колоната',
    });
    return 'Секој правилен начин на пополнување на $_temp0 става во означеното поле: $_temp1. Размисли заедно за празните полиња и знаците во $_temp2.';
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
