// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get subtitle => 'Աստղերի և լուսինների տրամաբանական գլուխկոտրուկ';

  @override
  String get play => 'Խաղալ';

  @override
  String get continueGame => 'Շարունակել';

  @override
  String get howToPlay => 'Ինչպես խաղալ';

  @override
  String get ok => 'Լավ';

  @override
  String get back => 'Հետ';

  @override
  String level(int n) {
    return 'Մակարդակ $n';
  }

  @override
  String playLevel(int n) {
    return 'Խաղալ · Մակարդակ $n';
  }

  @override
  String continueLevel(int n) {
    return 'Շարունակել · Մակարդակ $n';
  }

  @override
  String get levels => 'Մակարդակներ';

  @override
  String get levelNotSolved => 'Դեռ լուծված չէ';

  @override
  String get levelNoRecord =>
      'Այս մակարդակը դեռ ռեկորդ չունի։ Կրկին լուծեք, և այն կհայտնվի այստեղ։';

  @override
  String get recordTime => 'Լավագույն ժամանակ';

  @override
  String get recordMoves => 'Ամենաքիչ քայլեր';

  @override
  String get recordNoHints => 'Առանց հուշումների';

  @override
  String get yes => 'Այո';

  @override
  String get no => 'Ոչ';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get abandonTitle => 'Անավարտ մակարդակ';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Մակարդակ $unfinished-ը ավարտված չէ։ Թողնե՞լ այն և բացել մակարդակ $next-ը։ Անավարտ մակարդակի առաջընթացը կկորի։';
  }

  @override
  String get challenge => 'Մարտահրավեր ✦';

  @override
  String get challengeBody =>
      'Այս մակարդակը մի քիչ ավելի շատ մտածել է պահանջում. գուցե պետք լինի միանգամից դիտել ամբողջ տողը կամ սյունը։';

  @override
  String get time => 'Ժամանակ';

  @override
  String get moves => 'Քայլեր';

  @override
  String get levelLabel => 'Մակարդակ';

  @override
  String get hints => 'Հուշումներ';

  @override
  String get winTitle => 'Գլուխկոտրուկը լուծված է';

  @override
  String get nextLevel => 'Հաջորդ մակարդակ';

  @override
  String get mainMenu => 'Գլխավոր ընտրացանկ';

  @override
  String get hint => 'Հուշում';

  @override
  String get hintTitle => 'Հուշում';

  @override
  String get hintMistakeTitle => 'Սխալ կա';

  @override
  String get applyHint => 'Տեղադրել';

  @override
  String get clearCell => 'Ջնջել';

  @override
  String get close => 'Փակել';

  @override
  String get undo => 'Հետարկել';

  @override
  String get restart => 'Սկզբից';

  @override
  String get rewind => 'Անսխալ';

  @override
  String get dust => 'Աստղափոշի';

  @override
  String get token => 'Ժետոն';

  @override
  String get free => 'Անվճար';

  @override
  String get shop => 'Խանութ';

  @override
  String get shopThemes => 'Թեմաներ';

  @override
  String get shopStars => 'Աստղեր';

  @override
  String get shopMoons => 'Լուսիններ';

  @override
  String get shopColors => 'Գույներ';

  @override
  String get helpers => 'Օգնականներ';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Հուշում',
      'undo': 'Հետարկել',
      'other': 'Անսխալ',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Ցույց է տալիս հաջորդ քայլը և պատճառը. եթե տախտակին սխալ կա, նախ այն։',
      'undo': 'Հետարկում է ձեր վերջին քայլը։',
      'other': 'Տախտակը վերադարձնում է վերջին լիովին ճիշտ վիճակին և հետարկում հետագա քայլերը։',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Ունեք՝ $n';
  }

  @override
  String get all => 'Բոլորը';

  @override
  String get confirmPurchase => 'Գնում';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Գնել · $count × $name · փոշի՝ $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name աստղափոշով՝ $price։ Հաստատե՞լ։';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Ավելացվեց՝ $count × $name։';
  }

  @override
  String get colorFor => 'Գույն՝';

  @override
  String get forStars => 'Աստղեր';

  @override
  String get forMoons => 'Լուսիններ';

  @override
  String get usedOnStars => 'աստղերին';

  @override
  String get usedOnMoons => 'լուսիններին';

  @override
  String usedOn(String where) {
    return 'Օգտագործվում է $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'լուսիններին',
      'other': 'աստղերին',
    });
    return 'Այս գույնը օգտագործվում է $_temp0։ Աստղերն ու լուսինները չեն կարող նույն գույնն ունենալ։';
  }

  @override
  String get inventory => 'Գույքացուցակ';

  @override
  String get inUse => 'Օգտագործվում է';

  @override
  String get owned => 'Ձերն է';

  @override
  String get use => 'Օգտագործել';

  @override
  String buyFor(int price) {
    return 'Գնել · աստղափոշի՝ $price';
  }

  @override
  String get bought => 'Գնված է և օգտագործվում է։';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Տեսք՝ $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Գիշեր',
      'sunset': 'Մայրամուտ',
      'ocean': 'Օվկիանոս',
      'forest': 'Անտառ',
      'lavender': 'Նարդոս',
      'aurora': 'Բևեռափայլ',
      'desert': 'Անապատ',
      'glacier': 'Սառցադաշտ',
      'nebula': 'Գալակտիկա',
      'coral': 'Խութ',
      'midnight': 'Կեսգիշեր',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Արև',
      'nova': 'Կայծ',
      'polar': 'Բևեռային',
      'vega': 'Վեգա',
      'halo': 'Լուսապսակ',
      'aurora': 'Արշալույս',
      'comet': 'Գիսաստղ',
      'zenith': 'Զենիթ',
      'ember': 'Կայծոց',
      'astra': 'Աստրա',
      'lyra': 'Քնար',
      'sirius': 'Սիրիուս',
      'dawn': 'Այգաբաց',
      'pulse': 'Զարկերակ',
      'prism': 'Պրիզմա',
      'cosmos': 'Տիեզերք',
      'flare': 'Բոց',
      'arctic': 'Սառնամանիք',
      'lotus': 'Լոտոս',
      'ion': 'Իոն',
      'crown': 'Թագ',
      'echo': 'Արձագանք',
      'orbit': 'Ուղեծիր',
      'radiant': 'Շողք',
      'solstice': 'Արևադարձ',
      'mirage': 'Միրաժ',
      'nebula': 'Միգամածություն',
      'photon': 'Ֆոտոն',
      'celeste': 'Երկինք',
      'equinox': 'Գիշերահավասար',
      'lumen': 'Լույս',
      'quasar': 'Քվազար',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Մահիկ',
      'dusk': 'Մթնշաղ',
      'eclipse': 'Խավարում',
      'tide': 'Մակընթացություն',
      'selene': 'Լիալուսին',
      'noctis': 'Խավար',
      'crescent': 'Խառնարան',
      'velvet': 'Թավիշ',
      'indigo': 'Գիշերային կապույտ',
      'twilight': 'Երեկո',
      'dream': 'Երազ',
      'misty': 'Մառախլապատ',
      'opal': 'Օպալ',
      'bluehour': 'Կապույտ ժամ',
      'iris': 'Հիրիկ',
      'astral': 'Աստղազարդ',
      'rosemoon': 'Վարդագույն լուսին',
      'coral': 'Մարջան',
      'blush': 'Շառագունում',
      'amethyst': 'Մեղեսիկ',
      'lavender': 'Մարմար',
      'marine': 'Ծով',
      'lagoon': 'Ծովածոց',
      'mint': 'Զեփյուռ',
      'jade': 'Նեֆրիտ',
      'pearl': 'Մարգարիտ',
      'frost': 'Եղյամ',
      'silver': 'Արծաթ',
      'cloud': 'Բամբակ',
      'moonstone': 'Լուսնաքար',
      'horizon': 'Հորիզոն',
      'aether': 'Եթեր',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ոսկեգույն',
      'cb692f6': 'Մանուշակագույն',
      'cfde047': 'Կիտրոն',
      'cfbbf24': 'Արևածաղիկ',
      'cf59e0b': 'Սաթ',
      'cd97706': 'Մեղր',
      'cfdba74': 'Դեղձ',
      'cfb923c': 'Մանդարին',
      'cf97316': 'Նարնջագույն',
      'cff8a5b': 'Սաղմոն',
      'cfb7185': 'Վարդ',
      'cfda4af': 'Բաց վարդագույն',
      'cf472b6': 'Վարդագույն',
      'cf0abfc': 'Խոլորձ',
      'ce879f9': 'Ֆուքսիա',
      'cd8b4fe': 'Յասաման',
      'cc084fc': 'Ամեթիստ',
      'ca78bfa': 'Մանուշակ',
      'c8b5cf6': 'Խաղող',
      'ca5b4fc': 'Ամպ',
      'c818cf8': 'Պարվանկ',
      'c7c83fd': 'Հիրիկ',
      'c6366f1': 'Լեղակ',
      'c93c5fd': 'Սառցե կապույտ',
      'c60a5fa': 'Երկնագույն',
      'c38bdf8': 'Ծովագույն',
      'c0ea5e9': 'Շափյուղա',
      'c67e8f9': 'Ակվամարին',
      'c22d3ee': 'Փիրուզ',
      'c5eead4': 'Ջրականաչ',
      'c2dd4bf': 'Լագունա',
      'c14b8a6': 'Կապտականաչ',
      'c6ee7b7': 'Անանուխ',
      'c86efac': 'Ծիլ',
      'ca3e635': 'Լայմ',
      'cbef264': 'Պիստակ',
      'cd9f99d': 'Թեյականաչ',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x աստղափոշի · Դիտել գովազդ';

  @override
  String dustAdOffer(int dust) {
    return 'Դիտել գովազդ +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Ստացաք աստղափոշի՝ +$dust։';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Պարգևը կրկնապատկվեց՝ աստղափոշի +$dust։';
  }

  @override
  String get adUnavailable =>
      'Գովազդն այժմ չհաջողվեց բեռնել։ Փորձեք մի փոքր ուշ։';

  @override
  String get privacyOptions => 'Գաղտնիության կարգավորումներ';

  @override
  String get notEnoughDust =>
      'Աստղափոշին բավարար չէ։ Լուծեք մակարդակներ՝ ավելին ստանալու համար։';

  @override
  String get noMistakes => 'Սխալներ չկան, ձեր տախտակը ճիշտ ճանապարհին է։';

  @override
  String get alreadyChecked =>
      'Այս տախտակն արդեն ստուգել եք։ Նախ նոր քայլ արեք։';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Աստղափոշի՝ $dust · Հուշումներ՝ $hintTokens · Հետարկումներ՝ $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Հուշումներ +$hints, Հետարկումներ +$undos';
  }

  @override
  String get settings => 'Կարգավորումներ';

  @override
  String get sfxVolume => 'Ձայնային էֆեկտներ';

  @override
  String get darkTheme => 'Մուգ թեմա';

  @override
  String get vibration => 'Թրթռոց';

  @override
  String get language => 'Լեզու';

  @override
  String get languageSoon => 'Շուտով';

  @override
  String get backToMenu => 'Վերադառնալ գլխավոր ընտրացանկ';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Տարբերակ $version';
  }

  @override
  String get tutorial => 'Ուսուցում';

  @override
  String get openTutorial => 'Բացել ուսուցումը';

  @override
  String get skip => 'Բաց թողնել';

  @override
  String get start => 'Սկսել';

  @override
  String get tutorialWrong => 'Դեռ ոչ, մեկ անգամ էլ հպեք։';

  @override
  String get tutorialWell => 'Հիանալի է։';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Հպեք և տեղադրեք',
      'pair': 'Կողք կողքի առավելագույնը երկու',
      'lineFull': 'Կեսը աստղ, կեսը լուսին',
      'constraint': '= և × նշանները',
      'other': 'Պատրաստ եք։',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Վանդակին յուրաքանչյուր հպում փոխում է այն՝ դատարկ → աստղ → լուսին։ Լուսավորվող վանդակում աստղ դրեք։',
      'pair': 'Տողում կամ սյունում երեք միանման նշան չի կարող կողք կողքի լինել։ Եթե խճճվեք, Հուշումը կօգնի. սեղմեք ներքևի Հուշում կոճակը։',
      'lineFull': 'Յուրաքանչյուր տողում և սյունում կա 3 աստղ և 3 լուսին։ Այս տողում սխալմամբ չորրորդ լուսին է դրվել։ Հետարկելը հետարկում է ձեր վերջին քայլը. սեղմեք Հետարկել կոճակը։',
      'constraint': '= նշանով կապված վանդակները միանման են, × նշանով կապվածները՝ տարբեր։ Ձեր վերջին երկու քայլում սխալ կա։ Անսխալը տախտակը վերադարձնում է վերջին լիովին ճիշտ վիճակին. սեղմեք Անսխալ կոճակը։',
      'other': 'Յուրաքանչյուր գլուխկոտրուկ լուծվում է միայն տրամաբանությամբ, առանց գուշակելու։ Հուշումը, Հետարկելը և Անսխալը ձեզ հետ են ամեն մակարդակում։ Վայելե՛ք։',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Հուշումը ցույց է տալիս հաջորդ քայլը և պատճառը. նշված երկու լուսնի կողքին երրորդը չի կարող լինել։ Լուսավորվող վանդակում աստղ դրեք։',
      'lineFull': 'Լուսինը հետարկվեց։ Այս տողում արդեն 3 լուսին կա. ի՞նչ պետք է լինի վերջին վանդակում։',
      'constraint': 'Սխալ քայլերը հետարկվեցին։ Հարևան վանդակը լուսին է, և նրանց միջև = է. ի՞նչ պետք է լինի լուսավորվող վանդակում։',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Օգնականներ և պարգևներ';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Յուրաքանչյուր մակարդակում անվճար՝ հուշումներ $hints, հետարկումներ $undos։';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Յուրաքանչյուր $every մակարդակը մեկ առաջին լուծումը տալիս է հուշումներ +$hints և հետարկումներ +$undos։';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Երբ անվճար օգտագործումները և ժետոնները վերջանում են, օգնականներն արժեն աստղափոշի՝ հուշում $hint, հետարկում $undo, Անսխալ $rewind։ Կարող եք նաև նախապես գնել խանութի Օգնականներ ներդիրից։';
  }

  @override
  String get helperRuleCheck =>
      'Անսխալը նույն տախտակը երկու անգամ չի ստուգում. նորից օգտագործելուց առաջ նոր քայլ արեք։';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Նոր մակարդակի առաջին լուծումը տալիս է աստղափոշի՝ $reward, իսկ առանց հուշումների ևս +$bonus։ Մարտահրավերի մակարդակներում պարգևը $multiplier անգամ ավելի է։';
  }

  @override
  String get statsTitle => 'Վիճակագրություն';

  @override
  String get statSolved => 'Լուծված';

  @override
  String get statBest => 'Լավագույն ժամանակ';

  @override
  String get statAverage => 'Միջին';

  @override
  String get statNoHints => 'Լուծված առանց հուշումների';

  @override
  String get statLevel => 'Ընթացիկ մակարդակ';

  @override
  String get statTotal => 'Ընդհանուր ժամանակ';

  @override
  String get statHintsUsed => 'Օգտագործված հուշումներ';

  @override
  String get statFewestMoves => 'Ամենաքիչ քայլեր';

  @override
  String get statAverageMoves => 'Միջին քայլեր';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (Մ$level)';
  }

  @override
  String get newRecord => 'Նոր ռեկորդ։';

  @override
  String get record => 'Ռեկորդ';

  @override
  String get statsEmpty =>
      'Դեռ լուծված մակարդակ չկա։ Վիճակագրությունը կհայտնվի այստեղ առաջին մակարդակից հետո։';

  @override
  String get rule1 =>
      'Յուրաքանչյուր վանդակում դրեք աստղ կամ լուսին։ Յուրաքանչյուր հպում փոխում է այն՝ դատարկ → աստղ → լուսին → դատարկ։';

  @override
  String get rule2 =>
      'Տողում կամ սյունում կողք կողքի կարող են լինել առավելագույնը երկու միանման նշան։';

  @override
  String get rule3 => 'Յուրաքանչյուր տողում և սյունում կա 3 աստղ և 3 լուսին։';

  @override
  String get rule4 =>
      '= նշանով կապված վանդակները պետք է միանման լինեն, × նշանով կապվածները՝ տարբեր։';

  @override
  String get rule5 =>
      'Յուրաքանչյուր գլուխկոտրուկ կարելի է լուծել միայն տրամաբանությամբ, առանց գուշակելու։ Եթե խճճվեք, Հուշումը ցույց կտա հաջորդ քայլը և պատճառը։';

  @override
  String get hintThreeInARow =>
      'Երեք միանման նշան չի կարող կողք կողքի լինել։ Փոխեք նշված վանդակներից մեկը։';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողում',
      'other': 'սյունում',
    });
    return 'Յուրաքանչյուր տողում և սյունում պետք է լինի 3 աստղ և 3 լուսին։ Նշված $_temp0 այս նշանը շատ է։';
  }

  @override
  String get hintSameBroken =>
      '= նշանով կապված վանդակներում պետք է լինի նույն նշանը։';

  @override
  String get hintDifferentBroken =>
      '× նշանով կապված վանդակներում պետք է լինեն տարբեր նշաններ։';

  @override
  String get hintWrongCell =>
      'Նշված վանդակը սխալ է։ Այժմ ոչ մի կանոն չի խախտվում, բայց այս նշանով գլուխկոտրուկը չի լուծվի։ Ջնջեք վանդակը։';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Նշված վանդակում պետք է լինի $_temp0։';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Կողք կողքի երկու $_temp0 կա։ Անընդմեջ երեքը չի թույլատրվում, ուստի նշված վանդակում պետք է լինի $_temp1։';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղի',
      'other': 'լուսնի',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Երկու $_temp0 միջև միայն մեկ դատարկ վանդակ կա։ Այնտեղ $_temp1 դնելը անընդմեջ երեք կտա, ուստի նշված վանդակում պետք է լինի $_temp2։';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return '= նշանը նշանակում է, որ վանդակները միանման են։ Հարևան վանդակում $_temp0 է, ուստի նշված վանդակում էլ պետք է լինի $_temp1։';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return '× նշանը նշանակում է, որ վանդակները տարբեր են։ Հարևան վանդակում $_temp0 է, ուստի նշված վանդակում պետք է լինի $_temp1։';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողում',
      'other': 'սյունում',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    return 'Այս $_temp0 արդեն 3 $_temp1 կա։ Մնացած վանդակներում պետք է լինի $_temp2։';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'տողը',
      'other': 'սյունը',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'աստղ',
      'other': 'լուսին',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'տողի',
      'other': 'սյան',
    });
    return 'Այս $_temp0 կանոններով լրացնելու ցանկացած եղանակով նշված վանդակում հայտնվում է $_temp1։ Միասին մտածեք $_temp2 դատարկ վանդակների և նշանների մասին։';
  }

  @override
  String get daily => 'Օրվա գլուխկոտրուկ';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Օրվա գլուխկոտրուկ · $difficulty';
  }

  @override
  String get continueDaily => 'Շարունակել օրվա գլուխկոտրուկը';

  @override
  String todaysRanking(int rank) {
    return 'Այսօրվա վարկանիշ · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Նոր գլուխկոտրուկ՝ $time հետո';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours ժ $minutes ր';
  }

  @override
  String get difficultyEasy => 'Հեշտ';

  @override
  String get difficultyMedium => 'Միջին';

  @override
  String get difficultyHard => 'Դժվար';

  @override
  String get dailyLabel => 'Օրվա';

  @override
  String get dailyStartBody =>
      'Հաշվվում է միայն ձեր առաջին փորձը։ Ժամացույցը կանգնում է, երբ հեռու եք գլուխկոտրուկից։';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Այս գլուխկոտրուկի օգնականները՝ Հուշում ×$hints, Հետարկել ×$undos։ Անսխալ չկա։';
  }

  @override
  String get dailyStart => 'Սկսել';

  @override
  String get dailyOfflineTitle => 'Ինտերնետ չկա';

  @override
  String get dailyOfflineBody =>
      'Օրվա գլուխկոտրուկին ինտերնետ է պետք։ Կրկին փորձեք, երբ առցանց լինեք։';

  @override
  String get dailyNotReady =>
      'Այսօրվա գլուխկոտրուկը դեռ պատրաստ չէ։ Փորձեք մի փոքր ուշ։';

  @override
  String get dailyClosed =>
      'Այս օրվա գլուխկոտրուկը փակված է։ Հաջորդը սկսվում է 00:00 UTC-ին։';

  @override
  String get dailyFailed => 'Ինչ-որ բան սխալ գնաց։ Փորձեք մի փոքր ուշ։';

  @override
  String get dailyHelperUsedUp =>
      'Այս օգնականն այսօրվա գլուխկոտրուկի համար սպառված է։';

  @override
  String get profileNameTitle => 'Պրոֆիլի անուն';

  @override
  String profileNameBody(int min, int max) {
    return 'Այս անունը մյուսները տեսնում են առաջատարների աղյուսակում։ $min–$max տառ կամ թիվ, բառերի միջև մեկ բացատ։';
  }

  @override
  String get profileNameHint => 'Ձեր անունը';

  @override
  String get profileNameInvalid => 'Այս անունը կանոններին չի համապատասխանում։';

  @override
  String get save => 'Պահել';

  @override
  String get dailySending => 'Արդյունքն ուղարկվում է…';

  @override
  String get dailySendFailed =>
      'Արդյունքը չհաջողվեց ուղարկել։ Այն կուղարկվի, երբ առցանց լինեք։';

  @override
  String get retry => 'Կրկին փորձել';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Ձեր տեղը՝ $rank / $players';
  }

  @override
  String get leaderboard => 'Առաջատարներ';

  @override
  String get leaderboardToday => 'Այսօր';

  @override
  String get leaderboardYesterday => 'Երեկ';

  @override
  String get leaderboardNote => 'Օրը փոխվում է 00:00 UTC-ին';

  @override
  String get leaderboardEmpty => 'Դեռ ոչ ոք չի լուծել։';

  @override
  String get leaderboardNotPlayed => 'Դուք չեք լուծել այս օրվա գլուխկոտրուկը։';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Մրցանակներ առաջին 3-ին՝ $first / $second / $third աստղափոշի';
  }

  @override
  String get streakTitle => 'Օրական շարք';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n օր',
      one: '1 օր',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Սառեցումներ՝ $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Լուծեք օրվա գլուխկոտրուկն ամեն օր, որ շարքը մեծանա։ Սառեցումը փրկում է բաց թողնված օրը, բայց շարքին չի ավելանում։ Ամեն $week օրը մեկ ստանում եք +$bonus աստղափոշի։';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Լուծեք ևս $solves օրվա գլուխկոտրուկ՝ սառեցում վաստակելու համար։';
  }

  @override
  String get streakFreezeFull =>
      'Ձեր սառեցումները լիքն են։ Նորը սկսում է կուտակվել, երբ մեկն օգտագործեք։';

  @override
  String get prizeTitle => 'Շնորհավորում ենք։';

  @override
  String prizeBody(int rank, int dust) {
    return 'Երեկվա օրվա գլուխկոտրուկում զբաղեցրիք #$rank տեղը։ +$dust աստղափոշի';
  }

  @override
  String get freezeName => 'Շարքի սառեցում';

  @override
  String freezeInfo(int max) {
    return 'Պահպանում է օրական շարքը, երբ օր եք բաց թողնում։ Կարող եք պահել առավելագույնը $max։';
  }

  @override
  String get freezeBuy => 'Գնել';

  @override
  String freezeConfirm(int price) {
    return 'Գնե՞լ 1 շարքի սառեցում $price աստղափոշով։';
  }

  @override
  String get freezeBought => 'Շարքի սառեցումը գնված է։';

  @override
  String get profileName => 'Պրոֆիլի անուն';

  @override
  String get change => 'Փոխել';

  @override
  String freezeFull(int max) {
    return 'Կարող եք պահել առավելագույնը $max սառեցում։';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Կապել';

  @override
  String get linkedGooglePlay => 'Կապված է';

  @override
  String get linkedGooglePlayDone =>
      'Ձեր պրոֆիլը կապված է Google Play-ին։ Կապեք նաև նոր հեռախոսում, և անունը, շարքը ու առաջընթացը կտեղափոխվեն։';

  @override
  String get linkedGooglePlaySwitched =>
      'Անցում կատարվեց այս Google Play հաշվի պրոֆիլին։';

  @override
  String get linkFailed => 'Չհաջողվեց կապել Google Play-ին։ Կրկին փորձեք։';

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
  String get unlinkTitle => 'Անջատե՞լ Google Play-ը';

  @override
  String get unlinkBody =>
      'Առաջընթացը մնում է այս հեռախոսում, իսկ ամպային պահոցը, անունը և շարքը՝ Google Play հաշվում։ Հաշիվը փոխելու համար նախ փոխեք այն Play Games հավելվածում, ապա այստեղ կրկին սեղմեք Կապել։';

  @override
  String get unlink => 'Անջատել';

  @override
  String get unlinkDone => 'Google Play-ն անջատված է։';

  @override
  String get adFreeActive => 'Առանց գովազդի';

  @override
  String get redeemCode => 'Օգտագործել կոդ';

  @override
  String get redeemCodeBody =>
      'Մուտքագրեք ձեզ տրված կոդը։ Յուրաքանչյուր կոդ աշխատում է մեկ անգամ յուրաքանչյուր հաշվի համար։';

  @override
  String get redeem => 'Օգտագործել';

  @override
  String get codeInvalid => 'Այս կոդն անվավեր է։ Ստուգեք տառերը։';

  @override
  String get codeAlreadyUsed => 'Դուք արդեն օգտագործել եք այս կոդը։';

  @override
  String get codeUsedUp => 'Այս կոդն սպառված է։';

  @override
  String get codeExpired => 'Այս կոդի ժամկետն անցել է։';

  @override
  String get codeOffline => 'Կոդ օգտագործելու համար ինտերնետ է պետք։';

  @override
  String get codeRedeemed => 'Կոդն օգտագործված է';

  @override
  String codeRewardDust(int dust) {
    return '+$dust աստղափոշի';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Գովազդը հեռացված է';

  @override
  String codeRewardItem(String name) {
    return 'Նոր՝ $name';
  }

  @override
  String get codeRewardNothingNew =>
      'Այն ամենը, ինչ տալիս է այս կոդը, արդեն ունեք։';

  @override
  String get codeAdFreeLinkTip =>
      'Կապեք Google Play-ը (Կարգավորումներ), և առանց գովազդի խաղը կտեղափոխվի նոր հեռախոս։';

  @override
  String get shopDust => 'Փոշի';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString աստղափոշի';
  }

  @override
  String dustBonus(int percent) {
    return '$percent% ավելի';
  }

  @override
  String get removeAds => 'Հեռացնել գովազդը';

  @override
  String get removeAdsBody =>
      'Այլևս գովազդ չկա մակարդակների միջև։ Մնում է ձեր Google հաշվում, նաև նոր հեռախոսում։';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Ավելացվեց $dustString աստղափոշի։';
  }

  @override
  String get storePending =>
      'Վճարումը սպասման մեջ է։ Կավելացվի, հենց հաստատվի։';

  @override
  String get storeFailed => 'Գնումը չկայացավ։ Կրկին փորձեք։';

  @override
  String get storeUnavailable =>
      'Գնումներն այժմ հասանելի չեն։ Համոզվեք, որ Google Play Store-ը տեղադրված և թարմացված է։';

  @override
  String get dailyReminder => 'Օրվա հիշեցում';

  @override
  String get reminderTitle => 'Նոր օրվա գլուխկոտրուկը պատրաստ է';

  @override
  String get reminderBody => 'Այսօրվա գլուխկոտրուկը սպասում է ձեզ։';

  @override
  String reminderBodyStreak(int count) {
    return 'Շարունակեք ձեր $count օրվա շարքը։';
  }

  @override
  String get reminderAskTitle => 'Հիշեցնե՞լ վաղը';

  @override
  String get reminderAskBody =>
      'Կարող ենք ծանուցում ուղարկել, երբ հաջորդ օրվա գլուխկոտրուկը պատրաստ լինի։ Կարող եք այն անջատել Կարգավորումներում ցանկացած պահի։';

  @override
  String get reminderAskYes => 'Այո, հիշեցրեք';

  @override
  String get reminderAskNo => 'Ոչ հիմա';

  @override
  String get reminderDenied =>
      'Այս հավելվածի ծանուցումներն անջատված են։ Կարող եք թույլատրել դրանք հեռախոսի կարգավորումներում։';

  @override
  String get cloudSaveTitle => 'Գտնվել է ամպային պահոց';

  @override
  String get cloudSaveBody =>
      'Այս Google Play հաշվում այլ առաջընթաց է պահված։ Ո՞րն եք ուզում պահել։ Մյուսը կփոխարինվի։';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Ամպ՝ Մակարդակ $level · $dust աստղափոշի';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Այս հեռախոսը՝ Մակարդակ $level · $dust աստղափոշի';
  }

  @override
  String get cloudSaveUseCloud => 'Ամպ';

  @override
  String get cloudSaveUsePhone => 'Այս հեռախոսը';

  @override
  String cloudSaveRestored(int level) {
    return 'Ամպային պահոցը բեռնված է՝ Մակարդակ $level։';
  }

  @override
  String get deleteAccount => 'Ջնջել իմ հաշիվը';

  @override
  String get deleteAccountTitle => 'Ջնջե՞լ ձեր հաշիվը';

  @override
  String get deleteAccountBody =>
      'Կջնջվեն պրոֆիլի անունը, շարքը, ամպային պահոցը և առաջատարների աղյուսակի տողերը։ Մակարդակների առաջընթացը և աստղափոշին մնում են այս հեռախոսում։ Սա հնարավոր չէ հետարկել։';

  @override
  String get deleteAccountDone => 'Ձեր հաշիվը ջնջված է։';

  @override
  String get delete => 'Ջնջել';

  @override
  String dailyServerError(String code) {
    return 'Սերվերում ինչ-որ բան սխալ գնաց ($code)։ Փորձեք մի փոքր ուշ։';
  }
}
