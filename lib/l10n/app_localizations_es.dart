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
  String get daily => 'Reto diario';

  @override
  String dailyWithDifficulty(String difficulty) {
    return 'Reto diario · $difficulty';
  }

  @override
  String get continueDaily => 'Seguir con el reto diario';

  @override
  String todaysRanking(int rank) {
    return 'Clasificación de hoy · #$rank';
  }

  @override
  String nextDailyIn(String time) {
    return 'Nuevo reto en $time';
  }

  @override
  String hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get difficultyEasy => 'Fácil';

  @override
  String get difficultyMedium => 'Media';

  @override
  String get difficultyHard => 'Difícil';

  @override
  String get dailyLabel => 'Diario';

  @override
  String get dailyStartBody =>
      'Solo cuenta tu primer intento. El reloj se para mientras no estás en el reto.';

  @override
  String dailyHelpers(int hints, int undos) {
    return 'Ayudas en este reto: Pista ×$hints, Deshacer ×$undos. Sin errores no está disponible.';
  }

  @override
  String get dailyStart => 'Empezar';

  @override
  String get dailyOfflineTitle => 'Sin internet';

  @override
  String get dailyOfflineBody =>
      'El reto diario necesita conexión a internet. Vuelve a intentarlo cuando estés en línea.';

  @override
  String get dailyNotReady =>
      'El reto de hoy aún no está listo. Vuelve a intentarlo un poco más tarde.';

  @override
  String get dailyClosed =>
      'El reto de este día está cerrado. El siguiente empieza a las 00:00 UTC.';

  @override
  String get dailyFailed =>
      'Algo ha salido mal. Vuelve a intentarlo un poco más tarde.';

  @override
  String get dailyHelperUsedUp =>
      'Ya has gastado esta ayuda en el reto de hoy.';

  @override
  String get profileNameTitle => 'Nombre de perfil';

  @override
  String profileNameBody(int min, int max) {
    return 'Los demás verán este nombre en la clasificación. De $min a $max letras o números, con un solo espacio entre palabras.';
  }

  @override
  String get profileNameHint => 'Tu nombre';

  @override
  String get profileNameInvalid => 'Este nombre no cumple las reglas.';

  @override
  String get save => 'Guardar';

  @override
  String get dailySending => 'Enviando tu resultado…';

  @override
  String get dailySendFailed =>
      'No se pudo enviar tu resultado. Se enviará cuando estés en línea.';

  @override
  String get retry => 'Reintentar';

  @override
  String dailyYourRank(int rank, int players) {
    return 'Tu puesto: $rank de $players';
  }

  @override
  String get leaderboard => 'Clasificación';

  @override
  String get leaderboardToday => 'Hoy';

  @override
  String get leaderboardYesterday => 'Ayer';

  @override
  String get leaderboardNote => 'El día cambia a las 00:00 UTC';

  @override
  String get leaderboardEmpty => 'Nadie lo ha resuelto todavía.';

  @override
  String get leaderboardNotPlayed => 'No resolviste el reto de este día.';

  @override
  String leaderboardPrizes(int first, int second, int third) {
    return 'Premios para los 3 primeros: $first / $second / $third de polvo estelar';
  }

  @override
  String get streakTitle => 'Racha diaria';

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String streakFreezes(int have, int max) {
    return 'Congelaciones: $have / $max';
  }

  @override
  String streakRules(int week, int bonus) {
    return 'Resuelve el reto diario cada día para que tu racha crezca. Una congelación salva un día perdido, pero no suma a la racha. Cada $week días ganas +$bonus de polvo estelar.';
  }

  @override
  String streakFreezeRefill(int solves) {
    return 'Resuelve $solves retos diarios más para ganar una congelación.';
  }

  @override
  String get streakFreezeFull =>
      'Tienes todas las congelaciones. Cuando uses una, empezará a acumularse otra.';

  @override
  String get prizeTitle => '¡Enhorabuena!';

  @override
  String prizeBody(int rank, int dust) {
    return '¡Quedaste #$rank en el reto de ayer! +$dust de polvo estelar';
  }

  @override
  String get freezeName => 'Congelación de racha';

  @override
  String freezeInfo(int max) {
    return 'Mantiene tu racha diaria si te saltas un día. Puedes tener hasta $max.';
  }

  @override
  String get freezeBuy => 'Comprar';

  @override
  String freezeConfirm(int price) {
    return '¿Comprar 1 congelación de racha por $price de polvo estelar?';
  }

  @override
  String get freezeBought => 'Congelación de racha comprada.';

  @override
  String get profileName => 'Nombre de perfil';

  @override
  String get change => 'Cambiar';

  @override
  String freezeFull(int max) {
    return 'Puedes tener como máximo $max congelaciones.';
  }

  @override
  String get googlePlay => 'Google Play';

  @override
  String get linkGooglePlay => 'Vincular';

  @override
  String get linkedGooglePlay => 'Vinculado';

  @override
  String get linkedGooglePlayDone =>
      'Tu perfil está vinculado a Google Play. Vincúlalo también en un móvil nuevo y tu nombre, tu racha y tu progreso irán contigo.';

  @override
  String get linkedGooglePlaySwitched =>
      'Cambiado al perfil de esta cuenta de Google Play.';

  @override
  String get linkFailed =>
      'No se pudo vincular con Google Play. Inténtalo de nuevo.';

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
  String get unlinkTitle => '¿Desvincular Google Play?';

  @override
  String get unlinkBody =>
      'Tu progreso se queda en este móvil; tu guardado en la nube, tu nombre y tu racha se quedan en la cuenta de Google Play. Para cambiar de cuenta, cambia primero la cuenta en la app Play Games y luego vuelve a tocar Vincular aquí.';

  @override
  String get unlink => 'Desvincular';

  @override
  String get unlinkDone => 'Google Play está desvinculado.';

  @override
  String get adFreeActive => 'Sin anuncios';

  @override
  String get redeemCode => 'Canjear un código';

  @override
  String get redeemCodeBody =>
      'Escribe el código que te dieron. Cada código funciona una vez por cuenta.';

  @override
  String get redeem => 'Canjear';

  @override
  String get codeInvalid => 'Este código no es válido. Revisa las letras.';

  @override
  String get codeAlreadyUsed => 'Ya usaste este código.';

  @override
  String get codeUsedUp => 'Este código ya se ha agotado.';

  @override
  String get codeExpired => 'Este código ha caducado.';

  @override
  String get codeOffline =>
      'Para canjear un código necesitas conexión a internet.';

  @override
  String get codeRedeemed => 'Código canjeado';

  @override
  String codeRewardDust(int dust) {
    return '+$dust de polvo estelar';
  }

  @override
  String codeRewardTokens(int count, String name) {
    return '+$count × $name';
  }

  @override
  String get codeRewardAdFree => 'Anuncios eliminados';

  @override
  String codeRewardItem(String name) {
    return 'Nuevo: $name';
  }

  @override
  String get codeRewardNothingNew => 'Ya tienes todo lo que da este código.';

  @override
  String get codeAdFreeLinkTip =>
      'Vincula Google Play (Ajustes) y jugar sin anuncios irá contigo a un móvil nuevo.';

  @override
  String get shopDust => 'Polvo';

  @override
  String dustPack(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString de polvo estelar';
  }

  @override
  String dustBonus(int percent) {
    return '$percent % más';
  }

  @override
  String get removeAds => 'Quitar anuncios';

  @override
  String get removeAdsBody =>
      'No más anuncios entre niveles. Se queda en tu cuenta de Google, también en un móvil nuevo.';

  @override
  String dustBought(int dust) {
    final intl.NumberFormat dustNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String dustString = dustNumberFormat.format(dust);

    return '$dustString de polvo estelar añadido.';
  }

  @override
  String get storePending =>
      'Pago pendiente. Se añadirá en cuanto se complete.';

  @override
  String get storeFailed => 'La compra no se completó. Inténtalo de nuevo.';

  @override
  String get storeUnavailable =>
      'Las compras no están disponibles ahora. Comprueba que Google Play Store esté instalada y actualizada.';

  @override
  String get dailyReminder => 'Recordatorio diario';

  @override
  String get reminderTitle => 'Hay un nuevo reto diario';

  @override
  String get reminderBody => 'El reto de hoy te está esperando.';

  @override
  String reminderBodyStreak(int count) {
    return '¡Mantén tu racha de $count días!';
  }

  @override
  String get reminderAskTitle => '¿Te avisamos mañana?';

  @override
  String get reminderAskBody =>
      'Podemos enviarte una notificación cuando el próximo reto diario esté listo. Puedes desactivarla en Ajustes cuando quieras.';

  @override
  String get reminderAskYes => 'Sí, avísame';

  @override
  String get reminderAskNo => 'Ahora no';

  @override
  String get reminderDenied =>
      'Las notificaciones de esta app están desactivadas. Puedes permitirlas en los ajustes del móvil.';

  @override
  String get cloudSaveTitle => 'Guardado en la nube encontrado';

  @override
  String get cloudSaveBody =>
      'Esta cuenta de Google Play tiene otro progreso guardado. ¿Cuál quieres conservar? El otro se reemplazará.';

  @override
  String cloudSaveCloud(int level, int dust) {
    return 'Nube: nivel $level · $dust de polvo estelar';
  }

  @override
  String cloudSavePhone(int level, int dust) {
    return 'Este móvil: nivel $level · $dust de polvo estelar';
  }

  @override
  String get cloudSaveUseCloud => 'Nube';

  @override
  String get cloudSaveUsePhone => 'Este móvil';

  @override
  String cloudSaveRestored(int level) {
    return 'Guardado en la nube cargado: nivel $level.';
  }

  @override
  String get deleteAccount => 'Eliminar mi cuenta';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountBody =>
      'Se eliminarán tu nombre de perfil, tu racha, tu guardado en la nube y tus filas de la clasificación. Tu progreso de niveles y tu polvo estelar se quedan en este móvil. No se puede deshacer.';

  @override
  String get deleteAccountDone => 'Tu cuenta se ha eliminado.';

  @override
  String get delete => 'Eliminar';

  @override
  String dailyServerError(String code) {
    return 'Algo ha salido mal en el servidor ($code). Vuelve a intentarlo un poco más tarde.';
  }
}
