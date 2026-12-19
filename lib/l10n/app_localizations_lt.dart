// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get subtitle => 'Loginis galvosūkis su žvaigždėmis ir mėnuliais';

  @override
  String get play => 'Žaisti';

  @override
  String get continueGame => 'Tęsti';

  @override
  String get howToPlay => 'Kaip žaisti';

  @override
  String get ok => 'Gerai';

  @override
  String get back => 'Atgal';

  @override
  String level(int n) {
    return 'Lygis $n';
  }

  @override
  String playLevel(int n) {
    return 'Žaisti · Lygis $n';
  }

  @override
  String continueLevel(int n) {
    return 'Tęsti · Lygis $n';
  }

  @override
  String get levels => 'Lygiai';

  @override
  String get levelNotSolved => 'Dar neišspręsta';

  @override
  String get levelNoRecord =>
      'Šis lygis dar neturi rekordo. Išspręskite jį dar kartą ir pamatysite jį čia.';

  @override
  String get recordTime => 'Geriausias laikas';

  @override
  String get recordMoves => 'Mažiausiai ėjimų';

  @override
  String get recordNoHints => 'Be užuominų';

  @override
  String get yes => 'Taip';

  @override
  String get no => 'Ne';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get abandonTitle => 'Nebaigtas lygis';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Lygis $unfinished nebaigtas. Palikti jį ir atidaryti lygį $next? Nebaigto lygio pažanga bus prarasta.';
  }

  @override
  String get challenge => 'Iššūkis ✦';

  @override
  String get challengeBody =>
      'Šis lygis reikalauja šiek tiek daugiau mąstymo: gali tekti žiūrėti į visą eilutę ar stulpelį iš karto.';

  @override
  String get time => 'Laikas';

  @override
  String get moves => 'Ėjimai';

  @override
  String get levelLabel => 'Lygis';

  @override
  String get hints => 'Užuominos';

  @override
  String get winTitle => 'Galvosūkis išspręstas';

  @override
  String get nextLevel => 'Kitas lygis';

  @override
  String get mainMenu => 'Pagrindinis meniu';

  @override
  String get hint => 'Užuomina';

  @override
  String get hintTitle => 'Užuomina';

  @override
  String get hintMistakeTitle => 'Yra klaida';

  @override
  String get applyHint => 'Padėti';

  @override
  String get clearCell => 'Išvalyti';

  @override
  String get close => 'Uždaryti';

  @override
  String get undo => 'Atšaukti';

  @override
  String get restart => 'Iš naujo';

  @override
  String get rewind => 'Be klaidų';

  @override
  String get dust => 'Žvaigždžių dulkės';

  @override
  String get token => 'Žetonas';

  @override
  String get free => 'Nemokamai';

  @override
  String get shop => 'Parduotuvė';

  @override
  String get shopThemes => 'Temos';

  @override
  String get shopStars => 'Žvaigždės';

  @override
  String get shopMoons => 'Mėnuliai';

  @override
  String get shopColors => 'Spalvos';

  @override
  String get helpers => 'Pagalbininkai';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Užuomina',
      'undo': 'Atšaukti',
      'other': 'Be klaidų',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Parodo kitą žingsnį ir kodėl; jei lentoje yra klaida, pirmiausia ją.',
      'undo': 'Atšaukia paskutinį jūsų ėjimą.',
      'other': 'Grąžina lentą į paskutinę visiškai teisingą būseną ir atšaukia vėlesnius ėjimus.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Turite: $n';
  }

  @override
  String get all => 'Visi';

  @override
  String get confirmPurchase => 'Pirkimas';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Pirkti · $count × $name · dulkių: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name už žvaigždžių dulkes: $price. Patvirtinti?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Pridėta: $count × $name.';
  }

  @override
  String get colorFor => 'Spalva:';

  @override
  String get forStars => 'Žvaigždės';

  @override
  String get forMoons => 'Mėnuliai';

  @override
  String get usedOnStars => 'žvaigždėms';

  @override
  String get usedOnMoons => 'mėnuliams';

  @override
  String usedOn(String where) {
    return 'Naudojama $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'mėnuliams',
      'other': 'žvaigždėms',
    });
    return 'Ši spalva naudojama $_temp0. Žvaigždės ir mėnuliai negali būti tos pačios spalvos.';
  }

  @override
  String get inventory => 'Inventorius';

  @override
  String get inUse => 'Naudojama';

  @override
  String get owned => 'Jūsų';

  @override
  String get use => 'Naudoti';

  @override
  String buyFor(int price) {
    return 'Pirkti · žvaigždžių dulkių: $price';
  }

  @override
  String get bought => 'Nupirkta ir naudojama.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Išvaizda: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Naktis',
      'sunset': 'Saulėlydis',
      'ocean': 'Vandenynas',
      'forest': 'Miškas',
      'lavender': 'Levanda',
      'aurora': 'Šiaurės pašvaistė',
      'desert': 'Dykuma',
      'glacier': 'Ledynas',
      'nebula': 'Galaktika',
      'coral': 'Rifas',
      'midnight': 'Vidurnaktis',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Saulė',
      'nova': 'Kibirkštis',
      'polar': 'Šiaurinė',
      'vega': 'Vega',
      'halo': 'Aureolė',
      'aurora': 'Aušra',
      'comet': 'Kometa',
      'zenith': 'Zenitas',
      'ember': 'Žarija',
      'astra': 'Astra',
      'lyra': 'Lyra',
      'sirius': 'Sirijus',
      'dawn': 'Rytmetys',
      'pulse': 'Pulsas',
      'prism': 'Prizmė',
      'cosmos': 'Kosmosas',
      'flare': 'Liepsna',
      'arctic': 'Šaltis',
      'lotus': 'Lotosas',
      'ion': 'Jonas',
      'crown': 'Karūna',
      'echo': 'Aidas',
      'orbit': 'Orbita',
      'radiant': 'Spindesys',
      'solstice': 'Saulėgrįža',
      'mirage': 'Miražas',
      'nebula': 'Ūkas',
      'photon': 'Fotonas',
      'celeste': 'Dangus',
      'equinox': 'Lygiadienis',
      'lumen': 'Šviesa',
      'quasar': 'Kvazaras',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Pjautuvas',
      'dusk': 'Sutemos',
      'eclipse': 'Užtemimas',
      'tide': 'Potvynis',
      'selene': 'Pilnatis',
      'noctis': 'Tamsa',
      'crescent': 'Krateris',
      'velvet': 'Aksomas',
      'indigo': 'Nakties mėlis',
      'twilight': 'Vakaras',
      'dream': 'Sapnas',
      'misty': 'Ūkanotas',
      'opal': 'Opalas',
      'bluehour': 'Mėlynoji valanda',
      'iris': 'Vilkdalgis',
      'astral': 'Žvaigždėtas',
      'rosemoon': 'Rožinis mėnulis',
      'coral': 'Koralas',
      'blush': 'Raudonis',
      'amethyst': 'Ametistas',
      'lavender': 'Marmuras',
      'marine': 'Jūra',
      'lagoon': 'Įlanka',
      'mint': 'Vėjelis',
      'jade': 'Nefritas',
      'pearl': 'Perlas',
      'frost': 'Šerkšnas',
      'silver': 'Sidabras',
      'cloud': 'Medvilnė',
      'moonstone': 'Mėnulio akmuo',
      'horizon': 'Horizontas',
      'aether': 'Eteris',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Auksinė',
      'cb692f6': 'Purpurinė',
      'cfde047': 'Citrininė',
      'cfbbf24': 'Saulėgrąžų',
      'cf59e0b': 'Gintarinė',
      'cd97706': 'Medaus',
      'cfdba74': 'Persikų',
      'cfb923c': 'Mandarinų',
      'cf97316': 'Oranžinė',
      'cff8a5b': 'Lašišų',
      'cfb7185': 'Rožių',
      'cfda4af': 'Pudros rožinė',
      'cf472b6': 'Rožinė',
      'cf0abfc': 'Orchidėjų',
      'ce879f9': 'Fuksija',
      'cd8b4fe': 'Alyvinė',
      'cc084fc': 'Ametisto',
      'ca78bfa': 'Žibuoklių',
      'c8b5cf6': 'Vynuogių',
      'ca5b4fc': 'Debesų',
      'c818cf8': 'Žiemės',
      'c7c83fd': 'Vilkdalgių',
      'c6366f1': 'Indigo',
      'c93c5fd': 'Ledo mėlyna',
      'c60a5fa': 'Dangaus mėlyna',
      'c38bdf8': 'Jūros',
      'c0ea5e9': 'Safyro',
      'c67e8f9': 'Akvamarino',
      'c22d3ee': 'Turkio',
      'c5eead4': 'Vandens žalia',
      'c2dd4bf': 'Lagūnos',
      'c14b8a6': 'Melsvai žalia',
      'c6ee7b7': 'Mėtų',
      'c86efac': 'Daigų',
      'ca3e635': 'Žaliųjų citrinų',
      'cbef264': 'Pistacijų',
      'cd9f99d': 'Arbatos žalia',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x žvaigždžių dulkės · Žiūrėti reklamą';

  @override
  String dustAdOffer(int dust) {
    return 'Žiūrėti reklamą +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Gavote žvaigždžių dulkių: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Atlygis padvigubintas: žvaigždžių dulkių +$dust.';
  }

  @override
  String get adUnavailable =>
      'Reklamos dabar nepavyko įkelti. Bandykite vėl po kurio laiko.';

  @override
  String get privacyOptions => 'Privatumo parinktys';

  @override
  String get notEnoughDust =>
      'Neturite pakankamai žvaigždžių dulkių. Spręskite lygius, kad gautumėte daugiau.';

  @override
  String get noMistakes => 'Klaidų nėra, jūsų lenta teisingame kelyje.';

  @override
  String get alreadyChecked =>
      'Šią lentą jau patikrinote. Pirmiausia atlikite naują ėjimą.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Žvaigždžių dulkių: $dust · Užuominos: $hintTokens · Atšaukimai: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Užuominos +$hints, Atšaukimai +$undos';
  }

  @override
  String get settings => 'Nustatymai';

  @override
  String get sfxVolume => 'Garso efektai';

  @override
  String get darkTheme => 'Tamsi tema';

  @override
  String get vibration => 'Vibracija';

  @override
  String get language => 'Kalba';

  @override
  String get languageSoon => 'Netrukus';

  @override
  String get backToMenu => 'Grįžti į pagrindinį meniu';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versija $version';
  }

  @override
  String get tutorial => 'Mokymas';

  @override
  String get openTutorial => 'Atidaryti mokymą';

  @override
  String get skip => 'Praleisti';

  @override
  String get start => 'Pradėti';

  @override
  String get tutorialWrong => 'Dar ne, palieskite dar kartą.';

  @override
  String get tutorialWell => 'Puiku!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Palieskite ir padėkite',
      'pair': 'Daugiausia du greta',
      'lineFull': 'Pusė žvaigždžių, pusė mėnulių',
      'constraint': 'Ženklai = ir ×',
      'other': 'Jūs pasiruošę!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Kiekvienas palietimas keičia langelį: tuščias → žvaigždė → mėnulis. Padėkite žvaigždę į šviečiantį langelį.',
      'pair': 'Eilutėje ar stulpelyje negali būti trijų vienodų simbolių greta. Jei įstrigote, padės Užuomina: paspauskite mygtuką Užuomina apačioje.',
      'lineFull': 'Kiekvienoje eilutėje ir stulpelyje yra 3 žvaigždės ir 3 mėnuliai. Į šią eilutę per klaidą pateko ketvirtas mėnulis. Atšaukti atšaukia paskutinį jūsų ėjimą: paspauskite mygtuką Atšaukti.',
      'constraint': 'Ženklu = sujungti langeliai yra vienodi, ženklu × sujungti skirtingi. Dviejuose paskutiniuose jūsų ėjimuose yra klaida. Be klaidų grąžina lentą į paskutinę visiškai teisingą būseną: paspauskite mygtuką Be klaidų.',
      'other': 'Kiekvieną galvosūkį galima išspręsti vien logika, be spėliojimo. Užuomina, Atšaukti ir Be klaidų yra su jumis kiekviename lygyje. Smagaus žaidimo!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Užuomina rodo kitą žingsnį ir kodėl: šalia dviejų pažymėtų mėnulių negali būti trečio. Padėkite žvaigždę į šviečiantį langelį.',
      'lineFull': 'Mėnulis atšauktas. Eilutėje jau yra 3 mėnuliai; kas turi būti paskutiniame langelyje?',
      'constraint': 'Klaidingi ėjimai atšaukti. Gretimas langelis yra mėnulis, o tarp jų yra =; kas turi būti šviečiančiame langelyje?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Pagalbininkai ir atlygiai';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Kiekviename lygyje nemokamai turite: užuominos $hints, atšaukimai $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Kas $every lygių pirmas išsprendimas duoda užuominų +$hints ir atšaukimų +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Kai baigiasi nemokami panaudojimai ir žetonai, pagalbininkai kainuoja žvaigždžių dulkes: užuomina $hint, atšaukimas $undo, Be klaidų $rewind. Galite juos įsigyti ir iš anksto parduotuvės skirtuke Pagalbininkai.';
  }

  @override
  String get helperRuleCheck =>
      'Be klaidų netikrina tos pačios lentos du kartus; prieš naudodami vėl atlikite naują ėjimą.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Pirmas naujo lygio išsprendimas duoda žvaigždžių dulkių: $reward, o be užuominų dar +$bonus. Iššūkiai duoda $multiplier× daugiau.';
  }

  @override
  String get statsTitle => 'Statistika';

  @override
  String get statSolved => 'Išspręsta';

  @override
  String get statBest => 'Geriausias laikas';

  @override
  String get statAverage => 'Vidurkis';

  @override
  String get statNoHints => 'Išspręsta be užuominų';

  @override
  String get statLevel => 'Dabartinis lygis';

  @override
  String get statTotal => 'Bendras laikas';

  @override
  String get statHintsUsed => 'Panaudotos užuominos';

  @override
  String get statFewestMoves => 'Mažiausiai ėjimų';

  @override
  String get statAverageMoves => 'Vidutiniškai ėjimų';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (L$level)';
  }

  @override
  String get newRecord => 'Naujas rekordas!';

  @override
  String get record => 'Rekordas';

  @override
  String get statsEmpty =>
      'Dar nėra išspręstų lygių. Statistika pasirodys čia po pirmojo lygio.';

  @override
  String get rule1 =>
      'Į kiekvieną langelį padėkite žvaigždę arba mėnulį. Kiekvienas palietimas jį keičia: tuščias → žvaigždė → mėnulis → tuščias.';

  @override
  String get rule2 =>
      'Eilutėje ar stulpelyje greta gali būti daugiausia du vienodi simboliai.';

  @override
  String get rule3 =>
      'Kiekvienoje eilutėje ir stulpelyje yra 3 žvaigždės ir 3 mėnuliai.';

  @override
  String get rule4 =>
      'Ženklu = sujungti langeliai turi būti vienodi, ženklu × sujungti skirtingi.';

  @override
  String get rule5 =>
      'Kiekvieną galvosūkį galima išspręsti vien logika, be spėliojimo. Jei įstrigote, Užuomina parodys kitą žingsnį ir kodėl.';

  @override
  String get hintThreeInARow =>
      'Trys vienodi simboliai negali būti greta. Pakeiskite vieną iš pažymėtų langelių.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'oje eilutėje',
      'other': 'ame stulpelyje',
    });
    return 'Kiekvienoje eilutėje ir stulpelyje turi būti 3 žvaigždės ir 3 mėnuliai. Pažymėt$_temp0 šio simbolio per daug.';
  }

  @override
  String get hintSameBroken =>
      'Ženklu = sujungtuose langeliuose turi būti tas pats simbolis.';

  @override
  String get hintDifferentBroken =>
      'Ženklu × sujungtuose langeliuose turi būti skirtingi simboliai.';

  @override
  String get hintWrongCell =>
      'Pažymėtas langelis neteisingas. Dabar jokia taisyklė nepažeista, bet su šiuo simboliu galvosūkio išspręsti neįmanoma. Išvalykite langelį.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Pažymėtame langelyje turi būti $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Greta yra du simboliai: $_temp0. Trys vienodi iš eilės negalimi, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Tarp dviejų vienodų simbolių ($_temp0) yra vienas tuščias langelis. Toks pat simbolis ten duotų tris iš eilės, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Ženklas = reiškia, kad abu langeliai vienodi. Gretimame langelyje yra $_temp0, todėl ir pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    return 'Ženklas × reiškia, kad langeliai skirtingi. Gretimame langelyje yra $_temp0, todėl pažymėtame langelyje turi būti $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Šioje eilutėje',
      'other': 'Šiame stulpelyje',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždės',
      'other': 'mėnuliai',
    });
    return '$_temp0 jau yra 3 simboliai: $_temp1. Likusiuose langeliuose turi būti $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'šios eilutės',
      'other': 'šio stulpelio',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'žvaigždė',
      'other': 'mėnulis',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'eilutės',
      'other': 'stulpelio',
    });
    return 'Kiekvienas taisyklingas $_temp0 užpildymo būdas į pažymėtą langelį įdeda: $_temp1. Apgalvokite $_temp2 tuščius langelius ir ženklus kartu.';
  }

  @override
  String get daily => 'Dienos galvosūkis';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Dienos galvosūkis · $difficulty';
  }

  @override
  String get continueDaily => 'Tęsti dienos galvosūkį';

  @override
  String todaysRanking(int rank) {
    return 'Šiandienos reitingas · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Naujas galvosūkis po $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours val. $minutes min.';
  }

  @override
  String get difficultyEasy => 'Lengvas';

  @override
  String get difficultyMedium => 'Vidutinis';

  @override
  String get difficultyHard => 'Sunkus';

  @override
  String get dailyLabel => 'Dienos';

  @override
  String get dailyStartBody =>
      'Skaičiuojamas tik pirmas bandymas. Kol esate ne galvosūkyje, laikas stovi.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Pagalbininkai šiame galvosūkyje: Užuomina ×$hints, Atšaukti ×$undos. Be klaidų nėra.';
  }

  @override
  String get dailyStart => 'Pradėti';

  @override
  String get dailyOfflineTitle => 'Nėra interneto';

  @override
  String get dailyOfflineBody =>
      'Dienos galvosūkiui reikia interneto ryšio. Bandykite dar kartą, kai būsite prisijungę.';

  @override
  String get dailyNotReady =>
      'Šiandienos galvosūkis dar neparuoštas. Bandykite šiek tiek vėliau.';

  @override
  String get dailyClosed =>
      'Šios dienos galvosūkis uždarytas. Kitas prasideda 00:00 UTC.';

  @override
  String get dailyFailed => 'Kažkas nepavyko. Bandykite šiek tiek vėliau.';

  @override
  String get dailyHelperUsedUp =>
      'Šis pagalbininkas šiandienos galvosūkyje jau išnaudotas.';

  @override
  String get profileNameTitle => 'Profilio vardas';

  @override
  String profileNameBody(int min, int max) {
    return 'Šį vardą kiti matys reitinge. $min–$max raidės ar skaitmenys, tarp žodžių po vieną tarpą.';
  }

  @override
  String get profileNameHint => 'Jūsų vardas';

  @override
  String get profileNameInvalid => 'Šis vardas neatitinka taisyklių.';

  @override
  String get save => 'Išsaugoti';

  @override
  String get dailySending => 'Siunčiamas jūsų rezultatas…';

  @override
  String get dailySendFailed =>
      'Rezultato išsiųsti nepavyko. Jis bus išsiųstas, kai būsite prisijungę.';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Jūsų vieta: $rank iš $players';
  }

  @override
  String get leaderboard => 'Reitingas';

  @override
  String get leaderboardToday => 'Šiandien';

  @override
  String get leaderboardYesterday => 'Vakar';

  @override
  String get leaderboardNote => 'Diena keičiasi 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Dar niekas jo neišsprendė.';

  @override
  String get leaderboardNotPlayed => 'Šios dienos galvosūkio neišsprendėte.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Prizai pirmiems 3 (žvaigždžių dulkių): $first / $second / $third';
  }

  @override
  String get streakTitle => 'Dienų serija';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dienų',
      many: '$n dienos',
      few: '$n dienos',
      one: '$n diena',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Užšaldymai: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Spręskite dienos galvosūkį kasdien, kad serija augtų. Užšaldymas išgelbsti praleistą dieną, bet serijos nepailgina. Kas $week dienas gaunate +$bonus žvaigždžių dulkių.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Iki naujo užšaldymo liko išspręsti dienos galvosūkių: $solves.';
  }

  @override
  String get streakFreezeFull =>
      'Užšaldymų turite daugiausia. Naujas pradės kauptis, kai panaudosite vieną.';

  @override
  String get prizeTitle => 'Sveikiname!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Vakarykščiame dienos galvosūkyje užėmėte #$rank vietą! +$dust žvaigždžių dulkių';
  }

  @override
  String get freezeName => 'Serijos užšaldymas';

  @override
  String freezeInfo(int max) {
    return 'Išsaugo dienų seriją, kai praleidžiate dieną. Galite turėti daugiausia $max.';
  }

  @override
  String get freezeBuy => 'Pirkti';

  @override
  String freezeConfirm(int price) {
    return 'Pirkti 1 serijos užšaldymą? Žvaigždžių dulkių: $price';
  }

  @override
  String get freezeBought => 'Serijos užšaldymas nupirktas.';

  @override
  String get profileName => 'Profilio vardas';

  @override
  String get change => 'Keisti';

  @override
  String freezeFull(int max) {
    return 'Užšaldymų galite turėti daugiausia: $max.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Susieti';

  @override
  String get linkedGooglePlay => 'Susieta';

  @override
  String get linkedGooglePlayDone =>
      'Jūsų profilis susietas su Google Play. Susiekite jį ir naujame telefone, ir jūsų vardas, serija bei pažanga keliaus kartu.';

  @override
  String get linkedGooglePlaySwitched =>
      'Perjungta į šios Google Play paskyros profilį.';

  @override
  String get linkFailed =>
      'Nepavyko susieti su Google Play. Bandykite dar kartą.';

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
  String get unlinkTitle => 'Atsieti Google Play?';

  @override
  String get unlinkBody =>
      'Pažanga lieka šiame telefone; debesies išsaugojimas, vardas ir serija lieka Google Play paskyroje. Norėdami pakeisti paskyrą, pirmiausia pakeiskite ją programėlėje Play Games, tada čia vėl palieskite Susieti.';

  @override
  String get unlink => 'Atsieti';

  @override
  String get unlinkDone => 'Google Play atsieta.';

  @override
  String get adFreeActive => 'Be reklamų';

  @override
  String get redeemCode => 'Panaudoti kodą';

  @override
  String get redeemCodeBody =>
      'Įveskite gautą kodą. Kiekvienas kodas veikia vieną kartą paskyrai.';

  @override
  String get redeem => 'Panaudoti';

  @override
  String get codeInvalid => 'Šis kodas negalioja. Patikrinkite raides.';

  @override
  String get codeAlreadyUsed => 'Šį kodą jau panaudojote.';

  @override
  String get codeUsedUp => 'Šio kodo panaudojimai baigėsi.';

  @override
  String get codeExpired => 'Šio kodo galiojimas baigėsi.';

  @override
  String get codeOffline => 'Kodui panaudoti reikia interneto.';

  @override
  String get codeRedeemed => 'Kodas panaudotas';

  @override
  String codeRewardDust(int dust) {
    return 'Žvaigždžių dulkių +$dust';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Reklamos pašalintos';

  @override
  String codeRewardItem(String name) {
    return 'Nauja: $name';
  }

  @override
  String get codeRewardNothingNew => 'Jau turite viską, ką duoda šis kodas.';

  @override
  String get codeAdFreeLinkTip =>
      'Susiekite Google Play (Nustatymai), ir žaidimas be reklamų persikels į naują telefoną.';

  @override
  String get shopDust => 'Dulkės';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Žvaigždžių dulkių: $dustString';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % daugiau';
  }

  @override
  String get removeAds => 'Pašalinti reklamas';

  @override
  String get removeAdsBody =>
      'Jokių reklamų tarp lygių. Lieka jūsų Google paskyroje, ir naujame telefone.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Pridėta žvaigždžių dulkių: $dustString.';
  }

  @override
  String get storePending =>
      'Mokėjimas laukia patvirtinimo. Bus pridėta, kai tik jis praeis.';

  @override
  String get storeFailed => 'Pirkimas nepavyko. Bandykite dar kartą.';

  @override
  String get storeUnavailable =>
      'Pirkimai šiuo metu negalimi. Įsitikinkite, kad Google Play parduotuvė įdiegta ir atnaujinta.';

  @override
  String get dailyReminder => 'Dienos priminimas';

  @override
  String get reminderTitle => 'Naujas dienos galvosūkis paruoštas';

  @override
  String get reminderBody => 'Šiandienos galvosūkis jūsų laukia.';

  @override
  String reminderBodyStreak(int count) {
    return 'Tęskite savo seriją (dienų: $count)!';
  }

  @override
  String get reminderAskTitle => 'Priminti jums rytoj?';

  @override
  String get reminderAskBody =>
      'Galime atsiųsti pranešimą, kai kitas dienos galvosūkis bus paruoštas. Bet kada galite tai išjungti Nustatymuose.';

  @override
  String get reminderAskYes => 'Taip, priminti';

  @override
  String get reminderAskNo => 'Ne dabar';

  @override
  String get reminderDenied =>
      'Šios programėlės pranešimai išjungti. Juos galite leisti telefono nustatymuose.';

  @override
  String get cloudSaveTitle => 'Rastas išsaugojimas debesyje';

  @override
  String get cloudSaveBody =>
      'Šioje Google Play paskyroje išsaugota kita pažanga. Kurią norite palikti? Kita bus pakeista.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Debesis: Lygis $level · žvaigždžių dulkių: $dust';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Šis telefonas: Lygis $level · žvaigždžių dulkių: $dust';
  }

  @override
  String get cloudSaveUseCloud => 'Debesis';

  @override
  String get cloudSaveUsePhone => 'Šis telefonas';

  @override
  String cloudSaveRestored(int level) {
    return 'Išsaugojimas iš debesies įkeltas: Lygis $level.';
  }

  @override
  String get deleteAccount => 'Ištrinti mano paskyrą';

  @override
  String get deleteAccountTitle => 'Ištrinti paskyrą?';

  @override
  String get deleteAccountBody =>
      'Bus ištrinti profilio vardas, serija, išsaugojimas debesyje ir jūsų eilutės reitinge. Lygių pažanga ir žvaigždžių dulkės liks šiame telefone. To atšaukti negalima.';

  @override
  String get deleteAccountDone => 'Jūsų paskyra ištrinta.';

  @override
  String get delete => 'Ištrinti';

  @override
  String dailyServerError(String code) {
    return 'Serveryje kažkas nepavyko ($code). Bandykite šiek tiek vėliau.';
  }
}
