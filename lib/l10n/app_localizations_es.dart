// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get subtitle => 'Un rompecabezas lógico de estrellas y lunas';

  @override
  String get play => 'Jugar';

  @override
  String get continueGame => 'Continuar';

  @override
  String get howToPlay => 'Cómo jugar';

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
    return 'Jugar · Nivel $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continuar · Nivel $n';
  }

  @override
  String get levels => 'Niveles';

  @override
  String get levelNotSolved => 'Aún sin resolver';

  @override
  String get levelNoRecord =>
      'Este nivel aún no tiene récord. Resuélvelo otra vez para verlo aquí.';

  @override
  String get recordTime => 'Mejor tiempo';

  @override
  String get recordMoves => 'Menos movimientos';

  @override
  String get recordNoHints => 'Sin pistas';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get cancel => 'Cancelar';

  @override
  String get abandonTitle => 'Nivel a medias';

  @override
  String abandonBody(int unfinished, int next) {
    return 'El nivel $unfinished está a medias. ¿Lo dejas y abres el nivel $next? Se perderá el progreso del nivel a medias.';
  }

  @override
  String get challenge => 'Desafío ✦';

  @override
  String get challengeBody =>
      'Este nivel requiere pensar un poco más: puede que tengas que mirar una fila o columna entera a la vez.';

  @override
  String get time => 'Tiempo';

  @override
  String get moves => 'Movimientos';

  @override
  String get levelLabel => 'Nivel';

  @override
  String get hints => 'Pistas';

  @override
  String get winTitle => 'Rompecabezas resuelto';

  @override
  String get nextLevel => 'Siguiente nivel';

  @override
  String get mainMenu => 'Menú principal';

  @override
  String get hint => 'Pista';

  @override
  String get hintTitle => 'Pista';

  @override
  String get hintMistakeTitle => 'Hay un error';

  @override
  String get applyHint => 'Colocar';

  @override
  String get clearCell => 'Borrar';

  @override
  String get close => 'Cerrar';

  @override
  String get undo => 'Deshacer';

  @override
  String get restart => 'Reiniciar';

  @override
  String get rewind => 'Sin errores';

  @override
  String get dust => 'Polvo estelar';

  @override
  String get token => 'Ficha';

  @override
  String get free => 'Gratis';

  @override
  String get shop => 'Tienda';

  @override
  String get shopThemes => 'Temas';

  @override
  String get shopStars => 'Estrellas';

  @override
  String get shopMoons => 'Lunas';

  @override
  String get shopColors => 'Colores';

  @override
  String get helpers => 'Ayudas';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Pista',
      'undo': 'Deshacer',
      'other': 'Sin errores',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Muestra el siguiente paso y por qué; si el tablero tiene un error, primero ese.',
      'undo': 'Deshace tu último movimiento.',
      'other': 'Devuelve el tablero a la última vez que estaba totalmente bien y deshace los movimientos posteriores.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Tienes: $n';
  }

  @override
  String get all => 'Todo';

  @override
  String get confirmPurchase => 'Compra';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Comprar · $count × $name · $price polvo';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name por $price de polvo estelar. ¿Confirmas?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name añadidas.';
  }

  @override
  String get colorFor => 'Color:';

  @override
  String get forStars => 'Estrellas';

  @override
  String get forMoons => 'Lunas';

  @override
  String get usedOnStars => 'en estrellas';

  @override
  String get usedOnMoons => 'en lunas';

  @override
  String usedOn(String where) {
    return 'Usado $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'lunas',
      'other': 'estrellas',
    });
    return 'Este color se usa en las $_temp0. Estrellas y lunas no pueden tener el mismo color.';
  }

  @override
  String get inventory => 'Inventario';

  @override
  String get inUse => 'En uso';

  @override
  String get owned => 'Tuyo';

  @override
  String get use => 'Usar';

  @override
  String buyFor(int price) {
    return 'Comprar · $price de polvo estelar';
  }

  @override
  String get bought => 'Comprado y en uso.';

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
      'night': 'Noche',
      'sunset': 'Atardecer',
      'ocean': 'Océano',
      'forest': 'Bosque',
      'lavender': 'Lavanda',
      'aurora': 'Aurora boreal',
      'desert': 'Desierto',
      'glacier': 'Glaciar',
      'nebula': 'Galaxia',
      'coral': 'Arrecife',
      'midnight': 'Medianoche',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Destello',
      'polar': 'Polar',
      'vega': 'Vega',
      'halo': 'Halo',
      'aurora': 'Alba',
      'comet': 'Cometa',
      'zenith': 'Cénit',
      'ember': 'Brasa',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sirio',
      'dawn': 'Amanecer',
      'pulse': 'Pulso',
      'prism': 'Prisma',
      'cosmos': 'Cosmos',
      'flare': 'Llama',
      'arctic': 'Escarcha',
      'lotus': 'Loto',
      'ion': 'Ion',
      'crown': 'Corona',
      'echo': 'Eco',
      'orbit': 'Órbita',
      'radiant': 'Resplandor',
      'solstice': 'Solsticio',
      'mirage': 'Espejismo',
      'nebula': 'Nebulosa',
      'photon': 'Fotón',
      'celeste': 'Cielo',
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
      'luna': 'Creciente',
      'dusk': 'Ocaso',
      'eclipse': 'Eclipse',
      'tide': 'Marea',
      'selene': 'Luna llena',
      'noctis': 'Oscuridad',
      'crescent': 'Cráter',
      'velvet': 'Terciopelo',
      'indigo': 'Azul noche',
      'twilight': 'Tarde',
      'dream': 'Sueño',
      'misty': 'Brumosa',
      'opal': 'Ópalo',
      'bluehour': 'Hora azul',
      'iris': 'Iris',
      'astral': 'Estrellada',
      'rosemoon': 'Luna rosa',
      'coral': 'Coral',
      'blush': 'Rubor',
      'amethyst': 'Amatista',
      'lavender': 'Mármol',
      'marine': 'Mar',
      'lagoon': 'Cala',
      'mint': 'Brisa',
      'jade': 'Jade',
      'pearl': 'Perla',
      'frost': 'Helada',
      'silver': 'Plata',
      'cloud': 'Algodón',
      'moonstone': 'Piedra lunar',
      'horizon': 'Horizonte',
      'aether': 'Éter',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String colorName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'cf2c94c': 'Oro',
      'cb692f6': 'Morado',
      'cfde047': 'Limón',
      'cfbbf24': 'Girasol',
      'cf59e0b': 'Ámbar',
      'cd97706': 'Miel',
      'cfdba74': 'Melocotón',
      'cfb923c': 'Mandarina',
      'cf97316': 'Naranja',
      'cff8a5b': 'Salmón',
      'cfb7185': 'Rosa',
      'cfda4af': 'Rosa empolvado',
      'cf472b6': 'Fucsia claro',
      'cf0abfc': 'Orquídea',
      'ce879f9': 'Fucsia',
      'cd8b4fe': 'Lila',
      'cc084fc': 'Amatista',
      'ca78bfa': 'Violeta',
      'c8b5cf6': 'Uva',
      'ca5b4fc': 'Nube',
      'c818cf8': 'Vincapervinca',
      'c7c83fd': 'Iris',
      'c6366f1': 'Índigo',
      'c93c5fd': 'Azul hielo',
      'c60a5fa': 'Azul cielo',
      'c38bdf8': 'Mar',
      'c0ea5e9': 'Zafiro',
      'c67e8f9': 'Aguamarina',
      'c22d3ee': 'Turquesa',
      'c5eead4': 'Verde agua',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Verde azulado',
      'c6ee7b7': 'Menta',
      'c86efac': 'Brote',
      'ca3e635': 'Lima',
      'cbef264': 'Pistacho',
      'cd9f99d': 'Verde té',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x polvo estelar · Ver anuncio';

  @override
  String dustAdOffer(int dust) {
    return 'Ver anuncio +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Has ganado +$dust de polvo estelar.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Recompensa duplicada: +$dust de polvo estelar.';
  }

  @override
  String get adUnavailable =>
      'No se ha podido cargar el anuncio. Inténtalo de nuevo en un rato.';

  @override
  String get privacyOptions => 'Opciones de privacidad';

  @override
  String get notEnoughDust =>
      'No tienes suficiente polvo estelar. Resuelve niveles para ganar más.';

  @override
  String get noMistakes => 'Sin errores, tu tablero va bien.';

  @override
  String get alreadyChecked =>
      'Ya has comprobado este tablero. Haz un movimiento nuevo primero.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust de polvo estelar · Pistas: $hintTokens · Deshacer: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Pistas +$hints, Deshacer +$undos';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get sfxVolume => 'Efectos de sonido';

  @override
  String get darkTheme => 'Tema oscuro';

  @override
  String get vibration => 'Vibración';

  @override
  String get language => 'Idioma';

  @override
  String get languageSoon => 'Próximamente';

  @override
  String get backToMenu => 'Volver al menú principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versión $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Abrir el tutorial';

  @override
  String get skip => 'Saltar';

  @override
  String get start => 'Empezar';

  @override
  String get tutorialWrong => 'Todavía no, toca una vez más.';

  @override
  String get tutorialWell => '¡Genial!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toca para colocar',
      'pair': 'Como mucho dos seguidas',
      'lineFull': 'Mitad estrellas, mitad lunas',
      'constraint': 'Los signos = y ×',
      'other': '¡Ya estás listo!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Cada toque en una casilla la cambia: vacía → estrella → luna. Pon una estrella en la casilla que brilla.',
      'pair': 'En una fila o columna no puede haber tres símbolos iguales seguidos. Si te atascas, Pista te ayuda: pulsa el botón Pista de abajo.',
      'lineFull': 'Cada fila y columna tiene 3 estrellas y 3 lunas. En esta fila se puso una cuarta luna por error. Deshacer deshace tu último movimiento: pulsa el botón Deshacer.',
      'constraint': 'Las casillas unidas por = son iguales y las unidas por × son distintas. Tus dos últimos movimientos tienen un error. Sin errores devuelve el tablero a la última vez que estaba totalmente bien: pulsa el botón Sin errores.',
      'other': 'Todos los rompecabezas se resuelven solo con lógica, sin adivinar. Pista, Deshacer y Sin errores te acompañan en cada nivel. ¡Que te diviertas!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'Pista muestra el siguiente paso y por qué: junto a las dos lunas marcadas no puede ir una tercera luna. Pon una estrella en la casilla que brilla.',
      'lineFull': 'Se deshizo la luna. La fila ya tiene 3 lunas; ¿qué va en la última casilla?',
      'constraint': 'Se deshicieron los movimientos erróneos. La casilla vecina es una luna y entre ellas hay un =; ¿qué va en la casilla que brilla?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ayudas y recompensas';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'En cada nivel tienes gratis: pistas $hints, deshacer $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'Cada $every niveles, al resolverlos por primera vez, ganas pistas +$hints y deshacer +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Cuando se acaban tus usos gratis y tus fichas, las ayudas cuestan polvo estelar: pista $hint, deshacer $undo, Sin errores $rewind de polvo. También puedes comprarlas antes en la pestaña Ayudas de la tienda.';
  }

  @override
  String get helperRuleCheck =>
      'Sin errores no comprueba dos veces el mismo tablero; haz un movimiento nuevo antes de volver a usarlo.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Resolver un nivel nuevo por primera vez da $reward de polvo estelar, y +$bonus más sin pistas. Los desafíos dan $multiplier veces más.';
  }

  @override
  String get statsTitle => 'Estadísticas';

  @override
  String get statSolved => 'Resueltos';

  @override
  String get statBest => 'Mejor tiempo';

  @override
  String get statAverage => 'Promedio';

  @override
  String get statNoHints => 'Resueltos sin pistas';

  @override
  String get statLevel => 'Nivel actual';

  @override
  String get statTotal => 'Tiempo total';

  @override
  String get statHintsUsed => 'Pistas usadas';

  @override
  String get statFewestMoves => 'Menos movimientos';

  @override
  String get statAverageMoves => 'Movimientos de media';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => '¡Nuevo récord!';

  @override
  String get record => 'Récord';

  @override
  String get statsEmpty =>
      'Aún no has resuelto ningún nivel. Tus estadísticas aparecerán aquí cuando termines el primero.';

  @override
  String get rule1 =>
      'Pon una estrella o una luna en cada casilla. Cada toque la cambia: vacía → estrella → luna → vacía.';

  @override
  String get rule2 =>
      'En una fila o columna puede haber como mucho dos símbolos iguales seguidos.';

  @override
  String get rule3 => 'Cada fila y columna tiene 3 estrellas y 3 lunas.';

  @override
  String get rule4 =>
      'Las casillas unidas por = deben ser iguales y las unidas por × distintas.';

  @override
  String get rule5 =>
      'Todos los rompecabezas se pueden resolver solo con lógica, sin adivinar. Si te atascas, Pista te muestra el siguiente paso y por qué.';

  @override
  String get hintThreeInARow =>
      'No puede haber tres símbolos iguales seguidos. Cambia una de las casillas marcadas.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Cada fila y columna debe tener 3 estrellas y 3 lunas. La $_temp0 marcada tiene demasiados de este símbolo.';
  }

  @override
  String get hintSameBroken =>
      'Las casillas unidas por = deben tener el mismo símbolo.';

  @override
  String get hintDifferentBroken =>
      'Las casillas unidas por × deben tener símbolos distintos.';

  @override
  String get hintWrongCell =>
      'La casilla marcada está mal. Ahora no se rompe ninguna regla, pero con este símbolo el rompecabezas no tiene solución. Borra la casilla.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    return 'La casilla marcada debe ser una $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    return 'Hay dos $_temp0 seguidas. No puede haber tres $_temp1 seguidas, así que la casilla marcada debe ser una $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrella',
      'other': 'luna',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    return 'Hay un solo hueco entre dos $_temp0. Una $_temp1 ahí haría tres $_temp2 seguidas, así que la casilla marcada debe ser una $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    return 'El signo = indica que las dos casillas son iguales. Su vecina es una $_temp0, así que la casilla marcada también debe ser una $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrella',
      'other': 'luna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    return 'El signo × indica que las dos casillas son distintas. Su vecina es una $_temp0, así que la casilla marcada debe ser una $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrellas',
      'other': 'lunas',
    });
    return 'Esta $_temp0 ya tiene 3 $_temp1. Las casillas restantes deben ser $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrella',
      'other': 'luna',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'fila',
      'other': 'columna',
    });
    return 'Cualquier forma de llenar esta $_temp0 según las reglas pone una $_temp1 en la casilla marcada. Piensa juntos los huecos y los signos de la $_temp2.';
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
