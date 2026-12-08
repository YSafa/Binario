// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Somali (`so`).
class AppLocalizationsSo extends AppLocalizations {
  AppLocalizationsSo([String locale = 'so']) : super(locale);

  @override
  String get subtitle => 'Halxidaal macquul ah oo xiddigo iyo dayaxyo leh';

  @override
  String get play => 'Ciyaar';

  @override
  String get continueGame => 'Sii wad';

  @override
  String get howToPlay => 'Sida loo ciyaaro';

  @override
  String get ok => 'Haye';

  @override
  String get back => 'Dib u noqo';

  @override
  String level(int n) {
    return 'Heerka $n';
  }

  @override
  String playLevel(int n) {
    return 'Ciyaar · Heerka $n';
  }

  @override
  String continueLevel(int n) {
    return 'Sii wad · Heerka $n';
  }

  @override
  String get levels => 'Heerarka';

  @override
  String get levelNotSolved => 'Weli lama xallin';

  @override
  String get levelNoRecord =>
      'Heerkan weli rikoor ma laha. Mar kale xalli si aad halkan ugu aragto.';

  @override
  String get recordTime => 'Waqtiga ugu fiican';

  @override
  String get recordMoves => 'Tallaabooyinka ugu yar';

  @override
  String get recordNoHints => 'Tilmaan la\'aan';

  @override
  String get yes => 'Haa';

  @override
  String get no => 'Maya';

  @override
  String get cancel => 'Jooji';

  @override
  String get abandonTitle => 'Heer aan dhammaan';

  @override
  String abandonBody(int unfinished, int next) {
    return 'Heerka $unfinished ma dhammaan. Ma ka tagaysaa oo ma furaysaa heerka $next? Horumarka heerka aan dhammaan wuu lumi doonaa.';
  }

  @override
  String get challenge => 'Tartan ✦';

  @override
  String get challengeBody =>
      'Heerkan wuxuu u baahan yahay feker yar oo dheeraad ah: waxaa laga yaabaa inaad mar wada eegto saf ama tiir dhan.';

  @override
  String get time => 'Waqti';

  @override
  String get moves => 'Tallaabooyin';

  @override
  String get levelLabel => 'Heer';

  @override
  String get hints => 'Tilmaamo';

  @override
  String get winTitle => 'Halxidaalka waa la xalliyay';

  @override
  String get nextLevel => 'Heerka xiga';

  @override
  String get mainMenu => 'Liiska ugu weyn';

  @override
  String get hint => 'Tilmaan';

  @override
  String get hintTitle => 'Tilmaan';

  @override
  String get hintMistakeTitle => 'Khalad baa jira';

  @override
  String get applyHint => 'Dhig';

  @override
  String get clearCell => 'Tirtir';

  @override
  String get close => 'Xir';

  @override
  String get undo => 'Ka noqo';

  @override
  String get restart => 'Dib u bilow';

  @override
  String get rewind => 'Khalad la\'aan';

  @override
  String get dust => 'Boodhka xiddigaha';

  @override
  String get token => 'Calaamad';

  @override
  String get free => 'Bilaash';

  @override
  String get shop => 'Dukaan';

  @override
  String get shopThemes => 'Mawduucyo';

  @override
  String get shopStars => 'Xiddigo';

  @override
  String get shopMoons => 'Dayaxyo';

  @override
  String get shopColors => 'Midabyo';

  @override
  String get helpers => 'Caawiyeyaal';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Tilmaan',
      'undo': 'Ka noqo',
      'other': 'Khalad la\'aan',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Wuxuu tusaa tallaabada xigta iyo sababta; haddii looxa khalad ku jiro, kaas marka hore.',
      'undo': 'Wuxuu ka noqdaa tallaabadaadii ugu dambeysay.',
      'other': 'Wuxuu looxa ku celiyaa markii ugu dambeysay ee uu gebi ahaanba saxsanaa, wuxuuna ka noqdaa tallaabooyinkii ka dambeeyay.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Waxaad haysataa: $n';
  }

  @override
  String get all => 'Dhammaan';

  @override
  String get confirmPurchase => 'Iibsasho';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Iibso · $count × $name · boodh: $price';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name oo lagu iibsanayo boodhka xiddigaha: $price. Ma xaqiijinaysaa?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Waa lagu daray: $count × $name.';
  }

  @override
  String get colorFor => 'Midab:';

  @override
  String get forStars => 'Xiddigo';

  @override
  String get forMoons => 'Dayaxyo';

  @override
  String get usedOnStars => 'xiddigaha';

  @override
  String get usedOnMoons => 'dayaxyada';

  @override
  String usedOn(String where) {
    return 'Waxaa loo isticmaalaa $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'dayaxyada',
      'other': 'xiddigaha',
    });
    return 'Midabkan waxaa loo isticmaalaa $_temp0. Xiddigaha iyo dayaxyada ma yeelan karaan isku midab.';
  }

  @override
  String get inventory => 'Kayd';

  @override
  String get inUse => 'La isticmaalayo';

  @override
  String get owned => 'Adigaa leh';

  @override
  String get use => 'Isticmaal';

  @override
  String buyFor(int price) {
    return 'Iibso · boodhka xiddigaha: $price';
  }

  @override
  String get bought => 'Waa la iibsaday waana la isticmaalayaa.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Muuqaal: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Habeen',
      'sunset': 'Qorrax dhac',
      'ocean': 'Badweyn',
      'forest': 'Kayn',
      'lavender': 'Lavender',
      'aurora': 'Iftiinka waqooyi',
      'desert': 'Lama degaan',
      'glacier': 'Baraf weyn',
      'nebula': 'Galaxy',
      'coral': 'Shacab badeed',
      'midnight': 'Saqdhexe',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Qorrax',
      'nova': 'Dhimbiil',
      'polar': 'Xiddigta waqooyi',
      'vega': 'Vega',
      'halo': 'Goobo iftiin',
      'aurora': 'Waaberi',
      'comet': 'Xiddig dabo leh',
      'zenith': 'Sare',
      'ember': 'Dhuxul',
      'astra': 'Astra',
      'lyra': 'Kaban',
      'sirius': 'Sirius',
      'dawn': 'Arooryo',
      'pulse': 'Garaac',
      'prism': 'Prism',
      'cosmos': 'Koon',
      'flare': 'Olol',
      'arctic': 'Qabow',
      'lotus': 'Lotus',
      'ion': 'Ion',
      'crown': 'Taaj',
      'echo': 'Dhawaaq',
      'orbit': 'Wareeg',
      'radiant': 'Dhalaal',
      'solstice': 'Qorrax joogsi',
      'mirage': 'Dhalanteed',
      'nebula': 'Ciir',
      'photon': 'Foton',
      'celeste': 'Cir',
      'equinox': 'Sinnaanta',
      'lumen': 'Iftiin',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Bil cusub',
      'dusk': 'Fiid',
      'eclipse': 'Qabsasho',
      'tide': 'Mawjad',
      'selene': 'Dayax buuxa',
      'noctis': 'Mugdi',
      'crescent': 'Godka',
      'velvet': 'Maqmal',
      'indigo': 'Buluug habeen',
      'twilight': 'Galab',
      'dream': 'Riyo',
      'misty': 'Ceeryaamo',
      'opal': 'Opal',
      'bluehour': 'Saacadda buluugga',
      'iris': 'Iris',
      'astral': 'Xiddigle',
      'rosemoon': 'Dayax ubax',
      'coral': 'Shacab',
      'blush': 'Casaan',
      'amethyst': 'Amethyst',
      'lavender': 'Marmar',
      'marine': 'Bad',
      'lagoon': 'Gacan',
      'mint': 'Neecaw',
      'jade': 'Jade',
      'pearl': 'Luul',
      'frost': 'Dhedo baraf',
      'silver': 'Lacag',
      'cloud': 'Suuf',
      'moonstone': 'Dhagaxa dayaxa',
      'horizon': 'Jiifka',
      'aether': 'Ether',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Dahab',
      'cb692f6': 'Guduud',
      'cfde047': 'Liin dhanaan',
      'cfbbf24': 'Gabbal-raac',
      'cf59e0b': 'Cambar',
      'cd97706': 'Malab',
      'cfdba74': 'Khoukh',
      'cfb923c': 'Mandariin',
      'cf97316': 'Oranji',
      'cff8a5b': 'Salmon',
      'cfb7185': 'Ubax',
      'cfda4af': 'Casaan khafiif',
      'cf472b6': 'Basali',
      'cf0abfc': 'Orkiid',
      'ce879f9': 'Fuchsia',
      'cd8b4fe': 'Lilac',
      'cc084fc': 'Amethyst',
      'ca78bfa': 'Violet',
      'c8b5cf6': 'Canab',
      'ca5b4fc': 'Daruur',
      'c818cf8': 'Periwinkle',
      'c7c83fd': 'Iris',
      'c6366f1': 'Nili',
      'c93c5fd': 'Buluug baraf',
      'c60a5fa': 'Buluug cir',
      'c38bdf8': 'Bad',
      'c0ea5e9': 'Sapphire',
      'c67e8f9': 'Aquamarine',
      'c22d3ee': 'Firuus',
      'c5eead4': 'Cagaar biyood',
      'c2dd4bf': 'Laguun',
      'c14b8a6': 'Cagaar buluug',
      'c6ee7b7': 'Naanac',
      'c86efac': 'Biqil',
      'ca3e635': 'Liin',
      'cbef264': 'Pistachio',
      'cd9f99d': 'Cagaar shaah',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x boodhka xiddigaha · Daawo xayeysiis';

  @override
  String dustAdOffer(int dust) {
    return 'Daawo xayeysiis +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Waxaad heshay boodhka xiddigaha: +$dust.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Abaalmarinta waa la labanlaabay: boodhka xiddigaha +$dust.';
  }

  @override
  String get adUnavailable =>
      'Xayeysiiska hadda lama soo dejin karo. Mar kale isku day wax yar kadib.';

  @override
  String get privacyOptions => 'Doorashooyinka qarsoodiga';

  @override
  String get notEnoughDust =>
      'Boodhka xiddigaha kuguma filna. Xalli heerar si aad u hesho wax badan.';

  @override
  String get noMistakes =>
      'Khalad ma jiro, looxaagu waddo sax ah buu ku socdaa.';

  @override
  String get alreadyChecked =>
      'Looxan horay ayaad u hubisay. Marka hore samee tallaabo cusub.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return 'Boodhka xiddigaha: $dust · Tilmaamo: $hintTokens · Ka noqosho: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Tilmaamo +$hints, Ka noqosho +$undos';
  }

  @override
  String get settings => 'Dejinta';

  @override
  String get sfxVolume => 'Saameynta codka';

  @override
  String get darkTheme => 'Mawduuc madow';

  @override
  String get vibration => 'Gariir';

  @override
  String get language => 'Luqad';

  @override
  String get languageSoon => 'Dhowaan';

  @override
  String get backToMenu => 'Ku noqo liiska ugu weyn';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Nooca $version';
  }

  @override
  String get tutorial => 'Hage';

  @override
  String get openTutorial => 'Fur hagaha';

  @override
  String get skip => 'Ka bood';

  @override
  String get start => 'Bilow';

  @override
  String get tutorialWrong => 'Weli maya, mar kale taabo.';

  @override
  String get tutorialWell => 'Aad u fiican!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Taabo si aad u dhigto',
      'pair': 'Ugu badnaan laba is ag taal',
      'lineFull': 'Kala bar xiddigo, kala bar dayaxyo',
      'constraint': 'Calaamadaha = iyo ×',
      'other': 'Diyaar baad tahay!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Taabasho kasta oo sanduuq ah way beddeshaa: madhan → xiddig → dayax. Xiddig dhig sanduuqa dhalaalaya.',
      'pair': 'Saf ama tiir gudihiisa saddex calaamadood oo isku mid ah isma agi karaan. Haddii aad xayirantahay, Tilmaan ayaa ku caawinaysa: riix badhanka Tilmaan ee hoose.',
      'lineFull': 'Saf kasta iyo tiir kasta waxay leeyihiin 3 xiddig iyo 3 dayax. Safkan waxaa si khalad ah loogu daray dayax afraad. Ka noqo wuxuu ka noqdaa tallaabadaadii ugu dambeysay: riix badhanka Ka noqo.',
      'constraint': 'Sanduuqyada lagu xiray = waa isku mid, kuwa lagu xiray × way kala duwan yihiin. Labadaada tallaabo ee ugu dambeeyay khalad baa ku jira. Khalad la\'aan wuxuu looxa ku celiyaa markii ugu dambeysay ee uu gebi ahaanba saxsanaa: riix badhanka Khalad la\'aan.',
      'other': 'Halxidaal kasta waxaa lagu xalliyaa caqli kaliya, mala-awaal la\'aan. Tilmaan, Ka noqo iyo Khalad la\'aan heer kasta way kula jiraan. Ku raaxayso!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Tilmaan wuxuu tusaa tallaabada xigta iyo sababta: dayax saddexaad ma dhinac istaagi karo labada dayax ee la calaamadeeyay. Xiddig dhig sanduuqa dhalaalaya.',
      'lineFull': 'Dayaxa waa laga noqday. Safku horey ayuu u leeyahay 3 dayax; maxaa gala sanduuqa ugu dambeeya?',
      'constraint': 'Tallaabooyinkii khaldanaa waa laga noqday. Sanduuqa dariska ah waa dayax, dhexdoodana waxaa ah =; maxaa gala sanduuqa dhalaalaya?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Caawiyeyaal iyo abaalmarinno';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Heer kasta waxaad bilaash ku haysataa: tilmaamo $hints, ka noqosho $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return '$every heer kasta, xalka koowaad wuxuu ku siiyaa tilmaamo +$hints iyo ka noqosho +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Marka isticmaalka bilaashka ah iyo calaamadaha dhammaadaan, caawiyeyaashu waxay ku kacaan boodhka xiddigaha: tilmaan $hint, ka noqosho $undo, Khalad la\'aan $rewind. Sidoo kale waad iibsan kartaa horay qaybta Caawiyeyaal ee dukaanka.';
  }

  @override
  String get helperRuleCheck =>
      'Khalad la\'aan ma hubiyo isla looxa laba jeer; samee tallaabo cusub ka hor intaadan mar kale isticmaalin.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Xallinta koowaad ee heer cusub waxay bixisaa boodhka xiddigaha: $reward, iyo +$bonus dheeraad ah tilmaan la\'aan. Tartamadu waxay bixiyaan $multiplier jeer in ka badan.';
  }

  @override
  String get statsTitle => 'Tirakoob';

  @override
  String get statSolved => 'La xalliyay';

  @override
  String get statBest => 'Waqtiga ugu fiican';

  @override
  String get statAverage => 'Celcelis';

  @override
  String get statNoHints => 'Lagu xalliyay tilmaan la\'aan';

  @override
  String get statLevel => 'Heerka hadda';

  @override
  String get statTotal => 'Waqtiga guud';

  @override
  String get statHintsUsed => 'Tilmaamaha la isticmaalay';

  @override
  String get statFewestMoves => 'Tallaabooyinka ugu yar';

  @override
  String get statAverageMoves => 'Celceliska tallaabooyinka';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (H$level)';
  }

  @override
  String get newRecord => 'Rikoor cusub!';

  @override
  String get record => 'Rikoor';

  @override
  String get statsEmpty =>
      'Weli heer lama xallin. Tirakoobkaagu halkan ayuu ka muuqan doonaa heerka koowaad kadib.';

  @override
  String get rule1 =>
      'Sanduuq kasta ku dhig xiddig ama dayax. Taabasho kasta way beddeshaa: madhan → xiddig → dayax → madhan.';

  @override
  String get rule2 =>
      'Saf ama tiir gudihiisa ugu badnaan laba calaamadood oo isku mid ah ayaa is ag istaagi kara.';

  @override
  String get rule3 =>
      'Saf kasta iyo tiir kasta waxay leeyihiin 3 xiddig iyo 3 dayax.';

  @override
  String get rule4 =>
      'Sanduuqyada lagu xiray = waa inay isku mid noqdaan, kuwa lagu xiray × waa inay kala duwanaadaan.';

  @override
  String get rule5 =>
      'Halxidaal kasta waxaa lagu xallin karaa caqli kaliya, mala-awaal la\'aan. Haddii aad xayirantahay, Tilmaan ayaa ku tusaya tallaabada xigta iyo sababta.';

  @override
  String get hintThreeInARow =>
      'Saddex calaamadood oo isku mid ah isma agi karaan. Beddel mid ka mid ah sanduuqyada la calaamadeeyay.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safka',
      'other': 'Tiirka',
    });
    return 'Saf kasta iyo tiir kasta waa inay lahaadaan 3 xiddig iyo 3 dayax. $_temp0 la calaamadeeyay calaamaddan aad buu uga badan yahay.';
  }

  @override
  String get hintSameBroken =>
      'Sanduuqyada lagu xiray = waa inay lahaadaan isku calaamad.';

  @override
  String get hintDifferentBroken =>
      'Sanduuqyada lagu xiray × waa inay lahaadaan calaamado kala duwan.';

  @override
  String get hintWrongCell =>
      'Sanduuqa la calaamadeeyay waa khalad. Hadda xeer lama jebinayo, laakiin calaamaddan halxidaalka lama xallin karo. Tirtir sanduuqa.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Sanduuqa la calaamadeeyay waa inuu noqdaa $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Laba calaamadood ayaa is ag taagan: $_temp0. Saddex isku xigta lama oggola, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Laba calaamadood oo isku mid ah ($_temp0) dhexdooda waxaa ku yaal hal meel bannaan oo keliya. Isla calaamaddaas halkaas waxay samayn lahayd saddex isku xigta, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Calaamadda = waxay ka dhigan tahay in labada sanduuq ay isku mid yihiin. Dariskiisu waa $_temp0, sidaa darteed sanduuqa la calaamadeeyay sidoo kale waa inuu noqdaa $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    return 'Calaamadda × waxay ka dhigan tahay in labada sanduuq ay kala duwan yihiin. Dariskiisu waa $_temp0, sidaa darteed sanduuqa la calaamadeeyay waa inuu noqdaa $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'Safkan',
      'other': 'Tiirkan',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddigo',
      'other': 'dayaxyo',
    });
    return '$_temp0 horey ayuu u leeyahay 3 calaamadood: $_temp1. Sanduuqyada haray waa inay noqdaan $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'safkan',
      'other': 'tiirkan',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'xiddig',
      'other': 'dayax',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'safka',
      'other': 'tiirka',
    });
    return 'Hab kasta oo $_temp0 loogu buuxiyo xeerarka wuxuu sanduuqa la calaamadeeyay ku ridaa: $_temp1. Ka fikir meelaha bannaan iyo calaamadaha $_temp2 si wadajir ah.';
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
