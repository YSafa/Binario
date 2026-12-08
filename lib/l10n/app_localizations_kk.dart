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
