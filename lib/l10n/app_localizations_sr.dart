// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get subtitle => 'Логичка загонетка са звездама и месецима';

  @override
  String get play => 'Играј';

  @override
  String get continueGame => 'Настави';

  @override
  String get howToPlay => 'Како се игра';

  @override
  String get ok => 'У реду';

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
    return 'Настави · Ниво $n';
  }

  @override
  String get levels => 'Нивои';

  @override
  String get levelNotSolved => 'Још није решено';

  @override
  String get levelNoRecord =>
      'Овај ниво још нема рекорд. Реши га поново да га видиш овде.';

  @override
  String get recordTime => 'Најбоље време';

  @override
  String get recordMoves => 'Најмање потеза';

  @override
  String get recordNoHints => 'Без савета';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Не';

  @override
  String get cancel => 'Откажи';

  @override
  String get abandonTitle => 'Недовршен ниво';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Ниво $unfinished није завршен. Напустити га и отворити ниво $next? Напредак у недовршеном нивоу биће изгубљен.';
  }

  @override
  String get challenge => 'Изазов ✦';

  @override
  String get challengeBody =>
      'Овај ниво тражи мало више размишљања: можда ћеш морати да гледаш цео ред или колону одједном.';

  @override
  String get time => 'Време';

  @override
  String get moves => 'Потези';

  @override
  String get levelLabel => 'Ниво';

  @override
  String get hints => 'Савети';

  @override
  String get winTitle => 'Загонетка је решена';

  @override
  String get nextLevel => 'Следећи ниво';

  @override
  String get mainMenu => 'Главни мени';

  @override
  String get hint => 'Савет';

  @override
  String get hintTitle => 'Савет';

  @override
  String get hintMistakeTitle => 'Постоји грешка';

  @override
  String get applyHint => 'Постави';

  @override
  String get clearCell => 'Очисти';

  @override
  String get close => 'Затвори';

  @override
  String get undo => 'Поништи';

  @override
  String get restart => 'Испочетка';

  @override
  String get rewind => 'Без грешке';

  @override
  String get dust => 'Звездана прашина';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Бесплатно';

  @override
  String get shop => 'Продавница';

  @override
  String get shopThemes => 'Теме';

  @override
  String get shopStars => 'Звезде';

  @override
  String get shopMoons => 'Месеци';

  @override
  String get shopColors => 'Боје';

  @override
  String get helpers => 'Помагала';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Савет',
      'undo': 'Поништи',
      'other': 'Без грешке',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Показује следећи корак и зашто; ако на табли постоји грешка, прво њу.',
      'undo': 'Поништава твој последњи потез.',
      'other': 'Враћа таблу на последње потпуно исправно стање и поништава касније потезе.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Имаш: $n';
  }

  @override
  String get all => 'Све';

  @override
  String get confirmPurchase => 'Куповина';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Купи · $count × $name · прашина: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name за звездану прашину: $price. Потврђујеш?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Додато: $count × $name.';
  }

  @override
  String get colorFor => 'Боја:';

  @override
  String get forStars => 'Звезде';

  @override
  String get forMoons => 'Месеци';

  @override
  String get usedOnStars => 'на звездама';

  @override
  String get usedOnMoons => 'на месецима';

  @override
  String usedOn(String where) {
    return 'Користи се $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'месецима',
      'other': 'звездама',
    });
    return 'Ова боја се користи на $_temp0. Звезде и месеци не могу имати исту боју.';
  }

  @override
  String get inventory => 'Инвентар';

  @override
  String get inUse => 'У употреби';

  @override
  String get owned => 'Твоје';

  @override
  String get use => 'Користи';

  @override
  String buyFor(int price) {
    return 'Купи · звездана прашина: $price';
  }

  @override
  String get bought => 'Купљено и у употреби.';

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
      'night': 'Ноћ',
      'sunset': 'Залазак сунца',
      'ocean': 'Океан',
      'forest': 'Шума',
      'lavender': 'Лаванда',
      'aurora': 'Поларна светлост',
      'desert': 'Пустиња',
      'glacier': 'Глечер',
      'nebula': 'Галаксија',
      'coral': 'Гребен',
      'midnight': 'Поноћ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Сунце',
      'nova': 'Искра',
      'polar': 'Северњача',
      'vega': 'Вега',
      'halo': 'Ореол',
      'aurora': 'Зора',
      'comet': 'Комета',
      'zenith': 'Зенит',
      'ember': 'Жар',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сиријус',
      'dawn': 'Свитање',
      'pulse': 'Пулс',
      'prism': 'Призма',
      'cosmos': 'Космос',
      'flare': 'Пламен',
      'arctic': 'Мраз',
      'lotus': 'Лотос',
      'ion': 'Јон',
      'crown': 'Круна',
      'echo': 'Јека',
      'orbit': 'Орбита',
      'radiant': 'Сјај',
      'solstice': 'Солстициј',
      'mirage': 'Фатаморгана',
      'nebula': 'Маглина',
      'photon': 'Фотон',
      'celeste': 'Небо',
      'equinox': 'Еквиноциј',
      'lumen': 'Светло',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Срп',
      'dusk': 'Сумрак',
      'eclipse': 'Помрачење',
      'tide': 'Плима',
      'selene': 'Пун месец',
      'noctis': 'Тама',
      'crescent': 'Кратер',
      'velvet': 'Сомот',
      'indigo': 'Ноћно плава',
      'twilight': 'Вече',
      'dream': 'Сан',
      'misty': 'Магловит',
      'opal': 'Опал',
      'bluehour': 'Плави сат',
      'iris': 'Перуника',
      'astral': 'Звездан',
      'rosemoon': 'Ружичасти месец',
      'coral': 'Корал',
      'blush': 'Руменило',
      'amethyst': 'Аметист',
      'lavender': 'Мермер',
      'marine': 'Море',
      'lagoon': 'Увала',
      'mint': 'Поветарац',
      'jade': 'Жад',
      'pearl': 'Бисер',
      'frost': 'Иње',
      'silver': 'Сребро',
      'cloud': 'Памук',
      'moonstone': 'Месечев камен',
      'horizon': 'Хоризонт',
      'aether': 'Етар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Златна',
      'cb692f6': 'Љубичаста',
      'cfde047': 'Лимун',
      'cfbbf24': 'Сунцокрет',
      'cf59e0b': 'Ћилибар',
      'cd97706': 'Мед',
      'cfdba74': 'Бресква',
      'cfb923c': 'Мандарина',
      'cf97316': 'Наранџаста',
      'cff8a5b': 'Лосос',
      'cfb7185': 'Ружа',
      'cfda4af': 'Пудер роза',
      'cf472b6': 'Роза',
      'cf0abfc': 'Орхидеја',
      'ce879f9': 'Фуксија',
      'cd8b4fe': 'Јоргован',
      'cc084fc': 'Аметист',
      'ca78bfa': 'Љубица',
      'c8b5cf6': 'Грожђе',
      'ca5b4fc': 'Облак',
      'c818cf8': 'Зимзелен',
      'c7c83fd': 'Перуника',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Ледено плава',
      'c60a5fa': 'Небеско плава',
      'c38bdf8': 'Море',
      'c0ea5e9': 'Сафир',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Тиркизна',
      'c5eead4': 'Водено зелена',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Плавозелена',
      'c6ee7b7': 'Нана',
      'c86efac': 'Клица',
      'ca3e635': 'Лимета',
      'cbef264': 'Пистаћ',
      'cd9f99d': 'Чајно зелена',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x звездана прашина · Погледај рекламу';

  @override
  String dustAdOffer(int dust) {
    return 'Погледај рекламу +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Добијаш звездану прашину: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Награда је удвостручена: звездана прашина +$dust.';
  }

  @override
  String get adUnavailable =>
      'Реклама сада није могла да се учита. Покушај поново мало касније.';

  @override
  String get privacyOptions => 'Подешавања приватности';

  @override
  String get notEnoughDust =>
      'Немаш довољно звездане прашине. Решавај нивое да зарадиш још.';

  @override
  String get noMistakes => 'Нема грешака, твоја табла је на добром путу.';

  @override
  String get alreadyChecked =>
      'Ову таблу си већ проверио. Прво одиграј нови потез.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Звездана прашина: $dust · Савети: $hintTokens · Поништавања: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Савети +$hints, Поништавања +$undos';
  }

  @override
  String get settings => 'Подешавања';

  @override
  String get sfxVolume => 'Звучни ефекти';

  @override
  String get darkTheme => 'Тамна тема';

  @override
  String get vibration => 'Вибрација';

  @override
  String get language => 'Језик';

  @override
  String get languageSoon => 'Ускоро';

  @override
  String get backToMenu => 'Назад на главни мени';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Верзија $version';
  }

  @override
  String get tutorial => 'Упутство';

  @override
  String get openTutorial => 'Отвори упутство';

  @override
  String get skip => 'Прескочи';

  @override
  String get start => 'Крени';

  @override
  String get tutorialWrong => 'Још не, додирни још једном.';

  @override
  String get tutorialWell => 'Одлично!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Додирни и постави',
      'pair': 'Највише две једна до друге',
      'lineFull': 'Пола звезда, пола месеци',
      'constraint': 'Знакови = и ×',
      'other': 'Спреман си!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Сваки додир мења поље: празно → звезда → месец. Стави звезду у поље које светли.',
      'pair': 'У реду или колони не смеју стајати три иста симбола један до другог. Ако запнеш, помаже Савет: притисни дугме Савет доле.',
      'lineFull': 'Сваки ред и колона имају 3 звезде и 3 месеца. У овај ред је грешком стављен четврти месец. Поништи поништава твој последњи потез: притисни дугме Поништи.',
      'constraint': 'Поља спојена знаком = су иста, а знаком × различита. У твоја последња два потеза постоји грешка. Без грешке враћа таблу на последње потпуно исправно стање: притисни дугме Без грешке.',
      'other': 'Свака загонетка се решава само логиком, без погађања. Савет, Поништи и Без грешке су уз тебе на сваком нивоу. Уживај!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Савет показује следећи корак и зашто: поред два означена месеца не може стајати трећи. Стави звезду у поље које светли.',
      'lineFull':
          'Месец је поништен. Ред већ има 3 месеца; шта иде у последње поље?',
      'constraint': 'Погрешни потези су поништени. Суседно поље је месец, а између њих је =; шта иде у поље које светли?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Помагала и награде';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'На сваком нивоу имаш бесплатно: савети $hints, поништавања $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'На сваких $every нивоа, прво решавање доноси савете +$hints и поништавања +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Кад потрошиш бесплатна коришћења и жетоне, помагала коштају звездану прашину: савет $hint, поништавање $undo, Без грешке $rewind. Можеш их купити и унапред на картици Помагала у продавници.';
  }

  @override
  String get helperRuleCheck =>
      'Без грешке не проверава исту таблу двапут; одиграј нови потез пре поновне употребе.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Прво решавање новог нивоа доноси звездану прашину: $reward, а без савета још +$bonus. Изазови доносе $multiplier пута више.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Решено';

  @override
  String get statBest => 'Најбоље време';

  @override
  String get statAverage => 'Просек';

  @override
  String get statNoHints => 'Решено без савета';

  @override
  String get statLevel => 'Тренутни ниво';

  @override
  String get statTotal => 'Укупно време';

  @override
  String get statHintsUsed => 'Искоришћени савети';

  @override
  String get statFewestMoves => 'Најмање потеза';

  @override
  String get statAverageMoves => 'Просечно потеза';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Н$level)';
  }

  @override
  String get newRecord => 'Нови рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Још нема решених нивоа. Статистика ће се појавити овде након првог нивоа.';

  @override
  String get rule1 =>
      'У свако поље стави звезду или месец. Сваки додир га мења: празно → звезда → месец → празно.';

  @override
  String get rule2 =>
      'У реду или колони могу стајати највише два иста симбола један до другог.';

  @override
  String get rule3 => 'Сваки ред и колона имају 3 звезде и 3 месеца.';

  @override
  String get rule4 =>
      'Поља спојена знаком = морају бити иста, а знаком × различита.';

  @override
  String get rule5 =>
      'Свака загонетка може да се реши само логиком, без погађања. Ако запнеш, Савет ти показује следећи корак и зашто.';

  @override
  String get hintThreeInARow =>
      'Три иста симбола не смеју стајати један до другог. Промени једно од означених поља.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'ом реду',
      'other': 'ој колони',
    });
    return 'Сваки ред и колона морају имати 3 звезде и 3 месеца. У означен$_temp0 има превише овог симбола.';
  }

  @override
  String get hintSameBroken =>
      'Поља спојена знаком = морају имати исти симбол.';

  @override
  String get hintDifferentBroken =>
      'Поља спојена знаком × морају имати различите симболе.';

  @override
  String get hintWrongCell =>
      'Означено поље је погрешно. Тренутно се не крши ниједно правило, али са овим симболом загонетка нема решења. Очисти поље.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    return 'У означеном пољу мора бити $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезде',
      'other': 'месеци',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    return 'Један до другог стоје два симбола: $_temp0. Три иста заредом нису дозвољена, па у означеном пољу мора бити $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезде',
      'other': 'месеци',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    return 'Између два иста симбола ($_temp0) је само једно празно поље. Исти симбол тамо дао би три заредом, па у означеном пољу мора бити $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    return 'Знак = значи да су поља иста. У суседном пољу је $_temp0, па и у означеном пољу мора бити $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'звезда',
      'other': 'месец',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    return 'Знак × значи да су поља различита. У суседном пољу је $_temp0, па у означеном пољу мора бити $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Овај ред',
      'other': 'Ова колона',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'звезде',
      'other': 'месеци',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'звезде',
      'other': 'месеци',
    });
    return '$_temp0 већ има 3 симбола: $_temp1. У преосталим пољима морају бити $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'овог реда',
      'other': 'ове колоне',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'звезда',
      'other': 'месец',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'реду',
      'other': 'колони',
    });
    return 'Сваки исправан начин попуњавања $_temp0 ставља у означено поље: $_temp1. Размисли заједно о празним пољима и знаковима у $_temp2.';
  }

  @override
  String get daily => 'Дневна загонетка';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Дневна загонетка · $difficulty';
  }

  @override
  String get continueDaily => 'Настави дневну загонетку';

  @override
  String todaysRanking(int rank) {
    return 'Данашњи поредак · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Нова загонетка за $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String get difficultyEasy => 'Лако';

  @override
  String get difficultyMedium => 'Средње';

  @override
  String get difficultyHard => 'Тешко';

  @override
  String get dailyLabel => 'Дневна';

  @override
  String get dailyStartBody =>
      'Рачуна се само твој први покушај. Кад изађеш из загонетке, време стаје.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Помагала у овој загонетки: Савет ×$hints, Поништи ×$undos. Без грешке није доступно.';
  }

  @override
  String get dailyStart => 'Почни';

  @override
  String get dailyOfflineTitle => 'Нема интернета';

  @override
  String get dailyOfflineBody =>
      'За дневну загонетку потребна је интернет веза. Покушај поново кад будеш на мрежи.';

  @override
  String get dailyNotReady =>
      'Данашња загонетка још није спремна. Покушај мало касније.';

  @override
  String get dailyClosed =>
      'Загонетка овог дана је затворена. Следећа почиње у 00:00 UTC.';

  @override
  String get dailyFailed => 'Нешто није у реду. Покушај мало касније.';

  @override
  String get dailyHelperUsedUp =>
      'Ово помагало је потрошено за данашњу загонетку.';

  @override
  String get profileNameTitle => 'Име профила';

  @override
  String profileNameBody(int min, int max) {
    return 'Други ће видети ово име на ранг-листи. $min–$max слова или цифара, с једним размаком између речи.';
  }

  @override
  String get profileNameHint => 'Твоје име';

  @override
  String get profileNameInvalid => 'Ово име не одговара правилима.';

  @override
  String get save => 'Сачувај';

  @override
  String get dailySending => 'Шаљем твој резултат…';

  @override
  String get dailySendFailed =>
      'Резултат није послат. Биће послат кад будеш на мрежи.';

  @override
  String get retry => 'Покушај поново';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Твоје место: $rank од $players';
  }

  @override
  String get leaderboard => 'Ранг-листа';

  @override
  String get leaderboardToday => 'Данас';

  @override
  String get leaderboardYesterday => 'Јуче';

  @override
  String get leaderboardNote => 'Дан се мења у 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Још је нико није решио.';

  @override
  String get leaderboardNotPlayed => 'Ниси решио загонетку овог дана.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Награде за прва 3 (звездана прашина): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Дневни низ';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дана',
      few: '$n дана',
      one: '$n дан',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Замрзавања: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Решавај дневну загонетку сваки дан и низ ће ти расти. Замрзавање спасава пропуштени дан, али не продужава низ. Сваких $week дана добијаш +$bonus звездане прашине.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Реши још $solves дневних загонетки и добићеш замрзавање.';
  }

  @override
  String get streakFreezeFull =>
      'Замрзавања су ти пуна. Ново почиње да се скупља кад искористиш једно.';

  @override
  String get prizeTitle => 'Честитамо!';

  @override
  String prizeBody(int rank, int dust) {
    return 'У јучерашњој дневној загонетки био си #$rank! +$dust звездане прашине';
  }

  @override
  String get freezeName => 'Замрзавање низа';

  @override
  String freezeInfo(int max) {
    return 'Чува твој дневни низ кад пропустиш дан. Можеш их имати највише $max.';
  }

  @override
  String get freezeBuy => 'Купи';

  @override
  String freezeConfirm(int price) {
    return 'Купити 1 замрзавање низа? Звездана прашина: $price';
  }

  @override
  String get freezeBought => 'Замрзавање низа купљено.';

  @override
  String get profileName => 'Име профила';

  @override
  String get change => 'Промени';

  @override
  String freezeFull(int max) {
    return 'Можеш имати највише $max замрзавања.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Повежи';

  @override
  String get linkedGooglePlay => 'Повезано';

  @override
  String get linkedGooglePlayDone =>
      'Твој профил је повезан са Google Play. Повежи га и на новом телефону и твоје име, низ и напредак иду са тобом.';

  @override
  String get linkedGooglePlaySwitched =>
      'Пребачено на профил овог Google Play налога.';

  @override
  String get linkFailed =>
      'Повезивање са Google Play није успело. Покушај поново.';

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
  String get unlinkTitle => 'Прекинути везу са Google Play?';

  @override
  String get unlinkBody =>
      'Напредак остаје на овом телефону; снимак у облаку, име и низ остају на Google Play налогу. За промену налога прво га промени у апликацији Play Games, па овде поново додирни Повежи.';

  @override
  String get unlink => 'Прекини везу';

  @override
  String get unlinkDone => 'Веза са Google Play је прекинута.';

  @override
  String get adFreeActive => 'Без реклама';

  @override
  String get redeemCode => 'Искористи код';

  @override
  String get redeemCodeBody =>
      'Унеси код који си добио. Сваки код важи једном по налогу.';

  @override
  String get redeem => 'Искористи';

  @override
  String get codeInvalid => 'Овај код није важећи. Провери слова.';

  @override
  String get codeAlreadyUsed => 'Овај код си већ искористио.';

  @override
  String get codeUsedUp => 'Овај код је потрошен.';

  @override
  String get codeExpired => 'Овај код је истекао.';

  @override
  String get codeOffline => 'За коришћење кода потребан је интернет.';

  @override
  String get codeRedeemed => 'Код искоришћен';

  @override
  String codeRewardDust(int dust) {
    return 'Звездана прашина +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Рекламе уклоњене';

  @override
  String codeRewardItem(String name) {
    return 'Ново: $name';
  }

  @override
  String get codeRewardNothingNew => 'Већ имаш све што овај код даје.';

  @override
  String get codeAdFreeLinkTip =>
      'Повежи Google Play (Подешавања) и игра без реклама прелази са тобом на нови телефон.';

  @override
  String get shopDust => 'Прашина';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Звездана прашина: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% више';
  }

  @override
  String get removeAds => 'Уклони рекламе';

  @override
  String get removeAdsBody =>
      'Нема више реклама између нивоа. Остаје на твом Google налогу, и на новом телефону.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Додата звездана прашина: $dustString.';
  }

  @override
  String get storePending => 'Плаћање је на чекању. Биће додато чим прође.';

  @override
  String get storeFailed => 'Куповина није успела. Покушај поново.';

  @override
  String get storeUnavailable =>
      'Куповине тренутно нису доступне. Провери да ли је Google Play продавница инсталирана и ажурирана.';

  @override
  String get dailyReminder => 'Дневни подсетник';

  @override
  String get reminderTitle => 'Нова дневна загонетка је спремна';

  @override
  String get reminderBody => 'Данашња загонетка те чека.';

  @override
  String reminderBodyStreak(int count) {
    return 'Настави свој низ (дана: $count)!';
  }

  @override
  String get reminderAskTitle => 'Да те сутра подсетимо?';

  @override
  String get reminderAskBody =>
      'Можемо да пошаљемо обавештење кад следећа дневна загонетка буде спремна. Можеш да га искључиш у Подешавањима кад год желиш.';

  @override
  String get reminderAskYes => 'Да, подсети ме';

  @override
  String get reminderAskNo => 'Не сада';

  @override
  String get reminderDenied =>
      'Обавештења за ову апликацију су искључена. Можеш да их укључиш у подешавањима телефона.';

  @override
  String get cloudSaveTitle => 'Пронађен снимак у облаку';

  @override
  String get cloudSaveBody =>
      'Овај Google Play налог има сачуван други напредак. Који желиш да задржиш? Други ће бити замењен.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Облак: Ниво $level · звездана прашина: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Овај телефон: Ниво $level · звездана прашина: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Облак';

  @override
  String get cloudSaveUsePhone => 'Овај телефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Снимак из облака учитан: Ниво $level.';
  }

  @override
  String get deleteAccount => 'Избриши мој налог';

  @override
  String get deleteAccountTitle => 'Избрисати налог?';

  @override
  String get deleteAccountBody =>
      'Бришу се име профила, низ, снимак у облаку и твоји редови на ранг-листи. Напредак кроз нивое и звездана прашина остају на овом телефону. Ово се не може поништити.';

  @override
  String get deleteAccountDone => 'Твој налог је избрисан.';

  @override
  String get delete => 'Избриши';

  @override
  String dailyServerError(String code) {
    return 'Нешто није у реду на серверу ($code). Покушај мало касније.';
  }
}
