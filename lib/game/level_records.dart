import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';

export '../storage/game_storage.dart' show LevelRecord;

/// The player's best result in every level, by level number.
final levelRecordsProvider =
    NotifierProvider<LevelRecordsController, Map<int, LevelRecord>>(
      LevelRecordsController.new,
    );

/// Keeps the per-level records up to date and persisted.
class LevelRecordsController extends Notifier<Map<int, LevelRecord>> {
  @override
  Map<int, LevelRecord> build() => ref.read(storageProvider).loadLevelRecords();

  /// Merges a solve of [level] into its record (the first solve creates it)
  /// and saves the records.
  void recordSolve(
    int level, {
    required Duration time,
    required int moves,
    required int hints,
  }) {
    final old = state[level];
    final record =
        old?.improvedBy(time: time, moves: moves, hints: hints) ??
        LevelRecord(
          bestTime: time,
          fewestMoves: moves,
          solvedWithoutHints: hints == 0,
        );
    state = {...state, level: record};
    ref.read(storageProvider).saveLevelRecords(state);
  }
}
