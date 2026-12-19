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
  String get daily => 'Головоломка дня';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Головоломка дня · $difficulty';
  }

  @override
  String get continueDaily => 'Продолжить головоломку дня';

  @override
  String todaysRanking(int rank) {
    return 'Рейтинг за сегодня · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Новая головоломка через $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get difficultyEasy => 'Лёгкая';

  @override
  String get difficultyMedium => 'Средняя';

  @override
  String get difficultyHard => 'Сложная';

  @override
  String get dailyLabel => 'Ежедневная';

  @override
  String get dailyStartBody =>
      'Засчитывается только первая попытка. Пока вы вне головоломки, время стоит.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Помощники в этой головоломке: Подсказка ×$hints, Отменить ×$undos. Без ошибок недоступно.';
  }

  @override
  String get dailyStart => 'Начать';

  @override
  String get dailyOfflineTitle => 'Нет интернета';

  @override
  String get dailyOfflineBody =>
      'Для головоломки дня нужно подключение к интернету. Попробуйте снова, когда будете онлайн.';

  @override
  String get dailyNotReady =>
      'Сегодняшняя головоломка ещё не готова. Попробуйте чуть позже.';

  @override
  String get dailyClosed =>
      'Головоломка этого дня закрыта. Следующая начнётся в 00:00 UTC.';

  @override
  String get dailyFailed => 'Что-то пошло не так. Попробуйте чуть позже.';

  @override
  String get dailyHelperUsedUp =>
      'Этот помощник уже израсходован в сегодняшней головоломке.';

  @override
  String get profileNameTitle => 'Имя профиля';

  @override
  String profileNameBody(int min, int max) {
    return 'Это имя увидят другие в рейтинге. $min–$max букв или цифр, между словами по одному пробелу.';
  }

  @override
  String get profileNameHint => 'Ваше имя';

  @override
  String get profileNameInvalid => 'Это имя не соответствует правилам.';

  @override
  String get save => 'Сохранить';

  @override
  String get dailySending => 'Отправка результата…';

  @override
  String get dailySendFailed =>
      'Не удалось отправить результат. Он будет отправлен, когда вы будете онлайн.';

  @override
  String get retry => 'Повторить';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ваше место: $rank из $players';
  }

  @override
  String get leaderboard => 'Рейтинг';

  @override
  String get leaderboardToday => 'Сегодня';

  @override
  String get leaderboardYesterday => 'Вчера';

  @override
  String get leaderboardNote => 'День сменяется в 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Её ещё никто не решил.';

  @override
  String get leaderboardNotPlayed => 'Вы не решили головоломку этого дня.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Призы для первой тройки (звёздная пыль): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Серия дней';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Заморозки: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Решайте головоломку дня каждый день, чтобы серия росла. Заморозка спасает пропущенный день, но не продлевает серию. Каждые $week дней вы получаете +$bonus звёздной пыли.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'До новой заморозки осталось решить головоломок дня: $solves.';
  }

  @override
  String get streakFreezeFull =>
      'Заморозок максимум. Новая начнёт копиться, когда вы используете одну.';

  @override
  String get prizeTitle => 'Поздравляем!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Вы заняли #$rank место во вчерашней головоломке дня! +$dust звёздной пыли';
  }

  @override
  String get freezeName => 'Заморозка серии';

  @override
  String freezeInfo(int max) {
    return 'Сохраняет серию, если вы пропустите день. Можно иметь не больше $max.';
  }

  @override
  String get freezeBuy => 'Купить';

  @override
  String freezeConfirm(int price) {
    return 'Купить 1 заморозку серии? Звёздная пыль: $price';
  }

  @override
  String get freezeBought => 'Заморозка серии куплена.';

  @override
  String get profileName => 'Имя профиля';

  @override
  String get change => 'Изменить';

  @override
  String freezeFull(int max) {
    return 'Можно иметь не больше заморозок: $max.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Привязать';

  @override
  String get linkedGooglePlay => 'Привязано';

  @override
  String get linkedGooglePlayDone =>
      'Ваш профиль привязан к Google Play. Привяжите его и на новом телефоне, и ваше имя, серия и прогресс перейдут вместе с вами.';

  @override
  String get linkedGooglePlaySwitched =>
      'Выполнен переход на профиль этого аккаунта Google Play.';

  @override
  String get linkFailed =>
      'Не удалось привязать Google Play. Попробуйте снова.';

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
  String get unlinkTitle => 'Отвязать Google Play?';

  @override
  String get unlinkBody =>
      'Прогресс останется на этом телефоне; облачное сохранение, имя и серия останутся в аккаунте Google Play. Чтобы сменить аккаунт, сначала смените его в приложении Play Games, затем снова нажмите здесь Привязать.';

  @override
  String get unlink => 'Отвязать';

  @override
  String get unlinkDone => 'Google Play отвязан.';

  @override
  String get adFreeActive => 'Без рекламы';

  @override
  String get redeemCode => 'Ввести код';

  @override
  String get redeemCodeBody =>
      'Введите полученный код. Каждый код действует один раз на аккаунт.';

  @override
  String get redeem => 'Применить';

  @override
  String get codeInvalid => 'Этот код недействителен. Проверьте буквы.';

  @override
  String get codeAlreadyUsed => 'Вы уже использовали этот код.';

  @override
  String get codeUsedUp => 'Лимит использований этого кода исчерпан.';

  @override
  String get codeExpired => 'Срок действия этого кода истёк.';

  @override
  String get codeOffline => 'Чтобы применить код, нужен интернет.';

  @override
  String get codeRedeemed => 'Код применён';

  @override
  String codeRewardDust(int dust) {
    return 'Звёздная пыль +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Реклама отключена';

  @override
  String codeRewardItem(String name) {
    return 'Новое: $name';
  }

  @override
  String get codeRewardNothingNew => 'У вас уже есть всё, что даёт этот код.';

  @override
  String get codeAdFreeLinkTip =>
      'Привяжите Google Play (Настройки), и отключение рекламы перейдёт на новый телефон.';

  @override
  String get shopDust => 'Пыль';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Звёздная пыль: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return 'На $percent% больше';
  }

  @override
  String get removeAds => 'Убрать рекламу';

  @override
  String get removeAdsBody =>
      'Больше никакой рекламы между уровнями. Остаётся в вашем аккаунте Google, в том числе на новом телефоне.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Добавлена звёздная пыль: $dustString.';
  }

  @override
  String get storePending =>
      'Платёж обрабатывается. Покупка будет зачислена, как только он пройдёт.';

  @override
  String get storeFailed => 'Покупка не прошла. Попробуйте снова.';

  @override
  String get storeUnavailable =>
      'Покупки сейчас недоступны. Убедитесь, что Google Play Маркет установлен и обновлён.';

  @override
  String get dailyReminder => 'Ежедневное напоминание';

  @override
  String get reminderTitle => 'Новая головоломка дня готова';

  @override
  String get reminderBody => 'Сегодняшняя головоломка ждёт вас.';

  @override
  String reminderBodyStreak(int count) {
    return 'Не прерывайте серию (дней: $count)!';
  }

  @override
  String get reminderAskTitle => 'Напомнить вам завтра?';

  @override
  String get reminderAskBody =>
      'Мы можем прислать уведомление, когда будет готова следующая головоломка дня. Отключить его можно в любой момент в Настройках.';

  @override
  String get reminderAskYes => 'Да, напомнить';

  @override
  String get reminderAskNo => 'Не сейчас';

  @override
  String get reminderDenied =>
      'Уведомления для этого приложения отключены. Их можно разрешить в настройках телефона.';

  @override
  String get cloudSaveTitle => 'Найдено облачное сохранение';

  @override
  String get cloudSaveBody =>
      'В этом аккаунте Google Play сохранён другой прогресс. Какой вы хотите оставить? Другой будет заменён.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Облако: Уровень $level · звёздная пыль: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Этот телефон: Уровень $level · звёздная пыль: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Облако';

  @override
  String get cloudSaveUsePhone => 'Этот телефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Облачное сохранение загружено: Уровень $level.';
  }

  @override
  String get deleteAccount => 'Удалить мой аккаунт';

  @override
  String get deleteAccountTitle => 'Удалить аккаунт?';

  @override
  String get deleteAccountBody =>
      'Имя профиля, серия, облачное сохранение и ваши строки в рейтинге будут удалены. Прогресс по уровням и звёздная пыль останутся на этом телефоне. Это действие нельзя отменить.';

  @override
  String get deleteAccountDone => 'Ваш аккаунт удалён.';

  @override
  String get delete => 'Удалить';

  @override
  String dailyServerError(String code) {
    return 'На сервере что-то пошло не так ($code). Попробуйте чуть позже.';
  }
}
