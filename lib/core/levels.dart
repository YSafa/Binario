/// The endless level sequence: level number -> seed, generator settings and
/// whether the level is a "challenge" level.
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

/// Everything needed to build one level.
class LevelInfo {
  const LevelInfo({
    required this.number,
    required this.seed,
    required this.config,
    required this.isChallenge,
  });

  /// 1-based level number.
  final int number;

  /// Seed passed to [generatePuzzle].
  final int seed;

  final GeneratorConfig config;

  /// Whether this is a challenge level (harder; marked in the UI).
  final bool isChallenge;
}

/// Whether level [number] is a challenge level: 25, 35, 45, then every 5th
/// level up to 100 (50, 55, ...), every 4th up to 200 and every 3rd after.
bool isChallengeLevel(int number) {
  if (number < 25) return false;
  if (number < 50) return number == 25 || number == 35 || number == 45;
  if (number <= 100) return number % 5 == 0;
  if (number <= 200) return (number - 100) % 4 == 0;
  return (number - 200) % 3 == 0;
}

/// Chance (percent) that a normal level may need full line analysis: none
/// up to level 50, then 10 % at level 51 rising half a point per level to
/// 50 %, so the game stays relaxed for a long time.
int lineAnalysisChance(int number) =>
    number <= 50 ? 0 : (10 + (number - 51) ~/ 2).clamp(10, 50);

/// Describes level [number] (1-based) along the difficulty curve:
///
/// * levels 1-3: about half the board is given, pairs and sandwiches only;
/// * levels 4-6: also `=` / `×` marks (all marks are kept as extra help);
/// * levels 7-10: also "line already has three"; still many givens;
/// * levels 11-15: at least 11 givens, to ease the step after level 10;
/// * levels 16-50: at least 9 givens, never whole-line analysis;
/// * levels 51+: at least 8 givens; whole-line analysis allowed with a
///   slowly growing chance (see [lineAnalysisChance]);
/// * challenge levels (see [isChallengeLevel]): whole-line analysis is
///   required, more marks are placed and the hardest of three candidates
///   is chosen.
LevelInfo levelInfo(int number) {
  if (number < 1) throw RangeError.value(number, 'number', 'must be >= 1');
  final seed = SeededRandom.deriveSeed(levelBaseSeed, number);
  final isChallenge = isChallengeLevel(number);
  final GeneratorConfig config;
  if (isChallenge) {
    config = const GeneratorConfig(
      minTechnique: Technique.lineAnalysis,
      maxTechnique: Technique.lineAnalysis,
      constraintCount: 10,
      candidates: 3,
    );
  } else if (number <= 3) {
    config = const GeneratorConfig(
      maxTechnique: Technique.sandwich,
      minGivens: 18,
      constraintCount: 2,
      pruneConstraints: false,
    );
  } else if (number <= 6) {
    config = const GeneratorConfig(
      maxTechnique: Technique.constraint,
      minGivens: 15,
      constraintCount: 4,
      pruneConstraints: false,
    );
  } else if (number <= 10) {
    config = const GeneratorConfig(
      maxTechnique: Technique.lineFull,
      minGivens: 12,
      constraintCount: 4,
      pruneConstraints: false,
    );
  } else if (number <= 15) {
    config = const GeneratorConfig(
      maxTechnique: Technique.lineFull,
      minGivens: 11,
    );
  } else if (number <= 50) {
    config = const GeneratorConfig(
      maxTechnique: Technique.lineFull,
      minGivens: 9,
    );
  } else {
    // A separate, reproducible draw decides whether this level may use the
    // hardest technique.
    final draw = SeededRandom(SeededRandom.deriveSeed(seed, 0xC0FFEE))
        .nextInt(100);
    config = draw < lineAnalysisChance(number)
        ? const GeneratorConfig(minGivens: 8)
        : const GeneratorConfig(maxTechnique: Technique.lineFull, minGivens: 8);
  }
  return LevelInfo(
    number: number,
    seed: seed,
    config: config,
    isChallenge: isChallenge,
  );
}

/// Generates the puzzle of level [number].
GeneratedPuzzle generateLevel(int number) {
  final info = levelInfo(number);
  return generatePuzzle(info.seed, info.config);
}
