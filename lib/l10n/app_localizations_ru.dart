// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get subtitle => 'Логическая головоломка со звёздами и лунами';

  @override
  String get play => 'Играть';

  @override
  String get continueGame => 'Продолжить';

  @override
  String get howToPlay => 'Как играть';

  @override
  String get ok => 'ОК';

  @override
  String get back => 'Назад';

  @override
  String level(int n) {
    return 'Уровень $n';
  }

  @override
  String playLevel(int n) {
    return 'Играть · Уровень $n';
  }

  @override
  String continueLevel(int n) {
    return 'Продолжить · Уровень $n';
  }

  @override
  String get levels => 'Уровни';

  @override
  String get levelNotSolved => 'Ещё не решён';

  @override
  String get levelNoRecord =>
      'У этого уровня пока нет рекорда. Решите его ещё раз, и он появится здесь.';

  @override
  String get recordTime => 'Лучшее время';

  @override
  String get recordMoves => 'Меньше всего ходов';

  @override
  String get recordNoHints => 'Без подсказок';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get cancel => 'Отмена';

  @override
  String get abandonTitle => 'Незавершённый уровень';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Уровень $unfinished не завершён. Оставить его и открыть уровень $next? Прогресс незавершённого уровня будет потерян.';
  }

  @override
  String get challenge => 'Испытание ✦';

  @override
  String get challengeBody =>
      'Этот уровень потребует чуть больше размышлений: возможно, придётся рассматривать целую строку или столбец сразу.';

  @override
  String get time => 'Время';

  @override
  String get moves => 'Ходы';

  @override
  String get levelLabel => 'Уровень';

  @override
  String get hints => 'Подсказки';

  @override
  String get winTitle => 'Головоломка решена';

  @override
  String get nextLevel => 'Следующий уровень';

  @override
  String get mainMenu => 'Главное меню';

  @override
  String get hint => 'Подсказка';

  @override
  String get hintTitle => 'Подсказка';

  @override
  String get hintMistakeTitle => 'Есть ошибка';

  @override
  String get applyHint => 'Поставить';

  @override
  String get clearCell => 'Очистить';

  @override
  String get close => 'Закрыть';

  @override
  String get undo => 'Отменить';

  @override
  String get restart => 'Заново';

  @override
  String get rewind => 'Без ошибок';

  @override
  String get dust => 'Звёздная пыль';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Бесплатно';

  @override
  String get shop => 'Магазин';

  @override
  String get shopThemes => 'Темы';

  @override
  String get shopStars => 'Звёзды';

  @override
  String get shopMoons => 'Луны';

  @override
  String get shopColors => 'Цвета';

  @override
  String get helpers => 'Помощники';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Подсказка',
      'undo': 'Отменить',
      'other': 'Без ошибок',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Показывает следующий шаг и почему; если на поле есть ошибка, сначала её.',
      'undo': 'Отменяет ваш последний ход.',
      'other': 'Возвращает поле к последнему полностью верному состоянию и отменяет ходы после него.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'У вас: $n';
  }

  @override
  String get all => 'Все';

  @override
  String get confirmPurchase => 'Покупка';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купить · $count × $name · пыль: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name за звёздную пыль: $price. Подтвердить?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Добавлено: $count × $name.';
  }

  @override
  String get colorFor => 'Цвет:';

  @override
  String get forStars => 'Звёзды';

  @override
  String get forMoons => 'Луны';

  @override
  String get usedOnStars => 'на звёздах';

  @override
  String get usedOnMoons => 'на лунах';

  @override
  String usedOn(String where) {
    return 'Используется $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'лунах',
      'other': 'звёздах',
    });
    return 'Этот цвет используется на $_temp0. Звёзды и луны не могут быть одного цвета.';
  }

  @override
  String get inventory => 'Инвентарь';

  @override
  String get inUse => 'Используется';

  @override
  String get owned => 'Ваше';

  @override
  String get use => 'Использовать';

  @override
  String buyFor(int price) {
    return 'Купить · звёздная пыль: $price';
  }

  @override
  String get bought => 'Куплено и используется.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Вид: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ночь',
      'sunset': 'Закат',
      'ocean': 'Океан',
      'forest': 'Лес',
      'lavender': 'Лаванда',
      'aurora': 'Северное сияние',
      'desert': 'Пустыня',
      'glacier': 'Ледник',
      'nebula': 'Галактика',
      'coral': 'Риф',
      'midnight': 'Полночь',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Солнце',
      'nova': 'Искра',
      'polar': 'Полярная',
      'vega': 'Вега',
      'halo': 'Ореол',
      'aurora': 'Заря',
      'comet': 'Комета',
      'zenith': 'Зенит',
      'ember': 'Уголёк',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сириус',
      'dawn': 'Рассвет',
      'pulse': 'Пульс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Пламя',
      'arctic': 'Мороз',
      'lotus': 'Лотос',
      'ion': 'Ион',
      'crown': 'Корона',
      'echo': 'Эхо',
      'orbit': 'Орбита',
      'radiant': 'Сияние',
      'solstice': 'Солнцестояние',
      'mirage': 'Мираж',
      'nebula': 'Туманность',
      'photon': 'Фотон',
      'celeste': 'Небо',
      'equinox': 'Равноденствие',
      'lumen': 'Свет',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Серп',
      'dusk': 'Сумерки',
      'eclipse': 'Затмение',
      'tide': 'Прилив',
      'selene': 'Полнолуние',
      'noctis': 'Тьма',
      'crescent': 'Кратер',
      'velvet': 'Бархат',
      'indigo': 'Ночная синь',
      'twilight': 'Вечер',
      'dream': 'Сон',
      'misty': 'Туманная',
      'opal': 'Опал',
      'bluehour': 'Синий час',
      'iris': 'Ирис',
      'astral': 'Звёздная',
      'rosemoon': 'Розовая луна',
      'coral': 'Коралл',
      'blush': 'Румянец',
      'amethyst': 'Аметист',
      'lavender': 'Мрамор',
      'marine': 'Море',
      'lagoon': 'Бухта',
      'mint': 'Бриз',
      'jade': 'Нефрит',
      'pearl': 'Жемчуг',
      'frost': 'Иней',
      'silver': 'Серебро',
      'cloud': 'Хлопок',
      'moonstone': 'Лунный камень',
      'horizon': 'Горизонт',
      'aether': 'Эфир',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Золотой',
      'cb692f6': 'Пурпурный',
      'cfde047': 'Лимонный',
      'cfbbf24': 'Подсолнух',
      'cf59e0b': 'Янтарный',
      'cd97706': 'Медовый',
      'cfdba74': 'Персиковый',
      'cfb923c': 'Мандариновый',
      'cf97316': 'Оранжевый',
      'cff8a5b': 'Лососевый',
      'cfb7185': 'Розовый',
      'cfda4af': 'Пудровый',
      'cf472b6': 'Ярко-розовый',
      'cf0abfc': 'Орхидея',
      'ce879f9': 'Фуксия',
      'cd8b4fe': 'Сиреневый',
      'cc084fc': 'Аметистовый',
      'ca78bfa': 'Фиалковый',
      'c8b5cf6': 'Виноградный',
      'ca5b4fc': 'Облачный',
      'c818cf8': 'Барвинок',
      'c7c83fd': 'Ирисовый',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Ледяной',
      'c60a5fa': 'Небесный',
      'c38bdf8': 'Морской',
      'c0ea5e9': 'Сапфировый',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Бирюзовый',
      'c5eead4': 'Цвет морской волны',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Сине-зелёный',
      'c6ee7b7': 'Мятный',
      'c86efac': 'Росток',
      'ca3e635': 'Лайм',
      'cbef264': 'Фисташковый',
      'cd9f99d': 'Чайный',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x звёздная пыль · Смотреть рекламу';

  @override
  String dustAdOffer(int dust) {
    return 'Смотреть рекламу +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Вы получили звёздную пыль: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Награда удвоена: звёздная пыль +$dust.';
  }

  @override
  String get adUnavailable =>
      'Сейчас не удалось загрузить рекламу. Попробуйте чуть позже.';

  @override
  String get privacyOptions => 'Настройки конфиденциальности';

  @override
  String get notEnoughDust =>
      'Недостаточно звёздной пыли. Решайте уровни, чтобы получить больше.';

  @override
  String get noMistakes => 'Ошибок нет, ваше поле на верном пути.';

  @override
  String get alreadyChecked =>
      'Вы уже проверяли это поле. Сначала сделайте новый ход.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Звёздная пыль: $dust · Подсказки: $hintTokens · Отмены: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Подсказки +$hints, Отмены +$undos';
  }

  @override
  String get settings => 'Настройки';

  @override
  String get sfxVolume => 'Звуковые эффекты';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get vibration => 'Вибрация';

  @override
  String get language => 'Язык';

  @override
  String get languageSoon => 'Скоро';

  @override
  String get backToMenu => 'В главное меню';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Версия $version';
  }

  @override
  String get tutorial => 'Обучение';

  @override
  String get openTutorial => 'Открыть обучение';

  @override
  String get skip => 'Пропустить';

  @override
  String get start => 'Начать';

  @override
  String get tutorialWrong => 'Пока нет, нажмите ещё раз.';

  @override
  String get tutorialWell => 'Отлично!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Нажмите и поставьте',
      'pair': 'Не больше двух подряд',
      'lineFull': 'Половина звёзд, половина лун',
      'constraint': 'Знаки = и ×',
      'other': 'Вы готовы!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Каждое нажатие меняет клетку: пусто → звезда → луна. Поставьте звезду в светящуюся клетку.',
      'pair': 'В строке или столбце не может быть трёх одинаковых символов подряд. Если застряли, поможет Подсказка: нажмите кнопку Подсказка внизу.',
      'lineFull': 'В каждой строке и столбце 3 звезды и 3 луны. В эту строку по ошибке поставили четвёртую луну. Отменить отменяет ваш последний ход: нажмите кнопку Отменить.',
      'constraint': 'Клетки, соединённые знаком =, одинаковые, а знаком × разные. В двух последних ходах есть ошибка. Без ошибок возвращает поле к последнему полностью верному состоянию: нажмите кнопку Без ошибок.',
      'other': 'Каждая головоломка решается только логикой, без угадывания. Подсказка, Отменить и Без ошибок с вами на каждом уровне. Приятной игры!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Подсказка показывает следующий шаг и почему: рядом с двумя отмеченными лунами не может быть третьей. Поставьте звезду в светящуюся клетку.',
      'lineFull': 'Луна отменена. В строке уже 3 луны; что должно быть в последней клетке?',
      'constraint': 'Ошибочные ходы отменены. Соседняя клетка — луна, и между ними стоит =; что должно быть в светящейся клетке?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Помощники и награды';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На каждом уровне бесплатно: подсказки $hints, отмены $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Каждые $every уровней первое решение даёт подсказки +$hints и отмены +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Когда бесплатные использования и жетоны закончатся, помощники стоят звёздной пыли: подсказка $hint, отмена $undo, Без ошибок $rewind. Их можно купить и заранее во вкладке Помощники в магазине.';
  }

  @override
  String get helperRuleCheck =>
      'Без ошибок не проверяет одно и то же поле дважды; сделайте новый ход, прежде чем использовать снова.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Первое решение нового уровня даёт звёздную пыль: $reward, а без подсказок ещё +$bonus. Испытания дают в $multiplier раза больше.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Решено';

  @override
  String get statBest => 'Лучшее время';

  @override
  String get statAverage => 'В среднем';

  @override
  String get statNoHints => 'Решено без подсказок';

  @override
  String get statLevel => 'Текущий уровень';

  @override
  String get statTotal => 'Общее время';

  @override
  String get statHintsUsed => 'Использовано подсказок';

  @override
  String get statFewestMoves => 'Меньше всего ходов';

  @override
  String get statAverageMoves => 'Ходов в среднем';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (У$level)';
  }

  @override
  String get newRecord => 'Новый рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Решённых уровней пока нет. Статистика появится здесь после первого уровня.';

  @override
  String get rule1 =>
      'Поставьте в каждую клетку звезду или луну. Каждое нажатие меняет её: пусто → звезда → луна → пусто.';

  @override
  String get rule2 =>
      'В строке или столбце подряд может стоять не больше двух одинаковых символов.';

  @override
  String get rule3 => 'В каждой строке и столбце 3 звезды и 3 луны.';

  @override
  String get rule4 =>
      'Клетки, соединённые знаком =, должны быть одинаковыми, а знаком × разными.';

  @override
  String get rule5 =>
      'Каждую головоломку можно решить только логикой, без угадывания. Если застряли, Подсказка покажет следующий шаг и почему.';

  @override
  String get hintThreeInARow =>
      'Три одинаковых символа не могут стоять подряд. Измените одну из отмеченных клеток.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'й строке',
      'other': 'м столбце',
    });
    return 'В каждой строке и столбце должно быть 3 звезды и 3 луны. В отмеченно$_temp0 слишком много этого символа.';
  }

  @override
  String get hintSameBroken =>
      'В клетках, соединённых знаком =, должен быть один и тот же символ.';

  @override
  String get hintDifferentBroken =>
      'В клетках, соединённых знаком ×, должны быть разные символы.';

  @override
  String get hintWrongCell =>
      'Отмеченная клетка неверна. Сейчас ни одно правило не нарушено, но с этим символом головоломку не решить. Очистите клетку.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'В отмеченной клетке должна быть $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезды',
      'other': 'луны',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Рядом стоят две $_temp0. Три подряд нельзя, поэтому в отмеченной клетке должна быть $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звёздами',
      'other': 'лунами',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    return 'Между двумя $_temp0 всего одна пустая клетка. Если поставить туда ещё одну, получится три подряд, поэтому в отмеченной клетке должна быть $_temp1.';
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
    return 'Знак = означает, что клетки одинаковые. В соседней клетке $_temp0, поэтому и в отмеченной клетке должна быть $_temp1.';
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
    return 'Знак × означает, что клетки разные. В соседней клетке $_temp0, поэтому в отмеченной клетке должна быть $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'этой строке',
      'other': 'этом столбце',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'звезды',
      'other': 'луны',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'звёзды',
      'other': 'луны',
    });
    return 'В $_temp0 уже 3 $_temp1. В остальных клетках должны быть $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'этой строки',
      'other': 'этого столбца',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'луна',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'строки',
      'other': 'столбца',
    });
    return 'При любом допустимом заполнении $_temp0 в отмеченной клетке оказывается $_temp1. Рассмотрите пустые клетки и знаки $_temp2 вместе.';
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
