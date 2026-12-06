import 'package:binario/core/codes.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('RedeemCodes.normalize', () {
    test('ignores case, spaces and dashes', () {
      expect(RedeemCodes.normalize('abcd-efgh'), 'ABCDEFGH');
      expect(RedeemCodes.normalize(' AB CD EF GH '), 'ABCDEFGH');
      expect(RedeemCodes.normalize('K7MP-2Q9X'), 'K7MP2Q9X');
    });

    test('refuses the wrong length and look-alike characters', () {
      expect(RedeemCodes.normalize(''), isNull);
      expect(RedeemCodes.normalize('ABCD-EFG'), isNull);
      expect(RedeemCodes.normalize('ABCD-EFGHJ'), isNull);
      expect(RedeemCodes.normalize('ABCD-EFG0'), isNull, reason: 'zero');
      expect(RedeemCodes.normalize('ABCD-EFGO'), isNull, reason: 'letter O');
      expect(RedeemCodes.normalize('ABCD-EFG1'), isNull);
      expect(RedeemCodes.normalize('ABCD-EFGI'), isNull);
      expect(RedeemCodes.normalize('ABCD_EFGH'), isNull);
    });

    test('the alphabet has 32 distinct characters', () {
      expect(RedeemCodes.alphabet.split('').toSet(), hasLength(32));
    });
  });

  test('format puts a dash in the middle', () {
    expect(RedeemCodes.format('ABCDEFGH'), 'ABCD-EFGH');
  });

  group('CodeReward', () {
    test('reads the server form', () {
      final reward = CodeReward.fromJson({
        'dust': 500,
        'hintTokens': 3,
        'rewindTokens': 1,
        'adFree': true,
        'items': ['ocean', 'star.nova'],
      });
      expect(reward.dust, 500);
      expect(reward.hintTokens, 3);
      expect(reward.undoTokens, 0);
      expect(reward.rewindTokens, 1);
      expect(reward.adFree, isTrue);
      expect(reward.items, ['ocean', 'star.nova']);
      expect(reward.isEmpty, isFalse);
      expect(CodeReward.fromJson(reward.toJson()).toJson(), reward.toJson());
    });

    test('bad values count as nothing', () {
      final reward = CodeReward.fromJson({
        'dust': -50,
        'hintTokens': '3',
        'adFree': 'yes',
        'items': [7, 'ocean'],
      });
      expect(reward.dust, 0);
      expect(reward.hintTokens, 0);
      expect(reward.adFree, isFalse);
      expect(reward.items, ['ocean']);
      expect(const CodeReward().isEmpty, isTrue);
    });
  });
}
