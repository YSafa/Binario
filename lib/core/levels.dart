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

/// Chance (percent) that a normal level from 21 on may need full line
/// analysis: 15 % at level 21, one point more per level, capped at 85 %.
int lineAnalysisChance(int number) =>
    number <= 20 ? 0 : (15 + (number - 21)).clamp(15, 85);

/// Describes level [number] (1-based) along the difficulty curve:
///
/// * levels 1-5: only pair, sandwich and mark deductions;
/// * levels 6-20: also "line already has three" deductions;
/// * levels 21+: full line analysis is allowed with a chance that grows
///   from 15 % to 85 % (see [lineAnalysisChance]), so difficulty keeps
///   rising instead of jumping at level 21;
/// * hard levels (10, 15, 20, ...): line analysis is always required, more
///   marks are placed, and the hardest of several candidates is chosen.
LevelInfo levelInfo(int number) {
  if (number < 1) throw RangeError.value(number, 'number', 'must be >= 1');
  final seed = SeededRandom.deriveSeed(levelBaseSeed, number);
  final isHard = number >= firstHardLevel && number % hardLevelInterval == 0;
  final GeneratorConfig config;
  if (isHard) {
    config = const GeneratorConfig(
      minTechnique: Technique.lineAnalysis,
      maxTechnique: Technique.lineAnalysis,
      constraintCount: 10,
      candidates: 4,
    );
  } else if (number <= 5) {
    config = const GeneratorConfig(maxTechnique: Technique.constraint);
  } else if (number <= 20) {
    config = const GeneratorConfig(maxTechnique: Technique.lineFull);
  } else {
    // A separate, reproducible draw decides whether this level may use the
    // hardest technique.
    final draw = SeededRandom(
      SeededRandom.deriveSeed(seed, 0xC0FFEE),
    ).nextInt(100);
    config = draw < lineAnalysisChance(number)
        ? const GeneratorConfig()
        : const GeneratorConfig(maxTechnique: Technique.lineFull);
  }
  return LevelInfo(number: number, seed: seed, config: config, isHard: isHard);
}

/// Generates the puzzle of level [number].
GeneratedPuzzle generateLevel(int number) {
  final info = levelInfo(number);
  return generatePuzzle(info.seed, info.config);
}
