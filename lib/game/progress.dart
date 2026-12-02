import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The player's progress through the endless level sequence.
class Progress {
  const Progress({this.currentLevel = 1});

  /// The level the main menu offers next (highest unlocked level).
  final int currentLevel;
}

/// The player's progress; updated when a level is won.
final progressProvider =
    NotifierProvider<ProgressController, Progress>(ProgressController.new);

/// Keeps [Progress] up to date.
class ProgressController extends Notifier<Progress> {
  @override
  Progress build() => const Progress();

  /// Records that [level] was solved, unlocking the following level.
  void levelCompleted(int level) {
    if (level >= state.currentLevel) {
      state = Progress(currentLevel: level + 1);
    }
  }
}
