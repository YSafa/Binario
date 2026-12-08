// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get subtitle => 'Логічна головоломка із зірками та місяцями';

  @override
  String get play => 'Грати';

  @override
  String get continueGame => 'Продовжити';

  @override
  String get howToPlay => 'Як грати';

  @override
  String get ok => 'ОК';

  @override
  String get back => 'Назад';

  @override
  String level(int n) {
    return 'Рівень $n';
  }

  @override
  String playLevel(int n) {
    return 'Грати · Рівень $n';
  }

  @override
  String continueLevel(int n) {
    return 'Продовжити · Рівень $n';
  }

  @override
  String get levels => 'Рівні';

  @override
  String get levelNotSolved => 'Ще не розв\'язано';

  @override
  String get levelNoRecord =>
      'Цей рівень ще не має рекорду. Розв\'яжіть його ще раз, і він з\'явиться тут.';

  @override
  String get recordTime => 'Найкращий час';

  @override
  String get recordMoves => 'Найменше ходів';

  @override
  String get recordNoHints => 'Без підказок';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Ні';

  @override
  String get cancel => 'Скасувати';

  @override
  String get abandonTitle => 'Незавершений рівень';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Рівень $unfinished не завершено. Залишити його і відкрити рівень $next? Прогрес незавершеного рівня буде втрачено.';
  }

  @override
  String get challenge => 'Випробування ✦';

  @override
  String get challengeBody =>
      'Цей рівень потребує трохи більше роздумів: можливо, доведеться розглядати цілий рядок або стовпець одразу.';

  @override
  String get time => 'Час';

  @override
  String get moves => 'Ходи';

  @override
  String get levelLabel => 'Рівень';

  @override
  String get hints => 'Підказки';

  @override
  String get winTitle => 'Головоломку розв\'язано';

  @override
  String get nextLevel => 'Наступний рівень';

  @override
  String get mainMenu => 'Головне меню';

  @override
  String get hint => 'Підказка';

  @override
  String get hintTitle => 'Підказка';

  @override
  String get hintMistakeTitle => 'Є помилка';

  @override
  String get applyHint => 'Поставити';

  @override
  String get clearCell => 'Очистити';

  @override
  String get close => 'Закрити';

  @override
  String get undo => 'Скасувати хід';

  @override
  String get restart => 'Заново';

  @override
  String get rewind => 'Без помилок';

  @override
  String get dust => 'Зоряний пил';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Безкоштовно';

  @override
  String get shop => 'Крамниця';

  @override
  String get shopThemes => 'Теми';

  @override
  String get shopStars => 'Зірки';

  @override
  String get shopMoons => 'Місяці';

  @override
  String get shopColors => 'Кольори';

  @override
  String get helpers => 'Помічники';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Підказка',
      'undo': 'Скасувати хід',
      'other': 'Без помилок',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint':
          'Показує наступний крок і чому; якщо на полі є помилка, спершу її.',
      'undo': 'Скасовує ваш останній хід.',
      'other': 'Повертає поле до останнього повністю правильного стану і скасовує ходи після нього.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'У вас: $n';
  }

  @override
  String get all => 'Усі';

  @override
  String get confirmPurchase => 'Купівля';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купити · $count × $name · пил: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name за зоряний пил: $price. Підтвердити?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Додано: $count × $name.';
  }

  @override
  String get colorFor => 'Колір:';

  @override
  String get forStars => 'Зірки';

  @override
  String get forMoons => 'Місяці';

  @override
  String get usedOnStars => 'на зірках';

  @override
  String get usedOnMoons => 'на місяцях';

  @override
  String usedOn(String where) {
    return 'Використовується $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'місяцях',
      'other': 'зірках',
    });
    return 'Цей колір використовується на $_temp0. Зірки й місяці не можуть бути одного кольору.';
  }

  @override
  String get inventory => 'Інвентар';

  @override
  String get inUse => 'Використовується';

  @override
  String get owned => 'Ваше';

  @override
  String get use => 'Використати';

  @override
  String buyFor(int price) {
    return 'Купити · зоряний пил: $price';
  }

  @override
  String get bought => 'Куплено й використовується.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Вигляд: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ніч',
      'sunset': 'Захід сонця',
      'ocean': 'Океан',
      'forest': 'Ліс',
      'lavender': 'Лаванда',
      'aurora': 'Північне сяйво',
      'desert': 'Пустеля',
      'glacier': 'Льодовик',
      'nebula': 'Галактика',
      'coral': 'Риф',
      'midnight': 'Північ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Сонце',
      'nova': 'Іскра',
      'polar': 'Полярна',
      'vega': 'Вега',
      'halo': 'Ореол',
      'aurora': 'Зоря',
      'comet': 'Комета',
      'zenith': 'Зеніт',
      'ember': 'Жарина',
      'astra': 'Астра',
      'lyra': 'Ліра',
      'sirius': 'Сіріус',
      'dawn': 'Світанок',
      'pulse': 'Пульс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Полум\'я',
      'arctic': 'Мороз',
      'lotus': 'Лотос',
      'ion': 'Іон',
      'crown': 'Корона',
      'echo': 'Луна',
      'orbit': 'Орбіта',
      'radiant': 'Сяйво',
      'solstice': 'Сонцестояння',
      'mirage': 'Міраж',
      'nebula': 'Туманність',
      'photon': 'Фотон',
      'celeste': 'Небо',
      'equinox': 'Рівнодення',
      'lumen': 'Світло',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Серп',
      'dusk': 'Сутінки',
      'eclipse': 'Затемнення',
      'tide': 'Приплив',
      'selene': 'Повня',
      'noctis': 'Темрява',
      'crescent': 'Кратер',
      'velvet': 'Оксамит',
      'indigo': 'Нічна синь',
      'twilight': 'Вечір',
      'dream': 'Сон',
      'misty': 'Туманний',
      'opal': 'Опал',
      'bluehour': 'Синя година',
      'iris': 'Ірис',
      'astral': 'Зоряний',
      'rosemoon': 'Рожевий місяць',
      'coral': 'Корал',
      'blush': 'Рум\'янець',
      'amethyst': 'Аметист',
      'lavender': 'Мармур',
      'marine': 'Море',
      'lagoon': 'Затока',
      'mint': 'Бриз',
      'jade': 'Нефрит',
      'pearl': 'Перлина',
      'frost': 'Іній',
      'silver': 'Срібло',
      'cloud': 'Бавовна',
      'moonstone': 'Місячний камінь',
      'horizon': 'Обрій',
      'aether': 'Ефір',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Золотий',
      'cb692f6': 'Пурпуровий',
      'cfde047': 'Лимонний',
      'cfbbf24': 'Соняшниковий',
      'cf59e0b': 'Бурштиновий',
      'cd97706': 'Медовий',
      'cfdba74': 'Персиковий',
      'cfb923c': 'Мандариновий',
      'cf97316': 'Помаранчевий',
      'cff8a5b': 'Лососевий',
      'cfb7185': 'Трояндовий',
      'cfda4af': 'Пудровий',
      'cf472b6': 'Рожевий',
      'cf0abfc': 'Орхідея',
      'ce879f9': 'Фуксія',
      'cd8b4fe': 'Бузковий',
      'cc084fc': 'Аметистовий',
      'ca78bfa': 'Фіалковий',
      'c8b5cf6': 'Виноградний',
      'ca5b4fc': 'Хмарний',
      'c818cf8': 'Барвінок',
      'c7c83fd': 'Ірисовий',
      'c6366f1': 'Індиго',
      'c93c5fd': 'Крижаний',
      'c60a5fa': 'Небесний',
      'c38bdf8': 'Морський',
      'c0ea5e9': 'Сапфіровий',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Бірюзовий',
      'c5eead4': 'Колір морської хвилі',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Синьо-зелений',
      'c6ee7b7': 'М\'ятний',
      'c86efac': 'Паросток',
      'ca3e635': 'Лайм',
      'cbef264': 'Фісташковий',
      'cd9f99d': 'Чайний',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x зоряний пил · Переглянути рекламу';

  @override
  String dustAdOffer(int dust) {
    return 'Переглянути рекламу +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ви отримали зоряний пил: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Нагороду подвоєно: зоряний пил +$dust.';
  }

  @override
  String get adUnavailable =>
      'Зараз не вдалося завантажити рекламу. Спробуйте трохи пізніше.';

  @override
  String get privacyOptions => 'Налаштування конфіденційності';

  @override
  String get notEnoughDust =>
      'Недостатньо зоряного пилу. Розв\'язуйте рівні, щоб отримати більше.';

  @override
  String get noMistakes => 'Помилок немає, ваше поле на правильному шляху.';

  @override
  String get alreadyChecked =>
      'Ви вже перевіряли це поле. Спершу зробіть новий хід.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Зоряний пил: $dust · Підказки: $hintTokens · Скасування: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Підказки +$hints, Скасування +$undos';
  }

  @override
  String get settings => 'Налаштування';

  @override
  String get sfxVolume => 'Звукові ефекти';

  @override
  String get darkTheme => 'Темна тема';

  @override
  String get vibration => 'Вібрація';

  @override
  String get language => 'Мова';

  @override
  String get languageSoon => 'Незабаром';

  @override
  String get backToMenu => 'До головного меню';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Версія $version';
  }

  @override
  String get tutorial => 'Навчання';

  @override
  String get openTutorial => 'Відкрити навчання';

  @override
  String get skip => 'Пропустити';

  @override
  String get start => 'Почати';

  @override
  String get tutorialWrong => 'Ще ні, натисніть ще раз.';

  @override
  String get tutorialWell => 'Чудово!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Натисніть і поставте',
      'pair': 'Не більше двох поспіль',
      'lineFull': 'Половина зірок, половина місяців',
      'constraint': 'Знаки = і ×',
      'other': 'Ви готові!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Кожне натискання змінює клітинку: порожньо → зірка → місяць. Поставте зірку в клітинку, що світиться.',
      'pair': 'У рядку чи стовпці не може бути трьох однакових символів поспіль. Якщо застрягли, допоможе Підказка: натисніть кнопку Підказка внизу.',
      'lineFull': 'У кожному рядку і стовпці 3 зірки та 3 місяці. У цей рядок помилково поставили четвертий місяць. Скасувати хід скасовує ваш останній хід: натисніть кнопку Скасувати хід.',
      'constraint': 'Клітинки, з\'єднані знаком =, однакові, а знаком × різні. У двох останніх ходах є помилка. Без помилок повертає поле до останнього повністю правильного стану: натисніть кнопку Без помилок.',
      'other': 'Кожна головоломка розв\'язується лише логікою, без вгадування. Підказка, Скасувати хід і Без помилок з вами на кожному рівні. Приємної гри!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Підказка показує наступний крок і чому: поруч із двома позначеними місяцями не може бути третього. Поставте зірку в клітинку, що світиться.',
      'lineFull': 'Місяць скасовано. У рядку вже 3 місяці; що має бути в останній клітинці?',
      'constraint': 'Помилкові ходи скасовано. Сусідня клітинка — місяць, і між ними стоїть =; що має бути в клітинці, що світиться?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Помічники та нагороди';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На кожному рівні безкоштовно: підказки $hints, скасування $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Кожні $every рівнів перше розв\'язання дає підказки +$hints і скасування +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Коли безкоштовні використання й жетони закінчаться, помічники коштують зоряного пилу: підказка $hint, скасування $undo, Без помилок $rewind. Їх можна купити й заздалегідь на вкладці Помічники в крамниці.';
  }

  @override
  String get helperRuleCheck =>
      'Без помилок не перевіряє те саме поле двічі; зробіть новий хід, перш ніж використати знову.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Перше розв\'язання нового рівня дає зоряний пил: $reward, а без підказок ще +$bonus. Випробування дають у $multiplier рази більше.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Розв\'язано';

  @override
  String get statBest => 'Найкращий час';

  @override
  String get statAverage => 'У середньому';

  @override
  String get statNoHints => 'Розв\'язано без підказок';

  @override
  String get statLevel => 'Поточний рівень';

  @override
  String get statTotal => 'Загальний час';

  @override
  String get statHintsUsed => 'Використано підказок';

  @override
  String get statFewestMoves => 'Найменше ходів';

  @override
  String get statAverageMoves => 'Ходів у середньому';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Р$level)';
  }

  @override
  String get newRecord => 'Новий рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Розв\'язаних рівнів поки немає. Статистика з\'явиться тут після першого рівня.';

  @override
  String get rule1 =>
      'Поставте в кожну клітинку зірку або місяць. Кожне натискання змінює її: порожньо → зірка → місяць → порожньо.';

  @override
  String get rule2 =>
      'У рядку чи стовпці поспіль може стояти не більше двох однакових символів.';

  @override
  String get rule3 => 'У кожному рядку і стовпці 3 зірки та 3 місяці.';

  @override
  String get rule4 =>
      'Клітинки, з\'єднані знаком =, мають бути однаковими, а знаком × різними.';

  @override
  String get rule5 =>
      'Кожну головоломку можна розв\'язати лише логікою, без вгадування. Якщо застрягли, Підказка покаже наступний крок і чому.';

  @override
  String get hintThreeInARow =>
      'Три однакові символи не можуть стояти поспіль. Змініть одну з позначених клітинок.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'рядку',
      'other': 'стовпці',
    });
    return 'У кожному рядку і стовпці має бути 3 зірки та 3 місяці. У позначеному $_temp0 забагато цього символу.';
  }

  @override
  String get hintSameBroken =>
      'У клітинках, з\'єднаних знаком =, має бути той самий символ.';

  @override
  String get hintDifferentBroken =>
      'У клітинках, з\'єднаних знаком ×, мають бути різні символи.';

  @override
  String get hintWrongCell =>
      'Позначена клітинка неправильна. Зараз жодне правило не порушено, але з цим символом головоломку не розв\'язати. Очистьте клітинку.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    return 'У позначеній клітинці має бути $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зірки',
      'other': 'місяці',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    return 'Поруч стоять два символи: $_temp0. Три поспіль не можна, тому в позначеній клітинці має бути $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зірки',
      'other': 'місяці',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    return 'Між двома однаковими символами ($_temp0) лише одна порожня клітинка. Такий самий символ там дав би три поспіль, тому в позначеній клітинці має бути $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    return 'Знак = означає, що клітинки однакові. У сусідній клітинці $_temp0, тому й у позначеній клітинці має бути $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зірка',
      'other': 'місяць',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    return 'Знак × означає, що клітинки різні. У сусідній клітинці $_temp0, тому в позначеній клітинці має бути $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'цьому рядку',
      'other': 'цьому стовпці',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'зірки',
      'other': 'місяці',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'зірки',
      'other': 'місяці',
    });
    return 'У $_temp0 вже 3 символи: $_temp1. В інших клітинках мають бути $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'цього рядка',
      'other': 'цього стовпця',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зірка',
      'other': 'місяць',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'рядка',
      'other': 'стовпця',
    });
    return 'За будь-якого правильного заповнення $_temp0 у позначеній клітинці опиняється $_temp1. Розгляньте порожні клітинки й знаки $_temp2 разом.';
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
