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
  String get daily => 'Галаваломка дня';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Галаваломка дня · $difficulty';
  }

  @override
  String get continueDaily => 'Працягнуць галаваломку дня';

  @override
  String todaysRanking(int rank) {
    return 'Рэйтынг за сёння · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Новая галаваломка праз $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours гадз $minutes хв';
  }

  @override
  String get difficultyEasy => 'Лёгкая';

  @override
  String get difficultyMedium => 'Сярэдняя';

  @override
  String get difficultyHard => 'Складаная';

  @override
  String get dailyLabel => 'Штодзённая';

  @override
  String get dailyStartBody =>
      'Залічваецца толькі першая спроба. Пакуль вы па-за галаваломкай, час стаіць.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Памочнікі ў гэтай галаваломцы: Падказка ×$hints, Адмяніць ×$undos. Без памылак недаступна.';
  }

  @override
  String get dailyStart => 'Пачаць';

  @override
  String get dailyOfflineTitle => 'Няма інтэрнэту';

  @override
  String get dailyOfflineBody =>
      'Для галаваломкі дня патрэбна падключэнне да інтэрнэту. Паспрабуйце зноў, калі будзеце анлайн.';

  @override
  String get dailyNotReady =>
      'Сённяшняя галаваломка яшчэ не гатовая. Паспрабуйце крыху пазней.';

  @override
  String get dailyClosed =>
      'Галаваломка гэтага дня закрытая. Наступная пачнецца а 00:00 UTC.';

  @override
  String get dailyFailed => 'Нешта пайшло не так. Паспрабуйце крыху пазней.';

  @override
  String get dailyHelperUsedUp =>
      'Гэты памочнік ужо выкарыстаны ў сённяшняй галаваломцы.';

  @override
  String get profileNameTitle => 'Імя профілю';

  @override
  String profileNameBody(int min, int max) {
    return 'Гэта імя ўбачаць іншыя ў рэйтынгу. $min–$max літар або лічбаў, паміж словамі па адным прабеле.';
  }

  @override
  String get profileNameHint => 'Ваша імя';

  @override
  String get profileNameInvalid => 'Гэта імя не адпавядае правілам.';

  @override
  String get save => 'Захаваць';

  @override
  String get dailySending => 'Адпраўка выніку…';

  @override
  String get dailySendFailed =>
      'Не ўдалося адправіць вынік. Ён будзе адпраўлены, калі вы будзеце анлайн.';

  @override
  String get retry => 'Паўтарыць';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ваша месца: $rank з $players';
  }

  @override
  String get leaderboard => 'Рэйтынг';

  @override
  String get leaderboardToday => 'Сёння';

  @override
  String get leaderboardYesterday => 'Учора';

  @override
  String get leaderboardNote => 'Дзень мяняецца а 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Яе яшчэ ніхто не вырашыў.';

  @override
  String get leaderboardNotPlayed => 'Вы не вырашылі галаваломку гэтага дня.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Прызы для першай тройкі (зорны пыл): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Серыя дзён';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дзён',
      few: '$n дні',
      one: '$n дзень',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Замарозкі: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Вырашайце галаваломку дня кожны дзень, каб серыя расла. Замарозка ратуе прапушчаны дзень, але не падаўжае серыю. Кожныя $week дзён вы атрымліваеце +$bonus зорнага пылу.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Да новай замарозкі засталося вырашыць галаваломак дня: $solves.';
  }

  @override
  String get streakFreezeFull =>
      'Замарозак максімум. Новая пачне назапашвацца, калі вы выкарыстаеце адну.';

  @override
  String get prizeTitle => 'Віншуем!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Вы занялі #$rank месца ў учорашняй галаваломцы дня! +$dust зорнага пылу';
  }

  @override
  String get freezeName => 'Замарозка серыі';

  @override
  String freezeInfo(int max) {
    return 'Захоўвае серыю, калі вы прапусціце дзень. Можна мець не больш за $max.';
  }

  @override
  String get freezeBuy => 'Купіць';

  @override
  String freezeConfirm(int price) {
    return 'Купіць 1 замарозку серыі? Зорны пыл: $price';
  }

  @override
  String get freezeBought => 'Замарозка серыі набыта.';

  @override
  String get profileName => 'Імя профілю';

  @override
  String get change => 'Змяніць';

  @override
  String freezeFull(int max) {
    return 'Можна мець не больш за $max замарозак.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Прывязаць';

  @override
  String get linkedGooglePlay => 'Прывязана';

  @override
  String get linkedGooglePlayDone =>
      'Ваш профіль прывязаны да Google Play. Прывяжыце яго і на новым тэлефоне, і ваша імя, серыя і прагрэс пяройдуць разам з вамі.';

  @override
  String get linkedGooglePlaySwitched =>
      'Пераключана на профіль гэтага ўліковага запісу Google Play.';

  @override
  String get linkFailed =>
      'Не ўдалося прывязаць Google Play. Паспрабуйце зноў.';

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
  String get unlinkTitle => 'Адвязаць Google Play?';

  @override
  String get unlinkBody =>
      'Прагрэс застанецца на гэтым тэлефоне; воблачнае захаванне, імя і серыя застануцца ва ўліковым запісе Google Play. Каб змяніць уліковы запіс, спачатку змяніце яго ў праграме Play Games, а потым зноў націсніце тут Прывязаць.';

  @override
  String get unlink => 'Адвязаць';

  @override
  String get unlinkDone => 'Google Play адвязаны.';

  @override
  String get adFreeActive => 'Без рэкламы';

  @override
  String get redeemCode => 'Увесці код';

  @override
  String get redeemCodeBody =>
      'Увядзіце атрыманы код. Кожны код дзейнічае адзін раз для ўліковага запісу.';

  @override
  String get redeem => 'Ужыць';

  @override
  String get codeInvalid => 'Гэты код несапраўдны. Праверце літары.';

  @override
  String get codeAlreadyUsed => 'Вы ўжо выкарысталі гэты код.';

  @override
  String get codeUsedUp => 'Ліміт выкарыстанняў гэтага кода вычарпаны.';

  @override
  String get codeExpired => 'Тэрмін дзеяння гэтага кода скончыўся.';

  @override
  String get codeOffline => 'Каб ужыць код, патрэбны інтэрнэт.';

  @override
  String get codeRedeemed => 'Код ужыты';

  @override
  String codeRewardDust(int dust) {
    return 'Зорны пыл +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Рэклама адключана';

  @override
  String codeRewardItem(String name) {
    return 'Новае: $name';
  }

  @override
  String get codeRewardNothingNew => 'У вас ужо ёсць усё, што дае гэты код.';

  @override
  String get codeAdFreeLinkTip =>
      'Прывяжыце Google Play (Налады), і гульня без рэкламы пяройдзе на новы тэлефон.';

  @override
  String get shopDust => 'Пыл';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Зорны пыл: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return 'На $percent% больш';
  }

  @override
  String get removeAds => 'Прыбраць рэкламу';

  @override
  String get removeAdsBody =>
      'Больш ніякай рэкламы паміж узроўнямі. Застаецца ў вашым уліковым запісе Google, таксама на новым тэлефоне.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Дададзены зорны пыл: $dustString.';
  }

  @override
  String get storePending =>
      'Плацёж апрацоўваецца. Пакупка будзе залічана, як толькі ён пройдзе.';

  @override
  String get storeFailed => 'Пакупка не ўдалася. Паспрабуйце зноў.';

  @override
  String get storeUnavailable =>
      'Пакупкі зараз недаступныя. Пераканайцеся, што Google Play Store усталяваны і абноўлены.';

  @override
  String get dailyReminder => 'Штодзённае напамінанне';

  @override
  String get reminderTitle => 'Новая галаваломка дня гатовая';

  @override
  String get reminderBody => 'Сённяшняя галаваломка чакае вас.';

  @override
  String reminderBodyStreak(int count) {
    return 'Не перарывайце серыю (дзён: $count)!';
  }

  @override
  String get reminderAskTitle => 'Нагадаць вам заўтра?';

  @override
  String get reminderAskBody =>
      'Мы можам даслаць апавяшчэнне, калі будзе гатовая наступная галаваломка дня. Адключыць яго можна ў любы момант у Наладах.';

  @override
  String get reminderAskYes => 'Так, нагадаць';

  @override
  String get reminderAskNo => 'Не зараз';

  @override
  String get reminderDenied =>
      'Апавяшчэнні для гэтай праграмы адключаныя. Іх можна дазволіць у наладах тэлефона.';

  @override
  String get cloudSaveTitle => 'Знойдзена воблачнае захаванне';

  @override
  String get cloudSaveBody =>
      'У гэтым уліковым запісе Google Play захаваны іншы прагрэс. Які вы хочаце пакінуць? Іншы будзе заменены.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Воблака: Узровень $level · зорны пыл: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Гэты тэлефон: Узровень $level · зорны пыл: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Воблака';

  @override
  String get cloudSaveUsePhone => 'Гэты тэлефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Воблачнае захаванне загружана: Узровень $level.';
  }

  @override
  String get deleteAccount => 'Выдаліць мой уліковы запіс';

  @override
  String get deleteAccountTitle => 'Выдаліць уліковы запіс?';

  @override
  String get deleteAccountBody =>
      'Імя профілю, серыя, воблачнае захаванне і вашы радкі ў рэйтынгу будуць выдалены. Прагрэс па ўзроўнях і зорны пыл застануцца на гэтым тэлефоне. Гэта дзеянне нельга адмяніць.';

  @override
  String get deleteAccountDone => 'Ваш уліковы запіс выдалены.';

  @override
  String get delete => 'Выдаліць';

  @override
  String dailyServerError(String code) {
    return 'На серверы нешта пайшло не так ($code). Паспрабуйце крыху пазней.';
  }
}
