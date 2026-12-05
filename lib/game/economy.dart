import '../storage/game_storage.dart';

/// The rules of the in-game currency ("yıldız tozu", star dust): what a
/// solve earns and what undo, hint and "Hatasız" cost. Kept in one place so
/// the numbers are easy to tune.
abstract final class Economy {
  /// Undos per level that cost nothing.
  static const freeUndosPerLevel = 10;

  /// Dust per undo once the free ones and the undo tokens are used up.
  static const undoPrice = 1;

  /// Hints per level that cost nothing.
  static const freeHintsPerLevel = 1;

  /// Dust per hint once the free one and the hint tokens are used up.
  static const hintPrice = 5;

  /// Dust per press of "Hatasız" (always paid, so its result is not free
  /// information about the board).
  static const rewindPrice = 5;

  /// Dust for solving a level for the first time.
  static const solveReward = 10;

  /// Extra dust when that first solve used no hint.
  static const noHintBonus = 5;

  /// Challenge levels multiply the solve reward by this.
  static const challengeMultiplier = 2;

  /// Every this many levels a first solve also gives tokens.
  static const milestoneEvery = 10;
  static const milestoneHintTokens = 1;
  static const milestoneUndoTokens = 2;

  /// Dust for solving the daily puzzle.
  static const dailySolveReward = 20;

  /// Extra dust when a daily solve completes a streak week.
  static const dailyWeekBonus = 25;

  /// Dust for the 1st, 2nd and 3rd place of a day's leaderboard.
  static const dailyPrizes = [75, 50, 25];

  /// Dust for one streak freeze in the shop.
  static const freezePrice = 150;

  /// Free helpers in a daily puzzle (the only ones allowed there).
  static const dailyFreeHints = 1;
  static const dailyFreeUndos = 10;

  /// What the first solve of [level] earns. Replays earn nothing, so an easy
  /// level cannot be farmed.
  static Reward rewardFor({
    required int level,
    required bool firstSolve,
    required bool challenge,
    required int hintsUsed,
  }) {
    if (!firstSolve) return Reward.none;
    final base = solveReward + (hintsUsed == 0 ? noHintBonus : 0);
    final milestone = level % milestoneEvery == 0;
    return Reward(
      dust: challenge ? base * challengeMultiplier : base,
      hintTokens: milestone ? milestoneHintTokens : 0,
      undoTokens: milestone ? milestoneUndoTokens : 0,
    );
  }

  /// How the next undo is paid, given [undosUsed] in this level.
  static Cost undoCost(int undosUsed, Wallet wallet) {
    if (undosUsed < freeUndosPerLevel) return Cost.free;
    if (wallet.undoTokens > 0) return Cost.token;
    return const Cost.dust(undoPrice);
  }

  /// How the next hint is paid, given [hintsUsed] in this level.
  static Cost hintCost(int hintsUsed, Wallet wallet) {
    if (hintsUsed < freeHintsPerLevel) return Cost.free;
    if (wallet.hintTokens > 0) return Cost.token;
    return const Cost.dust(hintPrice);
  }

  /// How the next "Hatasız" is paid: a Hatasız token, else dust (never
  /// free, so it does not tell for free whether the board is right).
  static Cost rewindCost(Wallet wallet) =>
      wallet.rewindTokens > 0 ? Cost.token : const Cost.dust(rewindPrice);

  /// How many of [helper] the shop sells for [dust].
  static int affordable(Helper helper, int dust) => dust ~/ helper.price;
}

/// The helpers ("Yardımcılar"): hint, undo and "Hatasız". The player gets
/// some free each level, wins tokens every tenth level, and can buy tokens
/// in the shop at the same price as paying for one use.
enum Helper {
  hint,
  undo,
  rewind;

  /// Dust for one use, and for one token in the shop.
  int get price => switch (this) {
    hint => Economy.hintPrice,
    undo => Economy.undoPrice,
    rewind => Economy.rewindPrice,
  };
}

/// What a solve earned: dust and tokens.
class Reward {
  const Reward({this.dust = 0, this.hintTokens = 0, this.undoTokens = 0});

  static const none = Reward();

  final int dust;
  final int hintTokens;
  final int undoTokens;

  bool get isEmpty => dust == 0 && hintTokens == 0 && undoTokens == 0;
}

/// How an action is paid for.
enum CostKind { free, token, dust }

/// The price of the next undo / hint / "Hatasız".
class Cost {
  const Cost._(this.kind, this.amount);

  /// Costs dust.
  const Cost.dust(int amount) : this._(CostKind.dust, amount);

  static const free = Cost._(CostKind.free, 0);

  /// Uses one token of the matching kind.
  static const token = Cost._(CostKind.token, 1);

  final CostKind kind;

  /// Dust to pay (for [CostKind.dust]) or tokens to use.
  final int amount;

  /// Whether [wallet] can pay this.
  bool affordableWith(Wallet wallet) =>
      kind != CostKind.dust || wallet.dust >= amount;
}
