import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';

export '../storage/game_storage.dart' show Progress;

/// The player's progress and statistics, loaded from and saved to storage.
final progressProvider = NotifierProvider<ProgressController, Progress>(
  ProgressController.new,
);

/// Keeps [Progress] up to date and persisted.
class ProgressController extends Notifier<Progress> {
  @override
  Progress build() => ref.read(storageProvider).loadProgress();

  /// Records that [level] was solved in [time] with [moves] moves using
  /// [hints] hints, and unlocks the following level.
  void levelCompleted(
    int level, {
    Duration time = Duration.zero,
    int hints = 0,
    int? moves,
  }) {
    final p = state;
    final best = p.bestTime;
    final record =
        moves != null && (p.fewestMoves == null || moves < p.fewestMoves!);
    state = Progress(
      currentLevel: level >= p.currentLevel ? level + 1 : p.currentLevel,
      solvedCount: p.solvedCount + 1,
      totalTime: p.totalTime + time,
      bestTime: best == null || time < best ? time : best,
      bestTimeLevel: best == null || time < best ? level : p.bestTimeLevel,
      hintsUsed: p.hintsUsed + hints,
      solvedWithoutHints: p.solvedWithoutHints + (hints == 0 ? 1 : 0),
      fewestMoves: record ? moves : p.fewestMoves,
      fewestMovesLevel: record ? level : p.fewestMovesLevel,
      totalMoves: p.totalMoves + (moves ?? 0),
      movesRecorded: p.movesRecorded + (moves == null ? 0 : 1),
    );
    ref.read(storageProvider).saveProgress(state);
  }

  /// Unlocks the level after [level] as if all levels up to it were solved
  /// (a redeem code that gives lost progress back). Returns whether that was
  /// further than the player already is; otherwise nothing changes. The
  /// statistics stay as they are: these solves were not made here.
  bool restoreUpTo(int level) {
    if (level < state.currentLevel) return false;
    state = Progress.fromJson({...state.toJson(), 'currentLevel': level + 1});
    ref.read(storageProvider).saveProgress(state);
    return true;
  }
}
