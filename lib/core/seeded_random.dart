/// A small, fully specified pseudo-random number generator.
///
/// `dart:math`'s `Random(seed)` does not promise the same sequence across SDK
/// versions or platforms, but level N must always produce the same puzzle.
/// This class implements mulberry32 using only 32-bit safe arithmetic, so its
/// output is identical everywhere and forever.
///
/// Pure Dart: this file must never import Flutter.
library;

/// Deterministic random source (mulberry32) seeded with a 32-bit integer.
class SeededRandom {
  /// Creates a generator. Only the low 32 bits of [seed] are used.
  SeededRandom(int seed) : _state = seed & _mask32;

  static const int _mask32 = 0xFFFFFFFF;

  int _state;

  /// The next value in `[0, 2^32)`.
  int nextUint32() {
    _state = (_state + 0x6D2B79F5) & _mask32;
    var t = _state;
    t = _imul(t ^ (t >>> 15), t | 1);
    t ^= (t + _imul(t ^ (t >>> 7), t | 61)) & _mask32;
    return (t ^ (t >>> 14)) & _mask32;
  }

  /// A value in `[0, max)`. [max] must be in `(0, 2^32]`.
  ///
  /// Uses a plain modulo; the bias is negligible for the small ranges a
  /// 6x6 puzzle needs.
  int nextInt(int max) {
    if (max <= 0 || max > _mask32 + 1) {
      throw RangeError.range(max, 1, _mask32 + 1, 'max');
    }
    return nextUint32() % max;
  }

  /// A fair coin flip.
  bool nextBool() => nextUint32() & 1 == 1;

  /// Shuffles [list] in place (Fisher-Yates) and returns it.
  List<T> shuffle<T>(List<T> list) {
    for (var i = list.length - 1; i > 0; i--) {
      final j = nextInt(i + 1);
      final tmp = list[i];
      list[i] = list[j];
      list[j] = tmp;
    }
    return list;
  }

  /// Derives a new, well-mixed 32-bit seed from [seed] and [salt], e.g. to get
  /// a fresh but reproducible seed for retry number [salt].
  static int deriveSeed(int seed, int salt) =>
      SeededRandom(seed ^ _imul(salt + 1, 0x9E3779B9)).nextUint32();

  /// 32-bit integer multiplication (like JavaScript's `Math.imul`), split into
  /// 16-bit halves so no intermediate value exceeds 2^53.
  static int _imul(int a, int b) {
    a &= _mask32;
    b &= _mask32;
    final al = a & 0xFFFF, ah = a >>> 16;
    final bl = b & 0xFFFF, bh = b >>> 16;
    final high = ((ah * bl + al * bh) & 0xFFFF) * 0x10000;
    return (al * bl + high) & _mask32;
  }
}
