// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Galician (`gl`).
class AppLocalizationsGl extends AppLocalizations {
  AppLocalizationsGl([String locale = 'gl']) : super(locale);

  @override
  String get subtitle => 'Un crebacabezas lóxico de estrelas e lúas';

  @override
  String get play => 'Xogar';

  @override
  String get continueGame => 'Continuar';

  @override
  String get howToPlay => 'Como se xoga';

  @override
  String get ok => 'Vale';

  @override
  String get back => 'Atrás';

  @override
  String level(int n) {
    return 'Nivel $n';
  }

  @override
  String playLevel(int n) {
    return 'Xogar · Nivel $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continuar · Nivel $n';
  }

  @override
  String get levels => 'Niveis';

  @override
  String get levelNotSolved => 'Aínda sen resolver';

  @override
  String get levelNoRecord =>
      'Este nivel aínda non ten récord. Resólveo outra vez para velo aquí.';

  @override
  String get recordTime => 'Mellor tempo';

  @override
  String get recordMoves => 'Menos movementos';

  @override
  String get recordNoHints => 'Sen pistas';

  @override
  String get yes => 'Si';

  @override
  String get no => 'Non';

  @override
  String get cancel => 'Cancelar';

  @override
  String get abandonTitle => 'Nivel a medias';

  @override
  String abandonBody(int unfinished, int next) {
    return 'O nivel $unfinished está a medias. Déixalo e abres o nivel $next? Perderase o progreso do nivel a medias.';
  }

  @override
  String get challenge => 'Desafío ✦';

  @override
  String get challengeBody =>
      'Este nivel require pensar un pouco máis: pode que teñas que mirar unha fila ou columna enteira á vez.';

  @override
  String get time => 'Tempo';

  @override
  String get moves => 'Movementos';

  @override
  String get levelLabel => 'Nivel';

  @override
  String get hints => 'Pistas';

  @override
  String get winTitle => 'Crebacabezas resolto';

  @override
  String get nextLevel => 'Seguinte nivel';

  @override
  String get mainMenu => 'Menú principal';

  @override
  String get hint => 'Pista';

  @override
  String get hintTitle => 'Pista';

  @override
  String get hintMistakeTitle => 'Hai un erro';

  @override
  String get applyHint => 'Colocar';

  @override
  String get clearCell => 'Borrar';

  @override
  String get close => 'Pechar';

  @override
  String get undo => 'Desfacer';

  @override
  String get restart => 'Reiniciar';

  @override
  String get rewind => 'Sen erros';

  @override
  String get dust => 'Po de estrelas';

  @override
  String get token => 'Ficha';

  @override
  String get free => 'De balde';

  @override
  String get shop => 'Tenda';

  @override
  String get shopThemes => 'Temas';

  @override
  String get shopStars => 'Estrelas';

  @override
  String get shopMoons => 'Lúas';

  @override
  String get shopColors => 'Cores';

  @override
  String get helpers => 'Axudas';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pista',
      'undo': 'Desfacer',
      'other': 'Sen erros',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Amosa o seguinte paso e por que; se o taboleiro ten un erro, primeiro ese.',
      'undo': 'Desfai o teu último movemento.',
      'other': 'Devolve o taboleiro á última vez que estaba de todo ben e desfai os movementos posteriores.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Tes: $n';
  }

  @override
  String get all => 'Todo';

  @override
  String get confirmPurchase => 'Compra';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Comprar · $count × $name · $price de po';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name por $price de po de estrelas. Confirmas?';
  }

  @override
  String helpersBought(int count, String name) {
    return 'Engadido: $count × $name.';
  }

  @override
  String get colorFor => 'Cor:';

  @override
  String get forStars => 'Estrelas';

  @override
  String get forMoons => 'Lúas';

  @override
  String get usedOnStars => 'nas estrelas';

  @override
  String get usedOnMoons => 'nas lúas';

  @override
  String usedOn(String where) {
    return 'En uso $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lúas',
      'other': 'estrelas',
    });
    return 'Esta cor úsase nas $_temp0. As estrelas e as lúas non poden ter a mesma cor.';
  }

  @override
  String get inventory => 'Inventario';

  @override
  String get inUse => 'En uso';

  @override
  String get owned => 'Teu';

  @override
  String get use => 'Usar';

  @override
  String buyFor(int price) {
    return 'Comprar · $price de po de estrelas';
  }

  @override
  String get bought => 'Comprado e en uso.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Aspecto: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noite',
      'sunset': 'Solpor',
      'ocean': 'Océano',
      'forest': 'Bosque',
      'lavender': 'Lavanda',
      'aurora': 'Aurora boreal',
      'desert': 'Deserto',
      'glacier': 'Glaciar',
      'nebula': 'Galaxia',
      'coral': 'Arrecife',
      'midnight': 'Medianoite',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Escintilla',
      'polar': 'Polar',
      'vega': 'Vega',
      'halo': 'Halo',
      'aurora': 'Alborada',
      'comet': 'Cometa',
      'zenith': 'Cénit',
      'ember': 'Brasa',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirio',
      'dawn': 'Amencer',
      'pulse': 'Pulso',
      'prism': 'Prisma',
      'cosmos': 'Cosmos',
      'flare': 'Lapa',
      'arctic': 'Xeada',
      'lotus': 'Loto',
      'ion': 'Ión',
      'crown': 'Coroa',
      'echo': 'Eco',
      'orbit': 'Órbita',
      'radiant': 'Resplandor',
      'solstice': 'Solsticio',
      'mirage': 'Miraxe',
      'nebula': 'Nebulosa',
      'photon': 'Fotón',
      'celeste': 'Ceo',
      'equinox': 'Equinoccio',
      'lumen': 'Luz',
      'quasar': 'Cuásar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Crecente',
      'dusk': 'Solpor lunar',
      'eclipse': 'Eclipse',
      'tide': 'Marea',
      'selene': 'Lúa chea',
      'noctis': 'Escuridade',
      'crescent': 'Cráter',
      'velvet': 'Veludo',
      'indigo': 'Azul noite',
      'twilight': 'Serán',
      'dream': 'Soño',
      'misty': 'Brétema',
      'opal': 'Ópalo',
      'bluehour': 'Hora azul',
      'iris': 'Iris',
      'astral': 'Estrelada',
      'rosemoon': 'Lúa rosa',
      'coral': 'Coral',
      'blush': 'Rubor',
      'amethyst': 'Ametista',
      'lavender': 'Mármore',
      'marine': 'Mar',
      'lagoon': 'Enseada',
      'mint': 'Brisa',
      'jade': 'Xade',
      'pearl': 'Perla',
      'frost': 'Carazo',
      'silver': 'Prata',
      'cloud': 'Algodón',
      'moonstone': 'Pedra lunar',
      'horizon': 'Horizonte',
      'aether': 'Éter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Ouro',
      'cb692f6': 'Morado',
      'cfde047': 'Limón',
      'cfbbf24': 'Xirasol',
      'cf59e0b': 'Ámbar',
      'cd97706': 'Mel',
      'cfdba74': 'Pexego',
      'cfb923c': 'Mandarina',
      'cf97316': 'Laranxa',
      'cff8a5b': 'Salmón',
      'cfb7185': 'Rosa',
      'cfda4af': 'Rosa empoado',
      'cf472b6': 'Rosa vivo',
      'cf0abfc': 'Orquídea',
      'ce879f9': 'Fucsia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Violeta',
      'c8b5cf6': 'Uva',
      'ca5b4fc': 'Nube',
      'c818cf8': 'Vinca',
      'c7c83fd': 'Iris',
      'c6366f1': 'Índigo',
      'c93c5fd': 'Azul xeo',
      'c60a5fa': 'Azul ceo',
      'c38bdf8': 'Mar',
      'c0ea5e9': 'Zafiro',
      'c67e8f9': 'Augamariña',
      'c22d3ee': 'Turquesa',
      'c5eead4': 'Verde auga',
      'c2dd4bf': 'Lagoa',
      'c14b8a6': 'Verde azulado',
      'c6ee7b7': 'Menta',
      'c86efac': 'Gromo',
      'ca3e635': 'Lima',
      'cbef264': 'Pistacho',
      'cd9f99d': 'Verde té',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x po de estrelas · Ver un anuncio';

  @override
  String dustAdOffer(int dust) {
    return 'Ver un anuncio +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Gañaches +$dust de po de estrelas.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Recompensa duplicada: +$dust de po de estrelas.';
  }

  @override
  String get adUnavailable =>
      'Non se puido cargar o anuncio. Téntao de novo nun anaco.';

  @override
  String get privacyOptions => 'Opcións de privacidade';

  @override
  String get notEnoughDust =>
      'Non tes po de estrelas abondo. Resolve niveis para gañar máis.';

  @override
  String get noMistakes => 'Sen erros, o teu taboleiro vai ben.';

  @override
  String get alreadyChecked =>
      'Xa comprobaches este taboleiro. Fai primeiro un movemento novo.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust de po de estrelas · Pistas: $hintTokens · Desfacer: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pistas +$hints, Desfacer +$undos';
  }

  @override
  String get settings => 'Axustes';

  @override
  String get sfxVolume => 'Efectos de son';

  @override
  String get darkTheme => 'Tema escuro';

  @override
  String get vibration => 'Vibración';

  @override
  String get language => 'Idioma';

  @override
  String get languageSoon => 'Proximamente';

  @override
  String get backToMenu => 'Volver ao menú principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versión $version';
  }

  @override
  String get tutorial => 'Titorial';

  @override
  String get openTutorial => 'Abrir o titorial';

  @override
  String get skip => 'Saltar';

  @override
  String get start => 'Comezar';

  @override
  String get tutorialWrong => 'Aínda non, toca unha vez máis.';

  @override
  String get tutorialWell => 'Xenial!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toca para colocar',
      'pair': 'Como moito dúas seguidas',
      'lineFull': 'Metade estrelas, metade lúas',
      'constraint': 'Os signos = e ×',
      'other': 'Xa estás listo!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Cada toque nunha casa cámbiaa: baleira → estrela → lúa. Pon unha estrela na casa que brilla.',
      'pair': 'Nunha fila ou columna non pode haber tres símbolos iguais seguidos. Se te atascas, Pista axúdache: preme o botón Pista de abaixo.',
      'lineFull': 'Cada fila e columna ten 3 estrelas e 3 lúas. Nesta fila púxose por erro unha cuarta lúa. Desfacer desfai o teu último movemento: preme o botón Desfacer.',
      'constraint': 'As casas unidas por = son iguais e as unidas por × son distintas. Os teus dous últimos movementos teñen un erro. Sen erros devolve o taboleiro á última vez que estaba de todo ben: preme o botón Sen erros.',
      'other': 'Todos os crebacabezas se resolven só con lóxica, sen adiviñar. Pista, Desfacer e Sen erros acompáñante en cada nivel. Que o pases ben!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Pista amosa o seguinte paso e por que: xunto ás dúas lúas marcadas non pode ir unha terceira. Pon unha estrela na casa que brilla.',
      'lineFull':
          'Desfíxose a lúa. A fila xa ten 3 lúas; que vai na última casa?',
      'constraint': 'Desfixéronse os movementos erróneos. A casa veciña é unha lúa e entre elas hai un =; que vai na casa que brilla?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Axudas e recompensas';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'En cada nivel tes de balde: pistas $hints, desfacer $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Cada $every niveis, ao resolvelos por primeira vez, gañas pistas +$hints e desfacer +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Cando se acaban os usos de balde e as fichas, as axudas custan po de estrelas: pista $hint, desfacer $undo, Sen erros $rewind. Tamén podes compralas antes na lapela Axudas da tenda.';
  }

  @override
  String get helperRuleCheck =>
      'Sen erros non comproba dúas veces o mesmo taboleiro; fai un movemento novo antes de volver usalo.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Resolver un nivel novo por primeira vez dá $reward de po de estrelas, e +$bonus máis sen pistas. Os desafíos dan $multiplier veces máis.';
  }

  @override
  String get statsTitle => 'Estatísticas';

  @override
  String get statSolved => 'Resoltos';

  @override
  String get statBest => 'Mellor tempo';

  @override
  String get statAverage => 'Media';

  @override
  String get statNoHints => 'Resoltos sen pistas';

  @override
  String get statLevel => 'Nivel actual';

  @override
  String get statTotal => 'Tempo total';

  @override
  String get statHintsUsed => 'Pistas usadas';

  @override
  String get statFewestMoves => 'Menos movementos';

  @override
  String get statAverageMoves => 'Movementos de media';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Novo récord!';

  @override
  String get record => 'Récord';

  @override
  String get statsEmpty =>
      'Aínda non resolviches ningún nivel. As túas estatísticas aparecerán aquí cando remates o primeiro.';

  @override
  String get rule1 =>
      'Pon unha estrela ou unha lúa en cada casa. Cada toque cámbiaa: baleira → estrela → lúa → baleira.';

  @override
  String get rule2 =>
      'Nunha fila ou columna pode haber como moito dous símbolos iguais seguidos.';

  @override
  String get rule3 => 'Cada fila e columna ten 3 estrelas e 3 lúas.';

  @override
  String get rule4 =>
      'As casas unidas por = deben ser iguais e as unidas por × distintas.';

  @override
  String get rule5 =>
      'Todos os crebacabezas se poden resolver só con lóxica, sen adiviñar. Se te atascas, Pista amósache o seguinte paso e por que.';

  @override
  String get hintThreeInARow =>
      'Non pode haber tres símbolos iguais seguidos. Cambia unha das casas marcadas.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Cada fila e columna debe ter 3 estrelas e 3 lúas. A $_temp0 marcada ten demasiados símbolos deste tipo.';
  }

  @override
  String get hintSameBroken =>
      'As casas unidas por = deben ter o mesmo símbolo.';

  @override
  String get hintDifferentBroken =>
      'As casas unidas por × deben ter símbolos distintos.';

  @override
  String get hintWrongCell =>
      'A casa marcada está mal. Agora non se rompe ningunha regra, pero con este símbolo o crebacabezas non ten solución. Borra a casa.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    return 'A casa marcada debe ser unha $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    return 'Hai dúas $_temp0 seguidas. Non pode haber tres $_temp1 seguidas, así que a casa marcada debe ser unha $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrela',
      'other': 'lúa',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    return 'Hai un só oco entre dúas $_temp0. Unha $_temp1 aí faría tres $_temp2 seguidas, así que a casa marcada debe ser unha $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    return 'O signo = indica que as dúas casas son iguais. A súa veciña é unha $_temp0, así que a casa marcada tamén debe ser unha $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrela',
      'other': 'lúa',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    return 'O signo × indica que as dúas casas son distintas. A súa veciña é unha $_temp0, así que a casa marcada debe ser unha $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrelas',
      'other': 'lúas',
    });
    return 'Esta $_temp0 xa ten 3 $_temp1. As casas restantes deben ser $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lúa',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Calquera forma de encher esta $_temp0 segundo as regras pon unha $_temp1 na casa marcada. Pensa xuntos os ocos e os signos da $_temp2.';
  }

  @override
  String get daily => 'Reto diario';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Reto diario · $difficulty';
  }

  @override
  String get continueDaily => 'Continuar o reto diario';

  @override
  String todaysRanking(int rank) {
    return 'Clasificación de hoxe · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Novo reto en $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Medio';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get dailyLabel => 'Diario';

  @override
  String get dailyStartBody =>
      'Só conta o primeiro intento. O reloxo detense mentres non estás no reto.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Axudas neste reto: Pista ×$hints, Desfacer ×$undos. Sen erros non está dispoñible.';
  }

  @override
  String get dailyStart => 'Comezar';

  @override
  String get dailyOfflineTitle => 'Sen internet';

  @override
  String get dailyOfflineBody =>
      'O reto diario precisa conexión a internet. Téntao de novo cando esteas en liña.';

  @override
  String get dailyNotReady =>
      'O reto de hoxe aínda non está listo. Téntao de novo un pouco máis tarde.';

  @override
  String get dailyClosed =>
      'O reto deste día pechou. O seguinte comeza ás 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Algo saíu mal. Téntao de novo un pouco máis tarde.';

  @override
  String get dailyHelperUsedUp => 'Xa gastaches esta axuda no reto de hoxe.';

  @override
  String get profileNameTitle => 'Nome de perfil';

  @override
  String profileNameBody(int min, int max) {
    return 'Os demais verán este nome na clasificación. De $min a $max letras ou números, cun só espazo entre palabras.';
  }

  @override
  String get profileNameHint => 'O teu nome';

  @override
  String get profileNameInvalid => 'Este nome non cumpre as regras.';

  @override
  String get save => 'Gardar';

  @override
  String get dailySending => 'Enviando o resultado…';

  @override
  String get dailySendFailed =>
      'Non se puido enviar o resultado. Enviarase cando esteas en liña.';

  @override
  String get retry => 'Tentar de novo';

  @override
  String dailyYourRank(int rank, int players) {
    return 'O teu posto: $rank de $players';
  }

  @override
  String get leaderboard => 'Clasificación';

  @override
  String get leaderboardToday => 'Hoxe';

  @override
  String get leaderboardYesterday => 'Onte';

  @override
  String get leaderboardNote => 'O día cambia ás 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Aínda ninguén o resolveu.';

  @override
  String get leaderboardNotPlayed => 'Non resolviches o reto deste día.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Premios para os 3 primeiros: $first / $second / $third de po de estrelas';
  }

  @override
  String get streakTitle => 'Racha diaria';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '$n día',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Conxelacións: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Resolve o reto diario cada día para que a túa racha medre. Unha conxelación salva un día perdido, pero non suma á racha. Cada $week días gañas +$bonus de po de estrelas.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Resolve $solves retos diarios máis para gañar unha conxelación.';
  }

  @override
  String get streakFreezeFull =>
      'Tes todas as conxelacións. Cando uses unha, comezará a acumularse outra.';

  @override
  String get prizeTitle => 'Parabéns!';

  @override
  String prizeBody(int rank, int dust) {
    return 'Quedaches #$rank no reto de onte! +$dust de po de estrelas';
  }

  @override
  String get freezeName => 'Conxelación de racha';

  @override
  String freezeInfo(int max) {
    return 'Mantén a túa racha diaria se saltas un día. Podes ter ata $max.';
  }

  @override
  String get freezeBuy => 'Mercar';

  @override
  String freezeConfirm(int price) {
    return 'Mercar 1 conxelación de racha por $price de po de estrelas?';
  }

  @override
  String get freezeBought => 'Conxelación de racha mercada.';

  @override
  String get profileName => 'Nome de perfil';

  @override
  String get change => 'Cambiar';

  @override
  String freezeFull(int max) {
    return 'Podes ter como máximo $max conxelacións.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Vincular';

  @override
  String get linkedGooglePlay => 'Vinculado';

  @override
  String get linkedGooglePlayDone =>
      'O teu perfil está vinculado a Google Play. Vincúlao tamén nun móbil novo e o teu nome, racha e progreso irán contigo.';

  @override
  String get linkedGooglePlaySwitched =>
      'Cambiouse ao perfil desta conta de Google Play.';

  @override
  String get linkFailed =>
      'Non se puido vincular con Google Play. Téntao de novo.';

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
  String get unlinkTitle => 'Desvincular Google Play?';

  @override
  String get unlinkBody =>
      'O teu progreso queda neste móbil; a partida na nube, o nome e a racha quedan na conta de Google Play. Para cambiar de conta, cambia primeiro a conta na app Play Games e despois toca de novo Vincular aquí.';

  @override
  String get unlink => 'Desvincular';

  @override
  String get unlinkDone => 'Google Play desvinculouse.';

  @override
  String get adFreeActive => 'Sen anuncios';

  @override
  String get redeemCode => 'Canxear un código';

  @override
  String get redeemCodeBody =>
      'Escribe o código que che deron. Cada código funciona unha vez por conta.';

  @override
  String get redeem => 'Canxear';

  @override
  String get codeInvalid => 'Este código non é válido. Revisa as letras.';

  @override
  String get codeAlreadyUsed => 'Xa usaches este código.';

  @override
  String get codeUsedUp => 'Este código xa se esgotou.';

  @override
  String get codeExpired => 'Este código caducou.';

  @override
  String get codeOffline =>
      'Para canxear un código precisas conexión a internet.';

  @override
  String get codeRedeemed => 'Código canxeado';

  @override
  String codeRewardDust(int dust) {
    return '+$dust de po de estrelas';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Anuncios eliminados';

  @override
  String codeRewardItem(String name) {
    return 'Novo: $name';
  }

  @override
  String get codeRewardNothingNew => 'Xa tes todo o que dá este código.';

  @override
  String get codeAdFreeLinkTip =>
      'Vincula Google Play (Axustes) e xogar sen anuncios irá contigo a un móbil novo.';

  @override
  String get shopDust => 'Po';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString de po de estrelas';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % máis';
  }

  @override
  String get removeAds => 'Quitar anuncios';

  @override
  String get removeAdsBody =>
      'Non máis anuncios entre niveis. Queda na túa conta de Google, tamén nun móbil novo.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return 'Engadíronse $dustString de po de estrelas.';
  }

  @override
  String get storePending =>
      'Pagamento pendente. Engadirase en canto se complete.';

  @override
  String get storeFailed => 'A compra non se completou. Téntao de novo.';

  @override
  String get storeUnavailable =>
      'As compras non están dispoñibles agora. Comproba que Google Play Store estea instalada e actualizada.';

  @override
  String get dailyReminder => 'Recordatorio diario';

  @override
  String get reminderTitle => 'Hai un novo reto diario';

  @override
  String get reminderBody => 'O reto de hoxe está agardando por ti.';

  @override
  String reminderBodyStreak(int count) {
    return 'Mantén a túa racha de $count días!';
  }

  @override
  String get reminderAskTitle => 'Avisámoste mañá?';

  @override
  String get reminderAskBody =>
      'Podemos enviarche unha notificación cando o seguinte reto diario estea listo. Podes desactivala en Axustes cando queiras.';

  @override
  String get reminderAskYes => 'Si, avísame';

  @override
  String get reminderAskNo => 'Agora non';

  @override
  String get reminderDenied =>
      'As notificacións están desactivadas para esta app. Podes permitilas nos axustes do móbil.';

  @override
  String get cloudSaveTitle => 'Partida na nube atopada';

  @override
  String get cloudSaveBody =>
      'Esta conta de Google Play ten outro progreso gardado. Cal queres conservar? O outro substituirase.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Nube: nivel $level · $dust de po de estrelas';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Este móbil: nivel $level · $dust de po de estrelas';
  }

  @override
  String get cloudSaveUseCloud => 'Nube';

  @override
  String get cloudSaveUsePhone => 'Este móbil';

  @override
  String cloudSaveRestored(int level) {
    return 'Partida na nube cargada: nivel $level.';
  }

  @override
  String get deleteAccount => 'Eliminar a miña conta';

  @override
  String get deleteAccountTitle => 'Eliminar a túa conta?';

  @override
  String get deleteAccountBody =>
      'Eliminaranse o teu nome de perfil, a racha, a partida na nube e as túas filas da clasificación. O progreso de niveis e o po de estrelas quedan neste móbil. Non se pode desfacer.';

  @override
  String get deleteAccountDone => 'Eliminouse a túa conta.';

  @override
  String get delete => 'Eliminar';

  @override
  String dailyServerError(String code) {
    return 'Algo saíu mal no servidor ($code). Téntao de novo un pouco máis tarde.';
  }
}
