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
  String get daily => 'Пъзел на деня';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Пъзел на деня · $difficulty';
  }

  @override
  String get continueDaily => 'Продължете пъзела на деня';

  @override
  String todaysRanking(int rank) {
    return 'Днешно класиране · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Нов пъзел след $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get difficultyEasy => 'Лесен';

  @override
  String get difficultyMedium => 'Среден';

  @override
  String get difficultyHard => 'Труден';

  @override
  String get dailyLabel => 'Дневен';

  @override
  String get dailyStartBody =>
      'Брои се само първият Ви опит. Когато излезете от пъзела, времето спира.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Помощници в този пъзел: Подсказка ×$hints, Отмени ×$undos. Без грешки не е налично.';
  }

  @override
  String get dailyStart => 'Начало';

  @override
  String get dailyOfflineTitle => 'Няма интернет';

  @override
  String get dailyOfflineBody =>
      'Пъзелът на деня изисква интернет връзка. Опитайте отново, когато сте онлайн.';

  @override
  String get dailyNotReady =>
      'Днешният пъзел още не е готов. Опитайте малко по-късно.';

  @override
  String get dailyClosed =>
      'Пъзелът за този ден е затворен. Следващият започва в 00:00 UTC.';

  @override
  String get dailyFailed => 'Нещо се обърка. Опитайте малко по-късно.';

  @override
  String get dailyHelperUsedUp => 'Този помощник е изчерпан за днешния пъзел.';

  @override
  String get profileNameTitle => 'Име на профила';

  @override
  String profileNameBody(int min, int max) {
    return 'Другите виждат това име в класирането. $min–$max букви или цифри, с по един интервал между думите.';
  }

  @override
  String get profileNameHint => 'Вашето име';

  @override
  String get profileNameInvalid => 'Това име не отговаря на правилата.';

  @override
  String get save => 'Запази';

  @override
  String get dailySending => 'Резултатът се изпраща…';

  @override
  String get dailySendFailed =>
      'Резултатът не можа да бъде изпратен. Ще бъде изпратен, когато сте онлайн.';

  @override
  String get retry => 'Опитай отново';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Вашето място: $rank от $players';
  }

  @override
  String get leaderboard => 'Класиране';

  @override
  String get leaderboardToday => 'Днес';

  @override
  String get leaderboardYesterday => 'Вчера';

  @override
  String get leaderboardNote => 'Денят се сменя в 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Още никой не го е решил.';

  @override
  String get leaderboardNotPlayed => 'Не сте решили пъзела за този ден.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Награди за първите 3 (звезден прах): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Дневна серия';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дни',
      one: '$n ден',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Замразявания: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Решавайте пъзела на деня всеки ден, за да расте серията Ви. Замразяването спасява пропуснат ден, но не удължава серията. На всеки $week дни получавате +$bonus звезден прах.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Решете още $solves пъзела на деня, за да получите замразяване.';
  }

  @override
  String get streakFreezeFull =>
      'Замразяванията Ви са пълни. Ново започва да се натрупва, когато използвате едно.';

  @override
  String get prizeTitle => 'Поздравления!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Заехте място #$rank във вчерашния пъзел на деня! +$dust звезден прах';
  }

  @override
  String get freezeName => 'Замразяване на серия';

  @override
  String freezeInfo(int max) {
    return 'Запазва дневната Ви серия, когато пропуснете ден. Можете да имате най-много $max.';
  }

  @override
  String get freezeBuy => 'Купи';

  @override
  String freezeConfirm(int price) {
    return 'Да купите 1 замразяване на серия? Звезден прах: $price';
  }

  @override
  String get freezeBought => 'Замразяването на серия е купено.';

  @override
  String get profileName => 'Име на профила';

  @override
  String get change => 'Промени';

  @override
  String freezeFull(int max) {
    return 'Можете да имате най-много $max замразявания.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Свържи';

  @override
  String get linkedGooglePlay => 'Свързано';

  @override
  String get linkedGooglePlayDone =>
      'Профилът Ви е свързан с Google Play. Свържете го и на нов телефон и името, серията и напредъкът Ви ще дойдат с Вас.';

  @override
  String get linkedGooglePlaySwitched =>
      'Превключено към профила на този Google Play акаунт.';

  @override
  String get linkFailed =>
      'Свързването с Google Play не успя. Опитайте отново.';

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
  String get unlinkTitle => 'Да се прекъсне връзката с Google Play?';

  @override
  String get unlinkBody =>
      'Напредъкът остава на този телефон; запазеното в облака, името и серията остават в Google Play акаунта. За да смените акаунта, първо го сменете в приложението Play Games, после докоснете отново Свържи тук.';

  @override
  String get unlink => 'Прекъсни връзката';

  @override
  String get unlinkDone => 'Връзката с Google Play е прекъсната.';

  @override
  String get adFreeActive => 'Без реклами';

  @override
  String get redeemCode => 'Използвай код';

  @override
  String get redeemCodeBody =>
      'Въведете получения код. Всеки код работи веднъж за акаунт.';

  @override
  String get redeem => 'Използвай';

  @override
  String get codeInvalid => 'Този код е невалиден. Проверете буквите.';

  @override
  String get codeAlreadyUsed => 'Вече сте използвали този код.';

  @override
  String get codeUsedUp => 'Този код е изчерпан.';

  @override
  String get codeExpired => 'Този код е изтекъл.';

  @override
  String get codeOffline => 'За използване на код е нужен интернет.';

  @override
  String get codeRedeemed => 'Кодът е използван';

  @override
  String codeRewardDust(int dust) {
    return 'Звезден прах +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Рекламите са премахнати';

  @override
  String codeRewardItem(String name) {
    return 'Ново: $name';
  }

  @override
  String get codeRewardNothingNew => 'Вече имате всичко, което дава този код.';

  @override
  String get codeAdFreeLinkTip =>
      'Свържете Google Play (Настройки) и играта без реклами ще Ви последва и на нов телефон.';

  @override
  String get shopDust => 'Прах';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Звезден прах: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% повече';
  }

  @override
  String get removeAds => 'Премахни рекламите';

  @override
  String get removeAdsBody =>
      'Без повече реклами между нивата. Остава в Google акаунта Ви, и на нов телефон.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Добавен звезден прах: $dustString.';
  }

  @override
  String get storePending =>
      'Плащането се обработва. Ще бъде добавено веднага щом премине.';

  @override
  String get storeFailed => 'Покупката не беше извършена. Опитайте отново.';

  @override
  String get storeUnavailable =>
      'Покупките в момента не са налични. Уверете се, че Google Play Store е инсталиран и обновен.';

  @override
  String get dailyReminder => 'Дневно напомняне';

  @override
  String get reminderTitle => 'Нов пъзел на деня е готов';

  @override
  String get reminderBody => 'Днешният пъзел Ви очаква.';

  @override
  String reminderBodyStreak(int count) {
    return 'Продължете серията си (дни: $count)!';
  }

  @override
  String get reminderAskTitle => 'Да Ви напомним утре?';

  @override
  String get reminderAskBody =>
      'Можем да изпратим известие, когато следващият пъзел на деня е готов. Можете да го изключите от Настройки по всяко време.';

  @override
  String get reminderAskYes => 'Да, напомни ми';

  @override
  String get reminderAskNo => 'Не сега';

  @override
  String get reminderDenied =>
      'Известията за това приложение са изключени. Можете да ги разрешите от настройките на телефона.';

  @override
  String get cloudSaveTitle => 'Намерен е запис в облака';

  @override
  String get cloudSaveBody =>
      'В този Google Play акаунт има запазен друг напредък. Кой искате да запазите? Другият ще бъде заменен.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Облак: Ниво $level · звезден прах: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Този телефон: Ниво $level · звезден прах: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Облак';

  @override
  String get cloudSaveUsePhone => 'Този телефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Записът от облака е зареден: Ниво $level.';
  }

  @override
  String get deleteAccount => 'Изтрий акаунта ми';

  @override
  String get deleteAccountTitle => 'Да се изтрие ли акаунтът?';

  @override
  String get deleteAccountBody =>
      'Името на профила, серията, записът в облака и редовете Ви в класирането се изтриват. Напредъкът по нивата и звездният прах остават на този телефон. Това не може да бъде отменено.';

  @override
  String get deleteAccountDone => 'Акаунтът Ви беше изтрит.';

  @override
  String get delete => 'Изтрий';

  @override
  String dailyServerError(String code) {
    return 'Нещо се обърка на сървъра ($code). Опитайте малко по-късно.';
  }
}
