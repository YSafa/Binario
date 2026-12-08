// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get subtitle => 'Лагічная галаваломка з зоркамі і месяцамі';

  @override
  String get play => 'Гуляць';

  @override
  String get continueGame => 'Працягнуць';

  @override
  String get howToPlay => 'Як гуляць';

  @override
  String get ok => 'Добра';

  @override
  String get back => 'Назад';

  @override
  String level(int n) {
    return 'Узровень $n';
  }

  @override
  String playLevel(int n) {
    return 'Гуляць · Узровень $n';
  }

  @override
  String continueLevel(int n) {
    return 'Працягнуць · Узровень $n';
  }

  @override
  String get levels => 'Узроўні';

  @override
  String get levelNotSolved => 'Яшчэ не вырашаны';

  @override
  String get levelNoRecord =>
      'У гэтага ўзроўню пакуль няма рэкорду. Вырашыце яго яшчэ раз, і ён з\'явіцца тут.';

  @override
  String get recordTime => 'Лепшы час';

  @override
  String get recordMoves => 'Найменш хадоў';

  @override
  String get recordNoHints => 'Без падказак';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Не';

  @override
  String get cancel => 'Скасаваць';

  @override
  String get abandonTitle => 'Незавершаны ўзровень';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Узровень $unfinished не завершаны. Пакінуць яго і адкрыць узровень $next? Прагрэс незавершанага ўзроўню будзе страчаны.';
  }

  @override
  String get challenge => 'Выпрабаванне ✦';

  @override
  String get challengeBody =>
      'Гэты ўзровень патрабуе крыху больш разважанняў: магчыма, давядзецца разглядаць цэлы радок ці слупок адразу.';

  @override
  String get time => 'Час';

  @override
  String get moves => 'Хады';

  @override
  String get levelLabel => 'Узровень';

  @override
  String get hints => 'Падказкі';

  @override
  String get winTitle => 'Галаваломка вырашана';

  @override
  String get nextLevel => 'Наступны ўзровень';

  @override
  String get mainMenu => 'Галоўнае меню';

  @override
  String get hint => 'Падказка';

  @override
  String get hintTitle => 'Падказка';

  @override
  String get hintMistakeTitle => 'Ёсць памылка';

  @override
  String get applyHint => 'Паставіць';

  @override
  String get clearCell => 'Ачысціць';

  @override
  String get close => 'Закрыць';

  @override
  String get undo => 'Адмяніць';

  @override
  String get restart => 'Нанова';

  @override
  String get rewind => 'Без памылак';

  @override
  String get dust => 'Зорны пыл';

  @override
  String get token => 'Жэтон';

  @override
  String get free => 'Бясплатна';

  @override
  String get shop => 'Крама';

  @override
  String get shopThemes => 'Тэмы';

  @override
  String get shopStars => 'Зоркі';

  @override
  String get shopMoons => 'Месяцы';

  @override
  String get shopColors => 'Колеры';

  @override
  String get helpers => 'Памочнікі';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Падказка',
      'undo': 'Адмяніць',
      'other': 'Без памылак',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Паказвае наступны крок і чаму; калі на полі ёсць памылка, спачатку яе.',
      'undo': 'Адмяняе ваш апошні ход.',
      'other': 'Вяртае поле да апошняга цалкам правільнага стану і адмяняе хады пасля яго.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'У вас: $n';
  }

  @override
  String get all => 'Усе';

  @override
  String get confirmPurchase => 'Пакупка';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купіць · $count × $name · пыл: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name за зорны пыл: $price. Пацвердзіць?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Дададзена: $count × $name.';
  }

  @override
  String get colorFor => 'Колер:';

  @override
  String get forStars => 'Зоркі';

  @override
  String get forMoons => 'Месяцы';

  @override
  String get usedOnStars => 'на зорках';

  @override
  String get usedOnMoons => 'на месяцах';

  @override
  String usedOn(String where) {
    return 'Выкарыстоўваецца $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'месяцах',
      'other': 'зорках',
    });
    return 'Гэты колер выкарыстоўваецца на $_temp0. Зоркі і месяцы не могуць быць аднаго колеру.';
  }

  @override
  String get inventory => 'Інвентар';

  @override
  String get inUse => 'Выкарыстоўваецца';

  @override
  String get owned => 'Вашае';

  @override
  String get use => 'Выкарыстаць';

  @override
  String buyFor(int price) {
    return 'Купіць · зорны пыл: $price';
  }

  @override
  String get bought => 'Куплена і выкарыстоўваецца.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Выгляд: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Ноч',
      'sunset': 'Захад сонца',
      'ocean': 'Акіян',
      'forest': 'Лес',
      'lavender': 'Лаванда',
      'aurora': 'Паўночнае ззянне',
      'desert': 'Пустыня',
      'glacier': 'Ледавік',
      'nebula': 'Галактыка',
      'coral': 'Рыф',
      'midnight': 'Поўнач',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Сонца',
      'nova': 'Іскра',
      'polar': 'Палярная',
      'vega': 'Вега',
      'halo': 'Арэол',
      'aurora': 'Зара',
      'comet': 'Камета',
      'zenith': 'Зеніт',
      'ember': 'Вугольчык',
      'astra': 'Астра',
      'lyra': 'Ліра',
      'sirius': 'Сірыус',
      'dawn': 'Світанак',
      'pulse': 'Пульс',
      'prism': 'Прызма',
      'cosmos': 'Космас',
      'flare': 'Полымя',
      'arctic': 'Мароз',
      'lotus': 'Лотас',
      'ion': 'Іён',
      'crown': 'Карона',
      'echo': 'Рэха',
      'orbit': 'Арбіта',
      'radiant': 'Ззянне',
      'solstice': 'Сонцастаянне',
      'mirage': 'Міраж',
      'nebula': 'Туманнасць',
      'photon': 'Фатон',
      'celeste': 'Неба',
      'equinox': 'Раўнадзенства',
      'lumen': 'Святло',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Серп',
      'dusk': 'Змрок',
      'eclipse': 'Зацьменне',
      'tide': 'Прыліў',
      'selene': 'Поўня',
      'noctis': 'Цемра',
      'crescent': 'Кратэр',
      'velvet': 'Аксаміт',
      'indigo': 'Начная сінь',
      'twilight': 'Вечар',
      'dream': 'Сон',
      'misty': 'Туманны',
      'opal': 'Апал',
      'bluehour': 'Сіняя гадзіна',
      'iris': 'Касач',
      'astral': 'Зорны',
      'rosemoon': 'Ружовы месяц',
      'coral': 'Карал',
      'blush': 'Румянец',
      'amethyst': 'Аметыст',
      'lavender': 'Мармур',
      'marine': 'Мора',
      'lagoon': 'Затока',
      'mint': 'Брыз',
      'jade': 'Нефрыт',
      'pearl': 'Жэмчуг',
      'frost': 'Шэрань',
      'silver': 'Срэбра',
      'cloud': 'Бавоўна',
      'moonstone': 'Месяцовы камень',
      'horizon': 'Гарызонт',
      'aether': 'Эфір',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Залаты',
      'cb692f6': 'Пурпурны',
      'cfde047': 'Цытрынавы',
      'cfbbf24': 'Сланечнікавы',
      'cf59e0b': 'Бурштынавы',
      'cd97706': 'Мядовы',
      'cfdba74': 'Персікавы',
      'cfb923c': 'Мандарынавы',
      'cf97316': 'Аранжавы',
      'cff8a5b': 'Ласасёвы',
      'cfb7185': 'Ружавы',
      'cfda4af': 'Пудравы',
      'cf472b6': 'Ярка-ружовы',
      'cf0abfc': 'Архідэя',
      'ce879f9': 'Фуксія',
      'cd8b4fe': 'Бэзавы',
      'cc084fc': 'Аметыставы',
      'ca78bfa': 'Фіялкавы',
      'c8b5cf6': 'Вінаградны',
      'ca5b4fc': 'Воблачны',
      'c818cf8': 'Барвінак',
      'c7c83fd': 'Касачовы',
      'c6366f1': 'Індыга',
      'c93c5fd': 'Ледзяны',
      'c60a5fa': 'Нябесны',
      'c38bdf8': 'Марскі',
      'c0ea5e9': 'Сапфіравы',
      'c67e8f9': 'Аквамарын',
      'c22d3ee': 'Бірузовы',
      'c5eead4': 'Колер марской хвалі',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Сіне-зялёны',
      'c6ee7b7': 'Мятны',
      'c86efac': 'Парастак',
      'ca3e635': 'Лайм',
      'cbef264': 'Фісташкавы',
      'cd9f99d': 'Чайны',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x зорны пыл · Глядзець рэкламу';

  @override
  String dustAdOffer(int dust) {
    return 'Глядзець рэкламу +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Вы атрымалі зорны пыл: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Узнагарода падвоена: зорны пыл +$dust.';
  }

  @override
  String get adUnavailable =>
      'Зараз не ўдалося загрузіць рэкламу. Паспрабуйце крыху пазней.';

  @override
  String get privacyOptions => 'Налады прыватнасці';

  @override
  String get notEnoughDust =>
      'Не хапае зорнага пылу. Вырашайце ўзроўні, каб атрымаць больш.';

  @override
  String get noMistakes => 'Памылак няма, ваша поле на правільным шляху.';

  @override
  String get alreadyChecked =>
      'Вы ўжо правяралі гэта поле. Спачатку зрабіце новы ход.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Зорны пыл: $dust · Падказкі: $hintTokens · Адмены: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Падказкі +$hints, Адмены +$undos';
  }

  @override
  String get settings => 'Налады';

  @override
  String get sfxVolume => 'Гукавыя эфекты';

  @override
  String get darkTheme => 'Цёмная тэма';

  @override
  String get vibration => 'Вібрацыя';

  @override
  String get language => 'Мова';

  @override
  String get languageSoon => 'Хутка';

  @override
  String get backToMenu => 'У галоўнае меню';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Версія $version';
  }

  @override
  String get tutorial => 'Навучанне';

  @override
  String get openTutorial => 'Адкрыць навучанне';

  @override
  String get skip => 'Прапусціць';

  @override
  String get start => 'Пачаць';

  @override
  String get tutorialWrong => 'Пакуль не, націсніце яшчэ раз.';

  @override
  String get tutorialWell => 'Выдатна!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Націсніце і пастаўце',
      'pair': 'Не больш за дзве запар',
      'lineFull': 'Палова зорак, палова месяцаў',
      'constraint': 'Знакі = і ×',
      'other': 'Вы гатовыя!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Кожнае націсканне змяняе клетку: пуста → зорка → месяц. Пастаўце зорку ў клетку, якая свеціцца.',
      'pair': 'У радку ці слупку не можа быць трох аднолькавых сімвалаў запар. Калі затрымаліся, дапаможа Падказка: націсніце кнопку Падказка ўнізе.',
      'lineFull': 'У кожным радку і слупку 3 зоркі і 3 месяцы. У гэты радок памылкова паставілі чацвёрты месяц. Адмяніць адмяняе ваш апошні ход: націсніце кнопку Адмяніць.',
      'constraint': 'Клеткі, злучаныя знакам =, аднолькавыя, а знакам × розныя. У двух апошніх хадах ёсць памылка. Без памылак вяртае поле да апошняга цалкам правільнага стану: націсніце кнопку Без памылак.',
      'other': 'Кожная галаваломка вырашаецца толькі логікай, без адгадвання. Падказка, Адмяніць і Без памылак з вамі на кожным узроўні. Прыемнай гульні!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Падказка паказвае наступны крок і чаму: побач з двума адзначанымі месяцамі не можа быць трэцяга. Пастаўце зорку ў клетку, якая свеціцца.',
      'lineFull': 'Месяц адменены. У радку ўжо 3 месяцы; што павінна быць у апошняй клетцы?',
      'constraint': 'Памылковыя хады адменены. Суседняя клетка — месяц, і паміж імі стаіць =; што павінна быць у клетцы, якая свеціцца?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Памочнікі і ўзнагароды';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На кожным узроўні бясплатна: падказкі $hints, адмены $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Кожныя $every узроўняў першае рашэнне дае падказкі +$hints і адмены +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Калі бясплатныя выкарыстанні і жэтоны скончацца, памочнікі каштуюць зорнага пылу: падказка $hint, адмена $undo, Без памылак $rewind. Іх можна купіць і загадзя ва ўкладцы Памочнікі ў краме.';
  }

  @override
  String get helperRuleCheck =>
      'Без памылак не правярае адно і тое ж поле двойчы; зрабіце новы ход, перш чым выкарыстаць зноў.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Першае рашэнне новага ўзроўню дае зорны пыл: $reward, а без падказак яшчэ +$bonus. Выпрабаванні даюць у $multiplier разы больш.';
  }

  @override
  String get statsTitle => 'Статыстыка';

  @override
  String get statSolved => 'Вырашана';

  @override
  String get statBest => 'Лепшы час';

  @override
  String get statAverage => 'У сярэднім';

  @override
  String get statNoHints => 'Вырашана без падказак';

  @override
  String get statLevel => 'Бягучы ўзровень';

  @override
  String get statTotal => 'Агульны час';

  @override
  String get statHintsUsed => 'Выкарыстана падказак';

  @override
  String get statFewestMoves => 'Найменш хадоў';

  @override
  String get statAverageMoves => 'Хадоў у сярэднім';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (У$level)';
  }

  @override
  String get newRecord => 'Новы рэкорд!';

  @override
  String get record => 'Рэкорд';

  @override
  String get statsEmpty =>
      'Вырашаных узроўняў пакуль няма. Статыстыка з\'явіцца тут пасля першага ўзроўню.';

  @override
  String get rule1 =>
      'Пастаўце ў кожную клетку зорку ці месяц. Кожнае націсканне змяняе яе: пуста → зорка → месяц → пуста.';

  @override
  String get rule2 =>
      'У радку ці слупку запар можа стаяць не больш за два аднолькавыя сімвалы.';

  @override
  String get rule3 => 'У кожным радку і слупку 3 зоркі і 3 месяцы.';

  @override
  String get rule4 =>
      'Клеткі, злучаныя знакам =, павінны быць аднолькавымі, а знакам × рознымі.';

  @override
  String get rule5 =>
      'Кожную галаваломку можна вырашыць толькі логікай, без адгадвання. Калі затрымаліся, Падказка пакажа наступны крок і чаму.';

  @override
  String get hintThreeInARow =>
      'Тры аднолькавыя сімвалы не могуць стаяць запар. Змяніце адну з адзначаных клетак.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'радку',
      'other': 'слупку',
    });
    return 'У кожным радку і слупку павінна быць 3 зоркі і 3 месяцы. У адзначаным $_temp0 занадта шмат гэтага сімвала.';
  }

  @override
  String get hintSameBroken =>
      'У клетках, злучаных знакам =, павінен быць адзін і той жа сімвал.';

  @override
  String get hintDifferentBroken =>
      'У клетках, злучаных знакам ×, павінны быць розныя сімвалы.';

  @override
  String get hintWrongCell =>
      'Адзначаная клетка няправільная. Зараз ніводнае правіла не парушана, але з гэтым сімвалам галаваломку не вырашыць. Ачысціце клетку.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    return 'У адзначанай клетцы павінна быць $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зоркі',
      'other': 'месяцы',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    return 'Побач стаяць два сімвалы: $_temp0. Тры запар нельга, таму ў адзначанай клетцы павінна быць $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зоркі',
      'other': 'месяцы',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    return 'Паміж двума аднолькавымі сімваламі ($_temp0) толькі адна пустая клетка. Такі ж сімвал там даў бы тры запар, таму ў адзначанай клетцы павінна быць $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    return 'Знак = азначае, што клеткі аднолькавыя. У суседняй клетцы $_temp0, таму і ў адзначанай клетцы павінна быць $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'зорка',
      'other': 'месяц',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    return 'Знак × азначае, што клеткі розныя. У суседняй клетцы $_temp0, таму ў адзначанай клетцы павінна быць $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'гэтым радку',
      'other': 'гэтым слупку',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'зоркі',
      'other': 'месяцы',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'зоркі',
      'other': 'месяцы',
    });
    return 'У $_temp0 ужо 3 сімвалы: $_temp1. У астатніх клетках павінны быць $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'гэтага радка',
      'other': 'гэтага слупка',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'зорка',
      'other': 'месяц',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'радка',
      'other': 'слупка',
    });
    return 'Пры любым правільным запаўненні $_temp0 у адзначанай клетцы аказваецца $_temp1. Разгледзьце пустыя клеткі і знакі $_temp2 разам.';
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
