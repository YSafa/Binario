// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get subtitle => 'Логическа главоблъсканица със звезди и луни';

  @override
  String get play => 'Играй';

  @override
  String get continueGame => 'Продължи';

  @override
  String get howToPlay => 'Как се играе';

  @override
  String get ok => 'ОК';

  @override
  String get back => 'Назад';

  @override
  String level(int n) {
    return 'Ниво $n';
  }

  @override
  String playLevel(int n) {
    return 'Играй · Ниво $n';
  }

  @override
  String continueLevel(int n) {
    return 'Продължи · Ниво $n';
  }

  @override
  String get levels => 'Нива';

  @override
  String get levelNotSolved => 'Още не е решено';

  @override
  String get levelNoRecord =>
      'Това ниво още няма рекорд. Решете го отново, за да го видите тук.';

  @override
  String get recordTime => 'Най-добро време';

  @override
  String get recordMoves => 'Най-малко ходове';

  @override
  String get recordNoHints => 'Без подсказки';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Не';

  @override
  String get cancel => 'Отказ';

  @override
  String get abandonTitle => 'Незавършено ниво';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Ниво $unfinished не е завършено. Да го оставим и да отворим ниво $next? Напредъкът в незавършеното ниво ще бъде загубен.';
  }

  @override
  String get challenge => 'Предизвикателство ✦';

  @override
  String get challengeBody =>
      'Това ниво изисква малко повече мислене: може да се наложи да разгледате цял ред или колона наведнъж.';

  @override
  String get time => 'Време';

  @override
  String get moves => 'Ходове';

  @override
  String get levelLabel => 'Ниво';

  @override
  String get hints => 'Подсказки';

  @override
  String get winTitle => 'Главоблъсканицата е решена';

  @override
  String get nextLevel => 'Следващо ниво';

  @override
  String get mainMenu => 'Главно меню';

  @override
  String get hint => 'Подсказка';

  @override
  String get hintTitle => 'Подсказка';

  @override
  String get hintMistakeTitle => 'Има грешка';

  @override
  String get applyHint => 'Постави';

  @override
  String get clearCell => 'Изчисти';

  @override
  String get close => 'Затвори';

  @override
  String get undo => 'Отмени';

  @override
  String get restart => 'Отначало';

  @override
  String get rewind => 'Без грешки';

  @override
  String get dust => 'Звезден прах';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Безплатно';

  @override
  String get shop => 'Магазин';

  @override
  String get shopThemes => 'Теми';

  @override
  String get shopStars => 'Звезди';

  @override
  String get shopMoons => 'Луни';

  @override
  String get shopColors => 'Цветове';

  @override
  String get helpers => 'Помощници';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Подсказка',
      'undo': 'Отмени',
      'other': 'Без грешки',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Показва следващата стъпка и защо; ако на полето има грешка, първо нея.',
      'undo': 'Отменя последния ви ход.',
      'other': 'Връща полето към последното напълно вярно състояние и отменя ходовете след него.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Имате: $n';
  }

  @override
  String get all => 'Всички';

  @override
  String get confirmPurchase => 'Покупка';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купи · $count × $name · прах: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name срещу звезден прах: $price. Потвърждавате ли?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Добавено: $count × $name.';
  }

  @override
  String get colorFor => 'Цвят:';

  @override
  String get forStars => 'Звезди';

  @override
  String get forMoons => 'Луни';

  @override
  String get usedOnStars => 'на звездите';

  @override
  String get usedOnMoons => 'на луните';

  @override
  String usedOn(String where) {
    return 'Използва се $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'луните',
      'other': 'звездите',
    });
    return 'Този цвят се използва на $_temp0. Звездите и луните не може да са в един цвят.';
  }

  @override
  String get inventory => 'Инвентар';

  @override
  String get inUse => 'Използва се';

  @override
  String get owned => 'Ваше';

  @override
  String get use => 'Използвай';

  @override
  String buyFor(int price) {
    return 'Купи · звезден прах: $price';
  }

  @override
  String get bought => 'Купено и в употреба.';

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
      'night': 'Нощ',
      'sunset': 'Залез',
      'ocean': 'Океан',
      'forest': 'Гора',
      'lavender': 'Лавандула',
      'aurora': 'Северно сияние',
      'desert': 'Пустиня',
      'glacier': 'Ледник',
      'nebula': 'Галактика',
      'coral': 'Риф',
      'midnight': 'Полунощ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Слънце',
      'nova': 'Искра',
      'polar': 'Полярна',
      'vega': 'Вега',
      'halo': 'Ореол',
      'aurora': 'Зора',
      'comet': 'Комета',
      'zenith': 'Зенит',
      'ember': 'Жарава',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сириус',
      'dawn': 'Разсъмване',
      'pulse': 'Пулс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Пламък',
      'arctic': 'Мраз',
      'lotus': 'Лотос',
      'ion': 'Йон',
      'crown': 'Корона',
      'echo': 'Ехо',
      'orbit': 'Орбита',
      'radiant': 'Сияние',
      'solstice': 'Слънцестоене',
      'mirage': 'Мираж',
      'nebula': 'Мъглявина',
      'photon': 'Фотон',
      'celeste': 'Небе',
      'equinox': 'Равноденствие',
      'lumen': 'Светлина',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Сърп',
      'dusk': 'Здрач',
      'eclipse': 'Затъмнение',
      'tide': 'Прилив',
      'selene': 'Пълнолуние',
      'noctis': 'Мрак',
      'crescent': 'Кратер',
      'velvet': 'Кадифе',
      'indigo': 'Нощно синьо',
      'twilight': 'Вечер',
      'dream': 'Сън',
      'misty': 'Мъглива',
      'opal': 'Опал',
      'bluehour': 'Синият час',
      'iris': 'Ирис',
      'astral': 'Звездна',
      'rosemoon': 'Розова луна',
      'coral': 'Корал',
      'blush': 'Руменина',
      'amethyst': 'Аметист',
      'lavender': 'Мрамор',
      'marine': 'Море',
      'lagoon': 'Залив',
      'mint': 'Бриз',
      'jade': 'Нефрит',
      'pearl': 'Перла',
      'frost': 'Скреж',
      'silver': 'Сребро',
      'cloud': 'Памук',
      'moonstone': 'Лунен камък',
      'horizon': 'Хоризонт',
      'aether': 'Етер',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Златисто',
      'cb692f6': 'Пурпурно',
      'cfde047': 'Лимонено',
      'cfbbf24': 'Слънчогледово',
      'cf59e0b': 'Кехлибарено',
      'cd97706': 'Медено',
      'cfdba74': 'Прасковено',
      'cfb923c': 'Мандариново',
      'cf97316': 'Оранжево',
      'cff8a5b': 'Сьомгово',
      'cfb7185': 'Розово',
      'cfda4af': 'Пудрено',
      'cf472b6': 'Ярко розово',
      'cf0abfc': 'Орхидея',
      'ce879f9': 'Фуксия',
      'cd8b4fe': 'Люляково',
      'cc084fc': 'Аметистово',
      'ca78bfa': 'Теменужено',
      'c8b5cf6': 'Гроздово',
      'ca5b4fc': 'Облачно',
      'c818cf8': 'Зеленика',
      'c7c83fd': 'Ирисово',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Ледено синьо',
      'c60a5fa': 'Небесно синьо',
      'c38bdf8': 'Морско',
      'c0ea5e9': 'Сапфирено',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Тюркоазено',
      'c5eead4': 'Водно зелено',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Синьо-зелено',
      'c6ee7b7': 'Ментово',
      'c86efac': 'Кълн',
      'ca3e635': 'Лайм',
      'cbef264': 'Шамфъстък',
      'cd9f99d': 'Чаено зелено',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x звезден прах · Гледай реклама';

  @override
  String dustAdOffer(int dust) {
    return 'Гледай реклама +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Получихте звезден прах: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Наградата е удвоена: звезден прах +$dust.';
  }

  @override
  String get adUnavailable =>
      'Рекламата не можа да се зареди сега. Опитайте пак след малко.';

  @override
  String get privacyOptions => 'Настройки за поверителност';

  @override
  String get notEnoughDust =>
      'Нямате достатъчно звезден прах. Решавайте нива, за да спечелите още.';

  @override
  String get noMistakes => 'Няма грешки, полето ви е на прав път.';

  @override
  String get alreadyChecked =>
      'Вече проверихте това поле. Първо направете нов ход.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Звезден прах: $dust · Подсказки: $hintTokens · Отмени: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Подсказки +$hints, Отмени +$undos';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get sfxVolume => 'Звукови ефекти';

  @override
  String get darkTheme => 'Тъмна тема';

  @override
  String get vibration => 'Вибрация';

  @override
  String get language => 'Език';

  @override
  String get languageSoon => 'Очаквайте скоро';

  @override
  String get backToMenu => 'Към главното меню';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Версия $version';
  }

  @override
  String get tutorial => 'Обучение';

  @override
  String get openTutorial => 'Отвори обучението';

  @override
  String get skip => 'Пропусни';

  @override
  String get start => 'Започни';

  @override
  String get tutorialWrong => 'Още не, докоснете още веднъж.';

  @override
  String get tutorialWell => 'Чудесно!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Докоснете и поставете',
      'pair': 'Най-много две една до друга',
      'lineFull': 'Половин звезди, половин луни',
      'constraint': 'Знаците = и ×',
      'other': 'Готови сте!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Всяко докосване променя клетката: празна → звезда → луна. Поставете звезда в светещата клетка.',
      'pair': 'В ред или колона не може да има три еднакви символа един до друг. Ако заседнете, Подсказка помага: натиснете бутона Подсказка долу.',
      'lineFull': 'Всеки ред и колона има 3 звезди и 3 луни. В този ред по погрешка е поставена четвърта луна. Отмени отменя последния ви ход: натиснете бутона Отмени.',
      'constraint': 'Клетките, свързани с =, са еднакви, а със × различни. В последните ви два хода има грешка. Без грешки връща полето към последното напълно вярно състояние: натиснете бутона Без грешки.',
      'other': 'Всяка главоблъсканица се решава само с логика, без налучкване. Подсказка, Отмени и Без грешки са с вас на всяко ниво. Приятна игра!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Подсказка показва следващата стъпка и защо: до двете отбелязани луни не може да има трета. Поставете звезда в светещата клетка.',
      'lineFull': 'Луната е отменена. Редът вече има 3 луни; какво трябва да има в последната клетка?',
      'constraint': 'Грешните ходове са отменени. Съседната клетка е луна и между тях има =; какво трябва да има в светещата клетка?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Помощници и награди';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На всяко ниво имате безплатно: подсказки $hints, отмени $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'На всеки $every нива първото решаване дава подсказки +$hints и отмени +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Когато безплатните използвания и жетоните свършат, помощниците струват звезден прах: подсказка $hint, отмяна $undo, Без грешки $rewind. Можете да ги купите и предварително в раздела Помощници на магазина.';
  }

  @override
  String get helperRuleCheck =>
      'Без грешки не проверява едно и също поле два пъти; направете нов ход, преди да го използвате отново.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Първото решаване на ново ниво дава звезден прах: $reward, а без подсказки още +$bonus. Предизвикателствата дават $multiplier пъти повече.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Решени';

  @override
  String get statBest => 'Най-добро време';

  @override
  String get statAverage => 'Средно';

  @override
  String get statNoHints => 'Решени без подсказки';

  @override
  String get statLevel => 'Текущо ниво';

  @override
  String get statTotal => 'Общо време';

  @override
  String get statHintsUsed => 'Използвани подсказки';

  @override
  String get statFewestMoves => 'Най-малко ходове';

  @override
  String get statAverageMoves => 'Средно ходове';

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
      'Още няма решени нива. Статистиката ще се появи тук след първото ниво.';

  @override
  String get rule1 =>
      'Поставете звезда или луна във всяка клетка. Всяко докосване я променя: празна → звезда → луна → празна.';

  @override
  String get rule2 =>
      'В ред или колона може да има най-много два еднакви символа един до друг.';

  @override
  String get rule3 => 'Всеки ред и колона има 3 звезди и 3 луни.';

  @override
  String get rule4 =>
      'Клетките, свързани с =, трябва да са еднакви, а със × различни.';

  @override
  String get rule5 =>
      'Всяка главоблъсканица може да се реши само с логика, без налучкване. Ако заседнете, Подсказка показва следващата стъпка и защо.';

  @override
  String get hintThreeInARow =>
      'Три еднакви символа не може да са един до друг. Променете една от отбелязаните клетки.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ия ред',
      'other': 'ата колона',
    });
    return 'Всеки ред и колона трябва да има 3 звезди и 3 луни. В отбелязан$_temp0 има твърде много от този символ.';
  }

  @override
  String get hintSameBroken =>
      'Клетките, свързани с =, трябва да имат един и същ символ.';

  @override
  String get hintDifferentBroken =>
      'Клетките, свързани със ×, трябва да имат различни символи.';

  @override
  String get hintWrongCell =>
      'Отбелязаната клетка е грешна. Сега не се нарушава правило, но с този символ главоблъсканицата няма решение. Изчистете клетката.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'В отбелязаната клетка трябва да има $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезди',
      'other': 'луни',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Една до друга има две $_temp0. Три поред не може, затова в отбелязаната клетка трябва да има $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезди',
      'other': 'луни',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'звезда',
      'other': 'луна',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Между две $_temp0 има само една празна клетка. Още една $_temp1 там би дала три поред, затова в отбелязаната клетка трябва да има $_temp2.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Знакът = означава, че клетките са еднакви. В съседната клетка има $_temp0, затова и в отбелязаната клетка трябва да има $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезда',
      'other': 'луна',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Знакът × означава, че клетките са различни. В съседната клетка има $_temp0, затова в отбелязаната клетка трябва да има $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Този ред',
      'other': 'Тази колона',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'звезди',
      'other': 'луни',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'звезди',
      'other': 'луни',
    });
    return '$_temp0 вече има 3 $_temp1. В останалите клетки трябва да има $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'този ред',
      'other': 'тази колона',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'реда',
      'other': 'колоната',
    });
    return 'При всяко правилно попълване на $_temp0 в отбелязаната клетка се оказва $_temp1. Обмислете заедно празните клетки и знаците в $_temp2.';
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
