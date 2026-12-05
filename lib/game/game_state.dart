import '../core/daily.dart';
import '../core/generator.dart';
import '../core/model.dart';
import '../core/rules.dart';
import 'economy.dart';
import 'hints.dart';

const Object _keep = Object();

/// Immutable snapshot of one level being played.
///
/// The [GameController] replaces it on every change; widgets rebuild from it.
class GameState {
  GameState({
    required this.level,
    required this.isChallenge,
    required this.generated,
    required this.board,
    this.history = const [],
    this.hint,
    this.hintsUsed = 0,
    this.moves = 0,
    this.undosUsed = 0,
    this.reward = Reward.none,
    this.rewardDoubled = false,
    this.checkedBoard,
    this.lastMove,
    this.newMoveRecord = false,
    this.newTimeRecord = false,
    this.elapsedBefore = Duration.zero,
    this.runningSince,
    this.day,
  });

  /// 1-based level number.
  final int level;

  /// Whether this is a challenge level ("Meydan okuma").
  final bool isChallenge;

  /// The generated level: puzzle, solution and difficulty.
  final GeneratedPuzzle generated;

  /// The player's current board.
  final Board board;

  /// Earlier boards, oldest first; the last one is restored by undo.
  final List<Board> history;

  /// The hint currently shown, if any.
  final Hint? hint;

  /// How many hints were requested in this level.
  final int hintsUsed;

  /// Moves made in this level. Consecutive taps on one cell are one move, an
  /// applied hint is one move, undo takes one back and restart resets it.
  final int moves;

  /// Undos pressed in this level; the first ones are free.
  final int undosUsed;

  /// What the winning move earned (dust and tokens); empty for replays and
  /// before the win.
  final Reward reward;

  /// Whether the player watched an ad on the win screen to double the
  /// dust of [reward] (which then already holds the doubled amount).
  final bool rewardDoubled;

  /// The board "Hatasız" last checked (or rewound to). Pressing it again
  /// on the same board is refused for free: nothing new to check.
  final Board? checkedBoard;

  /// The cell the latest tap changed, so a further tap on it continues the
  /// same move. Not saved, and cleared by any other change.
  final CellPosition? lastMove;

  /// Set on the winning state when [moves] beats the fewest moves of an
  /// earlier solve of this level.
  final bool newMoveRecord;

  /// Set on the winning state when the solve time beats an earlier solve of
  /// this level.
  final bool newTimeRecord;

  /// Play time accumulated before the clock was last started.
  final Duration elapsedBefore;

  /// When the clock was last started; `null` while paused or after a win.
  final DateTime? runningSince;

  /// The day of a daily puzzle; `null` for a numbered level (for a daily
  /// [level] is 0).
  final DailyDay? day;

  /// Whether this is a daily puzzle rather than a numbered level.
  bool get isDaily => day != null;

  Puzzle get puzzle => generated.puzzle;

  /// Total play time as of [now].
  Duration elapsedAt(DateTime now) => runningSince == null
      ? elapsedBefore
      : elapsedBefore + now.difference(runningSince!);

  bool get canUndo => history.isNotEmpty && !isWon;

  /// Whether every filled cell of [b] matches the solution (empty cells are
  /// fine). The initial board always is.
  bool isCorrectSoFar(Board b) => b.positions.every(
    (p) => b[p] == CellSymbol.empty || b[p] == generated.solution[p],
  );

  /// Whether the current board has a filled cell that differs from the
  /// solution, so going back to the last correct board makes sense.
  late final bool hasWrongCells = !isWon && !isCorrectSoFar(board);

  /// Every rule the current board breaks (shown live on the board).
  late final List<Violation> violations = findViolations(puzzle, board);

  /// Every cell involved in at least one broken rule.
  late final Set<CellPosition> errorCells = {
    for (final v in violations) ...v.cells,
  };

  /// Whether the board is a complete, correct solution.
  late final bool isWon = isSolved(puzzle, board);

  /// Returns a copy with the given fields replaced. The hint is kept unless
  /// [hint] is given or [clearHint] is true. Pass `runningSince: null` to
  /// stop the clock.
  GameState copyWith({
    Board? board,
    List<Board>? history,
    Hint? hint,
    bool clearHint = false,
    int? hintsUsed,
    int? moves,
    int? undosUsed,
    Reward? reward,
    bool? rewardDoubled,
    Board? checkedBoard,
    CellPosition? lastMove,
    bool? newMoveRecord,
    bool? newTimeRecord,
    Duration? elapsedBefore,
    Object? runningSince = _keep,
  }) => GameState(
    level: level,
    isChallenge: isChallenge,
    generated: generated,
    board: board ?? this.board,
    history: history ?? this.history,
    hint: clearHint ? null : (hint ?? this.hint),
    hintsUsed: hintsUsed ?? this.hintsUsed,
    moves: moves ?? this.moves,
    undosUsed: undosUsed ?? this.undosUsed,
    reward: reward ?? this.reward,
    rewardDoubled: rewardDoubled ?? this.rewardDoubled,
    checkedBoard: checkedBoard ?? this.checkedBoard,
    lastMove: lastMove,
    newMoveRecord: newMoveRecord ?? this.newMoveRecord,
    newTimeRecord: newTimeRecord ?? this.newTimeRecord,
    elapsedBefore: elapsedBefore ?? this.elapsedBefore,
    runningSince: identical(runningSince, _keep)
        ? this.runningSince
        : runningSince as DateTime?,
    day: day,
  );
}

/// The symbol a tap moves a cell to: empty -> star -> moon -> empty.
CellSymbol nextSymbolOnTap(CellSymbol current) => switch (current) {
  CellSymbol.empty => CellSymbol.star,
  CellSymbol.star => CellSymbol.moon,
  CellSymbol.moon => CellSymbol.empty,
};

/// The symbol a right click moves a cell to: empty -> moon -> star -> empty.
CellSymbol previousSymbolOnTap(CellSymbol current) => switch (current) {
  CellSymbol.empty => CellSymbol.moon,
  CellSymbol.moon => CellSymbol.star,
  CellSymbol.star => CellSymbol.empty,
};
