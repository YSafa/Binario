import 'package:binario/core/seeded_random.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches the reference mulberry32 sequence', () {
    // Reference: JavaScript mulberry32(1)() == 0.6270739405881613.
    final r = SeededRandom(1);
    expect(r.nextUint32(), 2693262067);
    expect(r.nextUint32(), 11749833);
    expect(r.nextUint32(), 2265367787);
  });

  test('the same seed gives the same sequence', () {
    final a = SeededRandom(42), b = SeededRandom(42);
    for (var i = 0; i < 100; i++) {
      expect(a.nextUint32(), b.nextUint32());
    }
  });

  test('different seeds give different sequences', () {
    expect(SeededRandom(1).nextUint32(), isNot(SeededRandom(2).nextUint32()));
  });

  test('nextInt stays in range and rejects bad bounds', () {
    final r = SeededRandom(7);
    for (var i = 0; i < 1000; i++) {
      expect(r.nextInt(6), inInclusiveRange(0, 5));
    }
    expect(() => r.nextInt(0), throwsRangeError);
  });

  test('shuffle is a reproducible permutation', () {
    final a = SeededRandom(9).shuffle(List.generate(20, (i) => i));
    final b = SeededRandom(9).shuffle(List.generate(20, (i) => i));
    expect(a, b);
    expect(a.toSet(), Set.of(List.generate(20, (i) => i)));
  });

  test('deriveSeed is deterministic and depends on the salt', () {
    expect(SeededRandom.deriveSeed(5, 1), SeededRandom.deriveSeed(5, 1));
    expect(SeededRandom.deriveSeed(5, 1),
        isNot(SeededRandom.deriveSeed(5, 2)));
  });
}
