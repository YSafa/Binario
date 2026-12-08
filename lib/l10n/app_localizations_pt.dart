// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get subtitle => 'Um quebra-cabeça lógico de estrelas e luas';

  @override
  String get play => 'Jogar';

  @override
  String get continueGame => 'Continuar';

  @override
  String get howToPlay => 'Como jogar';

  @override
  String get ok => 'OK';

  @override
  String get back => 'Voltar';

  @override
  String level(int n) {
    return 'Nível $n';
  }

  @override
  String playLevel(int n) {
    return 'Jogar · Nível $n';
  }

  @override
  String continueLevel(int n) {
    return 'Continuar · Nível $n';
  }

  @override
  String get levels => 'Níveis';

  @override
  String get levelNotSolved => 'Ainda não resolvido';

  @override
  String get levelNoRecord =>
      'Este nível ainda não tem recorde. Resolva-o de novo para ver um aqui.';

  @override
  String get recordTime => 'Melhor tempo';

  @override
  String get recordMoves => 'Menos jogadas';

  @override
  String get recordNoHints => 'Sem dicas';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get cancel => 'Cancelar';

  @override
  String get abandonTitle => 'Nível inacabado';

  @override
  String abandonBody(int unfinished, int next) {
    return 'O nível $unfinished está inacabado. Deixá-lo e abrir o nível $next? O progresso no nível inacabado será perdido.';
  }

  @override
  String get challenge => 'Desafio ✦';

  @override
  String get challengeBody =>
      'Este nível exige um pouco mais de raciocínio: talvez seja preciso olhar uma linha ou coluna inteira de uma vez.';

  @override
  String get time => 'Tempo';

  @override
  String get moves => 'Jogadas';

  @override
  String get levelLabel => 'Nível';

  @override
  String get hints => 'Dicas';

  @override
  String get winTitle => 'Quebra-cabeça resolvido';

  @override
  String get nextLevel => 'Próximo nível';

  @override
  String get mainMenu => 'Menu principal';

  @override
  String get hint => 'Dica';

  @override
  String get hintTitle => 'Dica';

  @override
  String get hintMistakeTitle => 'Há um erro';

  @override
  String get applyHint => 'Colocar';

  @override
  String get clearCell => 'Limpar';

  @override
  String get close => 'Fechar';

  @override
  String get undo => 'Desfazer';

  @override
  String get restart => 'Recomeçar';

  @override
  String get rewind => 'Sem erros';

  @override
  String get dust => 'Poeira estelar';

  @override
  String get token => 'Ficha';

  @override
  String get free => 'Grátis';

  @override
  String get shop => 'Loja';

  @override
  String get shopThemes => 'Temas';

  @override
  String get shopStars => 'Estrelas';

  @override
  String get shopMoons => 'Luas';

  @override
  String get shopColors => 'Cores';

  @override
  String get helpers => 'Ajudas';

  @override
  String helperName(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Dica',
      'undo': 'Desfazer',
      'other': 'Sem erros',
    });
    return '$_temp0';
  }

  @override
  String helperDescription(String helper) {
    String _temp0 = intl.Intl.selectLogic(helper, {
      'hint': 'Mostra o próximo passo e o porquê; se o tabuleiro tiver um erro, primeiro esse.',
      'undo': 'Desfaz a sua última jogada.',
      'other': 'Volta o tabuleiro à última vez em que estava todo certo e desfaz as jogadas seguintes.',
    });
    return '$_temp0';
  }

  @override
  String ownedCount(int n) {
    return 'Você tem: $n';
  }

  @override
  String get all => 'Tudo';

  @override
  String get confirmPurchase => 'Compra';

  @override
  String buyHelpers(int count, String name, int price) {
    return 'Comprar · $count × $name · $price poeira';
  }

  @override
  String confirmHelpers(int count, String name, int price) {
    return '$count × $name por $price de poeira estelar. Confirmar?';
  }

  @override
  String helpersBought(int count, String name) {
    return '$count × $name adicionadas.';
  }

  @override
  String get colorFor => 'Cor:';

  @override
  String get forStars => 'Estrelas';

  @override
  String get forMoons => 'Luas';

  @override
  String get usedOnStars => 'nas estrelas';

  @override
  String get usedOnMoons => 'nas luas';

  @override
  String usedOn(String where) {
    return 'Usada $where';
  }

  @override
  String colorTaken(String where) {
    String _temp0 = intl.Intl.selectLogic(where, {
      'moons': 'luas',
      'other': 'estrelas',
    });
    return 'Esta cor está sendo usada nas $_temp0. Estrelas e luas não podem ter a mesma cor.';
  }

  @override
  String get inventory => 'Inventário';

  @override
  String get inUse => 'Em uso';

  @override
  String get owned => 'Seu';

  @override
  String get use => 'Usar';

  @override
  String buyFor(int price) {
    return 'Comprar · $price de poeira estelar';
  }

  @override
  String get bought => 'Comprado e em uso.';

  @override
  String appearance(
    String theme,
    String star,
    String starColor,
    String moon,
    String moonColor,
  ) {
    return 'Visual: $theme · $star ($starColor) · $moon ($moonColor)';
  }

  @override
  String themeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'night': 'Noite',
      'sunset': 'Pôr do sol',
      'ocean': 'Oceano',
      'forest': 'Floresta',
      'lavender': 'Lavanda',
      'aurora': 'Aurora boreal',
      'desert': 'Deserto',
      'glacier': 'Geleira',
      'nebula': 'Galáxia',
      'coral': 'Recife',
      'midnight': 'Meia-noite',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String starName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'solar': 'Sol',
      'nova': 'Brilho',
      'polar': 'Polar',
      'vega': 'Vega',
      'halo': 'Auréola',
      'aurora': 'Alvorada',
      'comet': 'Cometa',
      'zenith': 'Zênite',
      'ember': 'Brasa',
      'astra': 'Astra',
      'lyra': 'Lira',
      'sirius': 'Sírius',
      'dawn': 'Amanhecer',
      'pulse': 'Pulso',
      'prism': 'Prisma',
      'cosmos': 'Cosmos',
      'flare': 'Chama',
      'arctic': 'Geada',
      'lotus': 'Lótus',
      'ion': 'Íon',
      'crown': 'Coroa',
      'echo': 'Eco',
      'orbit': 'Órbita',
      'radiant': 'Resplendor',
      'solstice': 'Solstício',
      'mirage': 'Miragem',
      'nebula': 'Nebulosa',
      'photon': 'Fóton',
      'celeste': 'Céu',
      'equinox': 'Equinócio',
      'lumen': 'Luz',
      'quasar': 'Quasar',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String moonName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'luna': 'Crescente',
      'dusk': 'Ocaso',
      'eclipse': 'Eclipse',
      'tide': 'Maré',
      'selene': 'Lua cheia',
      'noctis': 'Escuridão',
      'crescent': 'Cratera',
      'velvet': 'Veludo',
      'indigo': 'Azul-noite',
      'twilight': 'Entardecer',
      'dream': 'Sonho',
      'misty': 'Nebulosa',
      'opal': 'Opala',
      'bluehour': 'Hora azul',
      'iris': 'Íris',
      'astral': 'Estrelada',
      'rosemoon': 'Lua rosa',
      'coral': 'Coral',
      'blush': 'Rubor',
      'amethyst': 'Ametista',
      'lavender': 'Mármore',
      'marine': 'Mar',
      'lagoon': 'Enseada',
      'mint': 'Brisa',
      'jade': 'Jade',
      'pearl': 'Pérola',
      'frost': 'Orvalho gelado',
      'silver': 'Prata',
      'cloud': 'Algodão',
      'moonstone': 'Pedra da lua',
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
      'cb692f6': 'Roxo',
      'cfde047': 'Limão',
      'cfbbf24': 'Girassol',
      'cf59e0b': 'Âmbar',
      'cd97706': 'Mel',
      'cfdba74': 'Pêssego',
      'cfb923c': 'Tangerina',
      'cf97316': 'Laranja',
      'cff8a5b': 'Salmão',
      'cfb7185': 'Rosa',
      'cfda4af': 'Rosa-claro',
      'cf472b6': 'Rosa-choque',
      'cf0abfc': 'Orquídea',
      'ce879f9': 'Fúcsia',
      'cd8b4fe': 'Lilás',
      'cc084fc': 'Ametista',
      'ca78bfa': 'Violeta',
      'c8b5cf6': 'Uva',
      'ca5b4fc': 'Nuvem',
      'c818cf8': 'Pervinca',
      'c7c83fd': 'Íris',
      'c6366f1': 'Índigo',
      'c93c5fd': 'Azul-gelo',
      'c60a5fa': 'Azul-céu',
      'c38bdf8': 'Mar',
      'c0ea5e9': 'Safira',
      'c67e8f9': 'Água-marinha',
      'c22d3ee': 'Turquesa',
      'c5eead4': 'Verde-água',
      'c2dd4bf': 'Laguna',
      'c14b8a6': 'Verde-azulado',
      'c6ee7b7': 'Hortelã',
      'c86efac': 'Broto',
      'ca3e635': 'Lima',
      'cbef264': 'Pistache',
      'cd9f99d': 'Verde-chá',
      'other': '?',
    });
    return '$_temp0';
  }

  @override
  String get watchAdDouble => '2x poeira estelar · Ver anúncio';

  @override
  String dustAdOffer(int dust) {
    return 'Ver anúncio +$dust';
  }

  @override
  String dustEarned(int dust) {
    return 'Você ganhou +$dust de poeira estelar.';
  }

  @override
  String rewardDoubled(int dust) {
    return 'Recompensa dobrada: +$dust de poeira estelar.';
  }

  @override
  String get adUnavailable =>
      'Não foi possível carregar o anúncio agora. Tente de novo daqui a pouco.';

  @override
  String get privacyOptions => 'Opções de privacidade';

  @override
  String get notEnoughDust =>
      'Você não tem poeira estelar suficiente. Resolva níveis para ganhar mais.';

  @override
  String get noMistakes => 'Nenhum erro, seu tabuleiro está no caminho certo.';

  @override
  String get alreadyChecked =>
      'Você já verificou este tabuleiro. Faça uma nova jogada primeiro.';

  @override
  String dustBalance(int dust, int hintTokens, int undoTokens) {
    return '$dust de poeira estelar · Dicas: $hintTokens · Desfazer: $undoTokens';
  }

  @override
  String rewardTokens(int hints, int undos) {
    return 'Dicas +$hints, Desfazer +$undos';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get sfxVolume => 'Efeitos sonoros';

  @override
  String get darkTheme => 'Tema escuro';

  @override
  String get vibration => 'Vibração';

  @override
  String get language => 'Idioma';

  @override
  String get languageSoon => 'Em breve';

  @override
  String get backToMenu => 'Voltar ao menu principal';

  @override
  String versionLabel(String version) {
    return 'Celestial Grid · Versão $version';
  }

  @override
  String get tutorial => 'Tutorial';

  @override
  String get openTutorial => 'Abrir o tutorial';

  @override
  String get skip => 'Pular';

  @override
  String get start => 'Começar';

  @override
  String get tutorialWrong => 'Ainda não, toque mais uma vez.';

  @override
  String get tutorialWell => 'Ótimo!';

  @override
  String tutorialProgress(int step, int total) {
    return '$step / $total';
  }

  @override
  String tutorialTitle(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Toque para colocar',
      'pair': 'No máximo duas lado a lado',
      'lineFull': 'Metade estrelas, metade luas',
      'constraint': 'Os sinais = e ×',
      'other': 'Você está pronto!',
    });
    return '$_temp0';
  }

  @override
  String tutorialBody(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'tap': 'Cada toque numa casa a muda: vazia → estrela → lua. Coloque uma estrela na casa que brilha.',
      'pair': 'Numa linha ou coluna não pode haver três símbolos iguais lado a lado. Se travar, a Dica ajuda: toque no botão Dica abaixo.',
      'lineFull': 'Cada linha e coluna tem 3 estrelas e 3 luas. Uma quarta lua foi colocada nesta linha por engano. Desfazer desfaz a sua última jogada: toque no botão Desfazer.',
      'constraint': 'Casas ligadas por = são iguais, ligadas por × são diferentes. Suas duas últimas jogadas têm um erro. Sem erros volta o tabuleiro à última vez em que estava todo certo: toque no botão Sem erros.',
      'other': 'Todo quebra-cabeça se resolve só com lógica, sem chutar. Dica, Desfazer e Sem erros estão com você em todos os níveis. Divirta-se!',
    });
    return '$_temp0';
  }

  @override
  String tutorialAfterHelper(String lesson) {
    String _temp0 = intl.Intl.selectLogic(lesson, {
      'pair': 'A Dica mostra o próximo passo e o porquê: uma terceira lua não pode ficar ao lado das duas luas marcadas. Coloque uma estrela na casa que brilha.',
      'lineFull': 'A lua foi desfeita. A linha já tem 3 luas; o que vai na última casa?',
      'constraint': 'As jogadas erradas foram desfeitas. A casa vizinha é uma lua e há um = entre elas; o que vai na casa que brilha?',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get helpersAndRewards => 'Ajudas e recompensas';

  @override
  String helperRuleFree(int hints, int undos) {
    return 'Em cada nível você tem grátis: dicas $hints, desfazer $undos.';
  }

  @override
  String helperRuleMilestone(int every, int hints, int undos) {
    return 'A cada $every níveis, ao resolver pela primeira vez, você ganha dicas +$hints e desfazer +$undos.';
  }

  @override
  String helperRulePrices(int hint, int undo, int rewind) {
    return 'Quando acabam os usos grátis e as fichas, as ajudas custam poeira estelar: dica $hint, desfazer $undo, Sem erros $rewind. Também dá para comprar antes na aba Ajudas da loja.';
  }

  @override
  String get helperRuleCheck =>
      'Sem erros não verifica o mesmo tabuleiro duas vezes; faça uma nova jogada antes de usá-lo de novo.';

  @override
  String helperRuleRewards(int reward, int bonus, int multiplier) {
    return 'Resolver um nível novo pela primeira vez dá $reward de poeira estelar, e +$bonus a mais sem dicas. Desafios dão $multiplier vezes mais.';
  }

  @override
  String get statsTitle => 'Estatísticas';

  @override
  String get statSolved => 'Resolvidos';

  @override
  String get statBest => 'Melhor tempo';

  @override
  String get statAverage => 'Média';

  @override
  String get statNoHints => 'Resolvidos sem dicas';

  @override
  String get statLevel => 'Nível atual';

  @override
  String get statTotal => 'Tempo total';

  @override
  String get statHintsUsed => 'Dicas usadas';

  @override
  String get statFewestMoves => 'Menos jogadas';

  @override
  String get statAverageMoves => 'Jogadas em média';

  @override
  String valueWithLevel(String value, int level) {
    return '$value (N$level)';
  }

  @override
  String get newRecord => 'Novo recorde!';

  @override
  String get record => 'Recorde';

  @override
  String get statsEmpty =>
      'Nenhum nível resolvido ainda. Suas estatísticas vão aparecer aqui depois do primeiro nível.';

  @override
  String get rule1 =>
      'Coloque uma estrela ou uma lua em cada casa. Cada toque a muda: vazia → estrela → lua → vazia.';

  @override
  String get rule2 =>
      'Numa linha ou coluna pode haver no máximo dois símbolos iguais lado a lado.';

  @override
  String get rule3 => 'Cada linha e coluna tem 3 estrelas e 3 luas.';

  @override
  String get rule4 =>
      'Casas ligadas por = devem ser iguais, ligadas por × diferentes.';

  @override
  String get rule5 =>
      'Todo quebra-cabeça pode ser resolvido só com lógica, sem chutar. Se travar, a Dica mostra o próximo passo e o porquê.';

  @override
  String get hintThreeInARow =>
      'Não pode haver três símbolos iguais lado a lado. Mude uma das casas marcadas.';

  @override
  String hintTooManyInLine(String line) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'linha',
      'other': 'coluna',
    });
    return 'Cada linha e coluna deve ter 3 estrelas e 3 luas. A $_temp0 marcada tem símbolos demais deste tipo.';
  }

  @override
  String get hintSameBroken => 'Casas ligadas por = devem ter o mesmo símbolo.';

  @override
  String get hintDifferentBroken =>
      'Casas ligadas por × devem ter símbolos diferentes.';

  @override
  String get hintWrongCell =>
      'A casa marcada está errada. Nenhuma regra é quebrada agora, mas com este símbolo o quebra-cabeça não tem solução. Limpe a casa.';

  @override
  String hintReveal(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    return 'A casa marcada deve ser uma $_temp0.';
  }

  @override
  String hintPair(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'luas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'luas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    return 'Há duas $_temp0 lado a lado. Três $_temp1 seguidas não podem, então a casa marcada deve ser uma $_temp2.';
  }

  @override
  String hintSandwich(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'luas',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrela',
      'other': 'lua',
    });
    String _temp2 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'luas',
    });
    String _temp3 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    return 'Há um único espaço entre duas $_temp0. Uma $_temp1 ali faria três $_temp2 seguidas, então a casa marcada deve ser uma $_temp3.';
  }

  @override
  String hintConstraintSame(String symbol) {
    String _temp0 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    return 'O sinal = indica que as duas casas são iguais. A vizinha é uma $_temp0, então a casa marcada também deve ser uma $_temp1.';
  }

  @override
  String hintConstraintDifferent(String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(other, {
      'star': 'estrela',
      'other': 'lua',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    return 'O sinal × indica que as duas casas são diferentes. A vizinha é uma $_temp0, então a casa marcada deve ser uma $_temp1.';
  }

  @override
  String hintLineFull(String line, String symbol, String other) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'linha',
      'other': 'coluna',
    });
    String _temp1 = intl.Intl.selectLogic(other, {
      'star': 'estrelas',
      'other': 'luas',
    });
    String _temp2 = intl.Intl.selectLogic(symbol, {
      'star': 'estrelas',
      'other': 'luas',
    });
    return 'Esta $_temp0 já tem 3 $_temp1. As casas restantes devem ser $_temp2.';
  }

  @override
  String hintLineAnalysis(String line, String symbol) {
    String _temp0 = intl.Intl.selectLogic(line, {
      'row': 'linha',
      'other': 'coluna',
    });
    String _temp1 = intl.Intl.selectLogic(symbol, {
      'star': 'estrela',
      'other': 'lua',
    });
    String _temp2 = intl.Intl.selectLogic(line, {
      'row': 'linha',
      'other': 'coluna',
    });
    return 'Toda forma de preencher esta $_temp0 pelas regras coloca uma $_temp1 na casa marcada. Pense juntos nos espaços e sinais da $_temp2.';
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
