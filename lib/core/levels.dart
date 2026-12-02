/// The endless level sequence: level number -> seed, generator settings and
/// whether the level is a "hard level".
///
/// Everything here is deterministic, so level N is the same puzzle on every
/// device and after every app update (as long as core logic is unchanged).
///
/// Pure Dart: this file must never import Flutter.
library;

import 'generator.dart';
import 'logic_solver.dart';
import 'seeded_random.dart';

/// Fixed base seed of the level sequence. Changing it changes every level.
const int levelBaseSeed = 0x42494E41; // "BINA"

/// From this level on, every [hardLevelInterval]-th level is a hard level.
const int firstHardLevel = 10;

/// Hard levels repeat every this many levels.
const int hardLevelInterval = 5;

/// Everything needed to build one level.
class LevelInfo {
  const LevelInfo({
    required this.number,
    required this.seed,
    required this.config,
    required this.isHard,
  });

  /// 1-based level number.
  final int number;

  /// Seed passed to [generatePuzzle].
  final int seed;

  final GeneratorConfig config;

  /// Whether the UI should warn the player ("Hard level!").
  final bool isHard;
}

/// Describes level [number] (1-based) along the difficulty curve:
///
/// * levels 1-5: only pair, sandwich and mark deductions;
/// * levels 6-20: also "line already has three" deductions;
/// * later levels: any technique, including full line analysis;
/// * hard levels (10, 15, 20, ...): line analysis is always required and
///   more marks are placed, so the puzzle leans on them.
LevelInfo levelInfo(int number) {
  if (number < 1) throw RangeError.value(number, 'number', 'must be >= 1');
  final isHard =
      number >= firstHardLevel && number % hardLevelInterval == 0;
  final GeneratorConfig config;
  if (isHard) {
    config = const GeneratorConfig(
      minTechnique: Technique.lineAnalysis,
      maxTechnique: Technique.lineAnalysis,
      constraintCount: 10,
    );
  } else if (number <= 5) {
    config = const GeneratorConfig(maxTechnique: Technique.constraint);
  } else if (number <= 20) {
    config = const GeneratorConfig(maxTechnique: Technique.lineFull);
  } else {
    config = const GeneratorConfig();
  }
  return LevelInfo(
    number: number,
    seed: SeededRandom.deriveSeed(levelBaseSeed, number),
    config: config,
    isHard: isHard,
  );
}

/// Generates the puzzle of level [number].
GeneratedPuzzle generateLevel(int number) {
  final info = levelInfo(number);
  return generatePuzzle(info.seed, info.config);
}
