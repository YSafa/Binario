// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get subtitle => 'Жұлдыздар мен айлардан тұратын логикалық жұмбақ';

  @override
  String get play => 'Ойнау';

  @override
  String get continueGame => 'Жалғастыру';

  @override
  String get howToPlay => 'Қалай ойнау керек';

  @override
  String get ok => 'Жарайды';

  @override
  String get back => 'Артқа';

  @override
  String level(int n) {
    return '$n-деңгей';
  }

  @override
  String playLevel(int n) {
    return 'Ойнау · $n-деңгей';
  }

  @override
  String continueLevel(int n) {
    return 'Жалғастыру · $n-деңгей';
  }

  @override
  String get levels => 'Деңгейлер';

  @override
  String get levelNotSolved => 'Әлі шешілмеген';

  @override
  String get levelNoRecord =>
      'Бұл деңгейде әлі рекорд жоқ. Оны қайта шешсеңіз, рекорд осында көрінеді.';

  @override
  String get recordTime => 'Ең жақсы уақыт';

  @override
  String get recordMoves => 'Ең аз жүріс';

  @override
  String get recordNoHints => 'Кеңессіз';

  @override
  String get yes => 'Иә';

  @override
  String get no => 'Жоқ';

  @override
  String get cancel => 'Бас тарту';

  @override
  String get abandonTitle => 'Аяқталмаған деңгей';

  @override
  String abandonBody(int unfinished, int next) {
    return '$unfinished-деңгей аяқталмаған. Оны қалдырып, $next-деңгейді ашасыз ба? Аяқталмаған деңгейдегі нәтиже жоғалады.';
  }

  @override
  String get challenge => 'Сынақ ✦';

  @override
  String get challengeBody =>
      'Бұл деңгей сәл көбірек ойлануды талап етеді: бүкіл жолға не бағанға бірден қарауға тура келуі мүмкін.';

  @override
  String get time => 'Уақыт';

  @override
  String get moves => 'Жүрістер';

  @override
  String get levelLabel => 'Деңгей';

  @override
  String get hints => 'Кеңестер';

  @override
  String get winTitle => 'Жұмбақ шешілді';

  @override
  String get nextLevel => 'Келесі деңгей';

  @override
  String get mainMenu => 'Басты мәзір';

  @override
  String get hint => 'Кеңес';

  @override
  String get hintTitle => 'Кеңес';

  @override
  String get hintMistakeTitle => 'Қате бар';

  @override
  String get applyHint => 'Қою';

  @override
  String get clearCell => 'Тазалау';

  @override
  String get close => 'Жабу';

  @override
  String get undo => 'Болдырмау';

  @override
  String get restart => 'Қайтадан';

  @override
  String get rewind => 'Қатесіз';

  @override
  String get dust => 'Жұлдыз шаңы';

  @override
  String get token => 'Жетон';

  @override
  String get free => 'Тегін';

  @override
  String get shop => 'Дүкен';

  @override
  String get shopThemes => 'Тақырыптар';

  @override
  String get shopStars => 'Жұлдыздар';

  @override
  String get shopMoons => 'Айлар';

  @override
  String get shopColors => 'Түстер';

  @override
  String get helpers => 'Көмекшілер';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Кеңес',
      'undo': 'Болдырмау',
      'other': 'Қатесіз',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Келесі қадамды және себебін көрсетеді; тақтада қате болса, алдымен соны.',
      'undo': 'Соңғы жүрісіңізді болдырмайды.',
      'other': 'Тақтаны соңғы рет толық дұрыс болған күйіне қайтарып, одан кейінгі жүрістерді болдырмайды.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Сізде: $n';
  }

  @override
  String get all => 'Барлығы';

  @override
  String get confirmPurchase => 'Сатып алу';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Сатып алу · $count × $name · шаң: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name, бағасы жұлдыз шаңы: $price. Растайсыз ба?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Қосылды: $count × $name.';
  }

  @override
  String get colorFor => 'Түс:';

  @override
  String get forStars => 'Жұлдыздар';

  @override
  String get forMoons => 'Айлар';

  @override
  String get usedOnStars => 'жұлдыздарда';

  @override
  String get usedOnMoons => 'айларда';

  @override
  String usedOn(String where) {
    return 'Қолданылуда: $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'айларда',
      'other': 'жұлдыздарда',
    });
    return 'Бұл түс $_temp0 қолданылуда. Жұлдыздар мен айлар бір түсті бола алмайды.';
  }

  @override
  String get inventory => 'Қойма';

  @override
  String get inUse => 'Қолданылуда';

  @override
  String get owned => 'Сіздікі';

  @override
  String get use => 'Қолдану';

  @override
  String buyFor(int price) {
    return 'Сатып алу · жұлдыз шаңы: $price';
  }

  @override
  String get bought => 'Сатып алынды және қолданылуда.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Көрініс: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Түн',
      'sunset': 'Күн батуы',
      'ocean': 'Мұхит',
      'forest': 'Орман',
      'lavender': 'Лаванда',
      'aurora': 'Солтүстік шұғыласы',
      'desert': 'Шөл',
      'glacier': 'Мұздық',
      'nebula': 'Галактика',
      'coral': 'Риф',
      'midnight': 'Түн ортасы',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Күн',
      'nova': 'Ұшқын',
      'polar': 'Темірқазық',
      'vega': 'Вега',
      'halo': 'Нұр шеңбері',
      'aurora': 'Таң шапағы',
      'comet': 'Құйрықты жұлдыз',
      'zenith': 'Зенит',
      'ember': 'Шоқ',
      'astra': 'Астра',
      'lyra': 'Лира',
      'sirius': 'Сириус',
      'dawn': 'Таң',
      'pulse': 'Пульс',
      'prism': 'Призма',
      'cosmos': 'Ғарыш',
      'flare': 'Жалын',
      'arctic': 'Аяз',
      'lotus': 'Лотос',
      'ion': 'Ион',
      'crown': 'Тәж',
      'echo': 'Жаңғырық',
      'orbit': 'Орбита',
      'radiant': 'Нұр',
      'solstice': 'Күн тоқырауы',
      'mirage': 'Сағым',
      'nebula': 'Тұманды',
      'photon': 'Фотон',
      'celeste': 'Аспан',
      'equinox': 'Күн мен түннің теңелуі',
      'lumen': 'Жарық',
      'quasar': 'Квазар',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Жаңа ай',
      'dusk': 'Ымырт',
      'eclipse': 'Тұтылу',
      'tide': 'Тасу',
      'selene': 'Толған ай',
      'noctis': 'Қараңғылық',
      'crescent': 'Кратер',
      'velvet': 'Барқыт',
      'indigo': 'Түнгі көк',
      'twilight': 'Кеш',
      'dream': 'Түс',
      'misty': 'Тұманды ай',
      'opal': 'Опал',
      'bluehour': 'Көк сағат',
      'iris': 'Құртқашаш',
      'astral': 'Жұлдызды',
      'rosemoon': 'Қызғылт ай',
      'coral': 'Маржан',
      'blush': 'Ұят қызыл',
      'amethyst': 'Аметист',
      'lavender': 'Мәрмәр',
      'marine': 'Теңіз',
      'lagoon': 'Шығанақ',
      'mint': 'Самал',
      'jade': 'Нефрит',
      'pearl': 'Інжу',
      'frost': 'Қырау',
      'silver': 'Күміс',
      'cloud': 'Мақта',
      'moonstone': 'Ай тасы',
      'horizon': 'Көкжиек',
      'aether': 'Эфир',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Алтын',
      'cb692f6': 'Күлгін',
      'cfde047': 'Лимон',
      'cfbbf24': 'Күнбағыс',
      'cf59e0b': 'Янтарь',
      'cd97706': 'Бал',
      'cfdba74': 'Шабдалы',
      'cfb923c': 'Мандарин',
      'cf97316': 'Сарғылт',
      'cff8a5b': 'Албырт',
      'cfb7185': 'Раушан',
      'cfda4af': 'Ақшыл қызғылт',
      'cf472b6': 'Қызғылт',
      'cf0abfc': 'Орхидея',
      'ce879f9': 'Фуксия',
      'cd8b4fe': 'Сирень',
      'cc084fc': 'Аметист',
      'ca78bfa': 'Шегіргүл',
      'c8b5cf6': 'Жүзім',
      'ca5b4fc': 'Бұлт',
      'c818cf8': 'Барвинок',
      'c7c83fd': 'Ирис',
      'c6366f1': 'Индиго',
      'c93c5fd': 'Мұз көк',
      'c60a5fa': 'Аспан көк',
      'c38bdf8': 'Теңіз',
      'c0ea5e9': 'Сапфир',
      'c67e8f9': 'Аквамарин',
      'c22d3ee': 'Көгілдір',
      'c5eead4': 'Су жасылы',
      'c2dd4bf': 'Лагуна',
      'c14b8a6': 'Көкшіл жасыл',
      'c6ee7b7': 'Жалбыз',
      'c86efac': 'Өскін',
      'ca3e635': 'Лайм',
      'cbef264': 'Пісте',
      'cd9f99d': 'Шай жасылы',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x жұлдыз шаңы · Жарнама көру';

  @override
  String dustAdOffer(int dust) {
    return 'Жарнама көру +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Жұлдыз шаңын алдыңыз: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Сыйлық екі еселенді: жұлдыз шаңы +$dust.';
  }

  @override
  String get adUnavailable =>
      'Жарнаманы қазір жүктеу мүмкін болмады. Сәлден соң қайталап көріңіз.';

  @override
  String get privacyOptions => 'Құпиялылық баптаулары';

  @override
  String get notEnoughDust =>
      'Жұлдыз шаңы жеткіліксіз. Көбірек алу үшін деңгейлерді шешіңіз.';

  @override
  String get noMistakes => 'Қате жоқ, тақтаңыз дұрыс жолда.';

  @override
  String get alreadyChecked =>
      'Бұл тақтаны тексеріп қойдыңыз. Алдымен жаңа жүріс жасаңыз.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Жұлдыз шаңы: $dust · Кеңестер: $hintTokens · Болдырмаулар: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Кеңестер +$hints, Болдырмаулар +$undos';
  }

  @override
  String get settings => 'Баптаулар';

  @override
  String get sfxVolume => 'Дыбыс әсерлері';

  @override
  String get darkTheme => 'Қараңғы тақырып';

  @override
  String get vibration => 'Діріл';

  @override
  String get language => 'Тіл';

  @override
  String get languageSoon => 'Жақында';

  @override
  String get backToMenu => 'Басты мәзірге оралу';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Нұсқа $version';
  }

  @override
  String get tutorial => 'Оқыту';

  @override
  String get openTutorial => 'Оқытуды ашу';

  @override
  String get skip => 'Өткізіп жіберу';

  @override
  String get start => 'Бастау';

  @override
  String get tutorialWrong => 'Әлі емес, тағы бір рет басыңыз.';

  @override
  String get tutorialWell => 'Тамаша!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Басып қойыңыз',
      'pair': 'Қатар ең көбі екеу',
      'lineFull': 'Жартысы жұлдыз, жартысы ай',
      'constraint': '= және × белгілері',
      'other': 'Сіз дайынсыз!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Ұяшықты әр басу оны өзгертеді: бос → жұлдыз → ай. Жарқыраған ұяшыққа жұлдыз қойыңыз.',
      'pair': 'Жолда не бағанда үш бірдей белгі қатар тұра алмайды. Қиналсаңыз, Кеңес көмектеседі: төмендегі Кеңес түймесін басыңыз.',
      'lineFull': 'Әр жол мен бағанда 3 жұлдыз және 3 ай бар. Бұл жолға қателесіп төртінші ай қойылған. Болдырмау соңғы жүрісіңізді болдырмайды: Болдырмау түймесін басыңыз.',
      'constraint': '= арқылы қосылған ұяшықтар бірдей, × арқылы қосылғандар әртүрлі. Соңғы екі жүрісіңізде қате бар. Қатесіз тақтаны соңғы рет толық дұрыс болған күйіне қайтарады: Қатесіз түймесін басыңыз.',
      'other': 'Әр жұмбақ тек логикамен, болжамсыз шешіледі. Кеңес, Болдырмау және Қатесіз әр деңгейде сізбен бірге. Сәтті ойын!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Кеңес келесі қадамды және себебін көрсетеді: белгіленген екі айдың жанына үшінші ай тұра алмайды. Жарқыраған ұяшыққа жұлдыз қойыңыз.',
      'lineFull': 'Ай болдырылмады. Жолда 3 ай бар; соңғы ұяшыққа не қойылады?',
      'constraint': 'Қате жүрістер болдырылмады. Көрші ұяшық — ай, араларында = бар; жарқыраған ұяшыққа не қойылады?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Көмекшілер мен сыйлықтар';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Әр деңгейде тегін: кеңестер $hints, болдырмаулар $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Әр $every деңгей сайын алғашқы шешім кеңестер +$hints және болдырмаулар +$undos береді.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Тегін пайдаланулар мен жетондар таусылғанда, көмекшілер жұлдыз шаңымен төленеді: кеңес $hint, болдырмау $undo, Қатесіз $rewind. Оларды дүкеннің Көмекшілер бөлімінен алдын ала да сатып алуға болады.';
  }

  @override
  String get helperRuleCheck =>
      'Қатесіз бір тақтаны екі рет тексермейді; қайта қолданбас бұрын жаңа жүріс жасаңыз.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Жаңа деңгейді алғаш шешу жұлдыз шаңын береді: $reward, ал кеңессіз тағы +$bonus. Сынақтар $multiplier есе көп береді.';
  }

  @override
  String get statsTitle => 'Статистика';

  @override
  String get statSolved => 'Шешілген';

  @override
  String get statBest => 'Ең жақсы уақыт';

  @override
  String get statAverage => 'Орташа';

  @override
  String get statNoHints => 'Кеңессіз шешілген';

  @override
  String get statLevel => 'Ағымдағы деңгей';

  @override
  String get statTotal => 'Жалпы уақыт';

  @override
  String get statHintsUsed => 'Қолданылған кеңестер';

  @override
  String get statFewestMoves => 'Ең аз жүріс';

  @override
  String get statAverageMoves => 'Орташа жүріс';

  @override
  String valueWithLevel(String value, int level) {
    return '$value ($level-д.)';
  }

  @override
  String get newRecord => 'Жаңа рекорд!';

  @override
  String get record => 'Рекорд';

  @override
  String get statsEmpty =>
      'Әзірге шешілген деңгей жоқ. Статистикаңыз алғашқы деңгейден кейін осында шығады.';

  @override
  String get rule1 =>
      'Әр ұяшыққа жұлдыз не ай қойыңыз. Әр басу оны өзгертеді: бос → жұлдыз → ай → бос.';

  @override
  String get rule2 =>
      'Жолда не бағанда ең көбі екі бірдей белгі қатар тұра алады.';

  @override
  String get rule3 => 'Әр жол мен бағанда 3 жұлдыз және 3 ай бар.';

  @override
  String get rule4 =>
      '= арқылы қосылған ұяшықтар бірдей, × арқылы қосылғандар әртүрлі болуы керек.';

  @override
  String get rule5 =>
      'Әр жұмбақты тек логикамен, болжамсыз шешуге болады. Қиналсаңыз, Кеңес келесі қадамды және себебін көрсетеді.';

  @override
  String get hintThreeInARow =>
      'Үш бірдей белгі қатар тұра алмайды. Белгіленген ұяшықтардың бірін өзгертіңіз.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'жолда',
      'other': 'бағанда',
    });
    return 'Әр жол мен бағанда 3 жұлдыз және 3 ай болуы керек. Белгіленген $_temp0 бұл белгі тым көп.';
  }

  @override
  String get hintSameBroken =>
      '= арқылы қосылған ұяшықтарда бірдей белгі болуы керек.';

  @override
  String get hintDifferentBroken =>
      '× арқылы қосылған ұяшықтарда әртүрлі белгі болуы керек.';

  @override
  String get hintWrongCell =>
      'Белгіленген ұяшық қате. Қазір ешбір ереже бұзылмаған, бірақ бұл белгімен жұмбақ шешілмейді. Ұяшықты тазалаңыз.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return 'Белгіленген ұяшықта $_temp0 болуы керек.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return 'Қатар екі $_temp0 тұр. Үшеуі қатарынан болмайды, сондықтан белгіленген ұяшықта $_temp1 болуы керек.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жұлдыздың',
      'other': 'айдың',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return 'Екі $_temp0 арасында бір ғана бос ұяшық бар. Ол жерге де $_temp1 қойылса, үшеуі қатар болады, сондықтан белгіленген ұяшықта $_temp2 болуы керек.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return '= белгісі екі ұяшықтың бірдей екенін білдіреді. Көрші ұяшықта $_temp0 тұр, сондықтан белгіленген ұяшықта да $_temp1 болуы керек.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return '× белгісі екі ұяшықтың әртүрлі екенін білдіреді. Көрші ұяшықта $_temp0 тұр, сондықтан белгіленген ұяшықта $_temp1 болуы керек.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'жолда',
      'other': 'бағанда',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    return 'Бұл $_temp0 3 $_temp1 бар. Қалған ұяшықтарда $_temp2 болуы керек.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'жолды',
      'other': 'бағанды',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'жұлдыз',
      'other': 'ай',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'Жолдағы',
      'other': 'Бағандағы',
    });
    return 'Бұл $_temp0 ережеге сай толтырудың әр жолында белгіленген ұяшыққа $_temp1 түседі. $_temp2 бос ұяшықтар мен белгілерді бірге ойлаңыз.';
  }

  @override
  String get daily => 'Күнделікті жұмбақ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Күнделікті жұмбақ · $difficulty';
  }

  @override
  String get continueDaily => 'Күнделікті жұмбақты жалғастыру';

  @override
  String todaysRanking(int rank) {
    return 'Бүгінгі рейтинг · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Жаңа жұмбаққа дейін $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours сағ $minutes мин';
  }

  @override
  String get difficultyEasy => 'Оңай';

  @override
  String get difficultyMedium => 'Орташа';

  @override
  String get difficultyHard => 'Қиын';

  @override
  String get dailyLabel => 'Күнделікті';

  @override
  String get dailyStartBody =>
      'Тек алғашқы әрекетіңіз ғана есептеледі. Жұмбақтан алыс болғанда сағат тоқтайды.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Бұл жұмбақтағы көмекшілер: Кеңес ×$hints, Болдырмау ×$undos. Қатесіз жоқ.';
  }

  @override
  String get dailyStart => 'Бастау';

  @override
  String get dailyOfflineTitle => 'Интернет жоқ';

  @override
  String get dailyOfflineBody =>
      'Күнделікті жұмбаққа интернет қажет. Желіге қосылған соң қайталап көріңіз.';

  @override
  String get dailyNotReady =>
      'Бүгінгі жұмбақ әлі дайын емес. Сәл кейінірек қайталап көріңіз.';

  @override
  String get dailyClosed =>
      'Бұл күннің жұмбағы жабылды. Келесісі 00:00 UTC-де басталады.';

  @override
  String get dailyFailed =>
      'Бірдеңе дұрыс болмады. Сәл кейінірек қайталап көріңіз.';

  @override
  String get dailyHelperUsedUp => 'Бұл көмекші бүгінгі жұмбақ үшін бітті.';

  @override
  String get profileNameTitle => 'Профиль аты';

  @override
  String profileNameBody(int min, int max) {
    return 'Бұл атты басқалар көшбасшылар кестесінде көреді. $min–$max әріп не сан, сөздер арасында бір бос орын.';
  }

  @override
  String get profileNameHint => 'Атыңыз';

  @override
  String get profileNameInvalid => 'Бұл ат ережелерге сай емес.';

  @override
  String get save => 'Сақтау';

  @override
  String get dailySending => 'Нәтижеңіз жіберілуде…';

  @override
  String get dailySendFailed =>
      'Нәтижеңіз жіберілмеді. Желіге қосылғанда жіберіледі.';

  @override
  String get retry => 'Қайталау';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Орныңыз: $players ішінен $rank';
  }

  @override
  String get leaderboard => 'Көшбасшылар кестесі';

  @override
  String get leaderboardToday => 'Бүгін';

  @override
  String get leaderboardYesterday => 'Кеше';

  @override
  String get leaderboardNote => 'Күн 00:00 UTC-де ауысады';

  @override
  String get leaderboardEmpty => 'Әзірге ешкім шешпеді.';

  @override
  String get leaderboardNotPlayed => 'Сіз бұл күннің жұмбағын шешпедіңіз.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Алғашқы 3 орынға сыйлық: $first / $second / $third жұлдыз шаңы';
  }

  @override
  String get streakTitle => 'Күнделікті серия';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n күн',
      one: '1 күн',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Мұздатулар: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Сериянызды өсіру үшін күнделікті жұмбақты күн сайын шешіңіз. Мұздату өткізіп алған күнді сақтайды, бірақ серияға қосылмайды. Әр $week күн сайын +$bonus жұлдыз шаңын аласыз.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Мұздату алу үшін тағы $solves күнделікті жұмбақ шешіңіз.';
  }

  @override
  String get streakFreezeFull =>
      'Мұздатуларыңыз толық. Біреуін қолданғанда жаңасы жинала бастайды.';

  @override
  String get prizeTitle => 'Құттықтаймыз!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Кешегі күнделікті жұмбақта #$rank орын алдыңыз! +$dust жұлдыз шаңы';
  }

  @override
  String get freezeName => 'Серия мұздатуы';

  @override
  String freezeInfo(int max) {
    return 'Бір күнді өткізіп алсаңыз, күнделікті серияңызды сақтайды. Ең көбі $max дана сақтай аласыз.';
  }

  @override
  String get freezeBuy => 'Сатып алу';

  @override
  String freezeConfirm(int price) {
    return '1 серия мұздатуын $price жұлдыз шаңына сатып аласыз ба?';
  }

  @override
  String get freezeBought => 'Серия мұздатуы сатып алынды.';

  @override
  String get profileName => 'Профиль аты';

  @override
  String get change => 'Өзгерту';

  @override
  String freezeFull(int max) {
    return 'Ең көбі $max мұздату сақтай аласыз.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Байланыстыру';

  @override
  String get linkedGooglePlay => 'Байланысқан';

  @override
  String get linkedGooglePlayDone =>
      'Профиліңіз Google Play-ге байланысты. Жаңа телефонда да байланыстырсаңыз, атыңыз, серияңыз және прогресіңіз бірге келеді.';

  @override
  String get linkedGooglePlaySwitched =>
      'Осы Google Play аккаунтының профиліне ауыстырылды.';

  @override
  String get linkFailed =>
      'Google Play-ге байланыстыру мүмкін болмады. Қайталап көріңіз.';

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
  String get unlinkTitle => 'Google Play байланысын үзу керек пе?';

  @override
  String get unlinkBody =>
      'Прогресіңіз осы телефонда қалады; бұлттағы сақтау, атыңыз және серияңыз Google Play аккаунтында қалады. Аккаунтты ауыстыру үшін алдымен Play Games қолданбасында аккаунтты ауыстырыңыз, содан кейін осында қайта Байланыстыру түймесін басыңыз.';

  @override
  String get unlink => 'Байланысты үзу';

  @override
  String get unlinkDone => 'Google Play байланысы үзілді.';

  @override
  String get adFreeActive => 'Жарнамасыз';

  @override
  String get redeemCode => 'Кодты қолдану';

  @override
  String get redeemCodeBody =>
      'Сізге берілген кодты жазыңыз. Әр код бір аккаунтта бір рет жұмыс істейді.';

  @override
  String get redeem => 'Қолдану';

  @override
  String get codeInvalid => 'Бұл код жарамсыз. Әріптерді тексеріңіз.';

  @override
  String get codeAlreadyUsed => 'Сіз бұл кодты бұрын қолдандыңыз.';

  @override
  String get codeUsedUp => 'Бұл код толық пайдаланылып қойған.';

  @override
  String get codeExpired => 'Бұл кодтың мерзімі өтті.';

  @override
  String get codeOffline => 'Кодты қолдану үшін интернет қажет.';

  @override
  String get codeRedeemed => 'Код қолданылды';

  @override
  String codeRewardDust(int dust) {
    return '+$dust жұлдыз шаңы';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Жарнама өшірілді';

  @override
  String codeRewardItem(String name) {
    return 'Жаңа: $name';
  }

  @override
  String get codeRewardNothingNew => 'Бұл код беретін бәрі сізде бар.';

  @override
  String get codeAdFreeLinkTip =>
      'Google Play-ді байланыстырыңыз (Баптаулар), жарнамасыз ойын жаңа телефонға да көшеді.';

  @override
  String get shopDust => 'Шаң';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString жұлдыз шаңы';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% көбірек';
  }

  @override
  String get removeAds => 'Жарнаманы өшіру';

  @override
  String get removeAdsBody =>
      'Деңгейлер арасында жарнама жоқ. Google аккаунтыңызда қалады, жаңа телефонда да.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString жұлдыз шаңы қосылды.';
  }

  @override
  String get storePending => 'Төлем күтілуде. Өткен бойда қосылады.';

  @override
  String get storeFailed => 'Сатып алу орындалмады. Қайталап көріңіз.';

  @override
  String get storeUnavailable =>
      'Қазір сатып алу қолжетімсіз. Google Play Store орнатылып, жаңартылғанын тексеріңіз.';

  @override
  String get dailyReminder => 'Күнделікті еске салу';

  @override
  String get reminderTitle => 'Жаңа күнделікті жұмбақ дайын';

  @override
  String get reminderBody => 'Бүгінгі жұмбақ сізді күтуде.';

  @override
  String reminderBodyStreak(int count) {
    return '$count күндік серияңызды жалғастырыңыз!';
  }

  @override
  String get reminderAskTitle => 'Ертең еске салайық па?';

  @override
  String get reminderAskBody =>
      'Келесі күнделікті жұмбақ дайын болғанда хабарландыру жібере аламыз. Оны кез келген уақытта Баптауларда өшіре аласыз.';

  @override
  String get reminderAskYes => 'Иә, еске сал';

  @override
  String get reminderAskNo => 'Қазір емес';

  @override
  String get reminderDenied =>
      'Бұл қолданбаның хабарландырулары өшірулі. Оларға телефон баптауларында рұқсат бере аласыз.';

  @override
  String get cloudSaveTitle => 'Бұлттағы сақтау табылды';

  @override
  String get cloudSaveBody =>
      'Бұл Google Play аккаунтында басқа прогресс сақталған. Қайсысын қалдырғыңыз келеді? Екіншісі ауыстырылады.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Бұлт: $level-деңгей · $dust жұлдыз шаңы';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Осы телефон: $level-деңгей · $dust жұлдыз шаңы';
  }

  @override
  String get cloudSaveUseCloud => 'Бұлт';

  @override
  String get cloudSaveUsePhone => 'Осы телефон';

  @override
  String cloudSaveRestored(int level) {
    return 'Бұлттағы сақтау жүктелді: $level-деңгей.';
  }

  @override
  String get deleteAccount => 'Аккаунтымды жою';

  @override
  String get deleteAccountTitle => 'Аккаунтыңызды жою керек пе?';

  @override
  String get deleteAccountBody =>
      'Профиль атыңыз, серияңыз, бұлттағы сақтау және көшбасшылар кестесіндегі жолдарыңыз жойылады. Деңгей прогресіңіз бен жұлдыз шаңыңыз осы телефонда қалады. Мұны қайтару мүмкін емес.';

  @override
  String get deleteAccountDone => 'Аккаунтыңыз жойылды.';

  @override
  String get delete => 'Жою';

  @override
  String dailyServerError(String code) {
    return 'Серверде бірдеңе дұрыс болмады ($code). Сәл кейінірек қайталап көріңіз.';
  }
}
