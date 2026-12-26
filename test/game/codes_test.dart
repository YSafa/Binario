import 'package:binario/game/ads.dart';
import 'package:binario/game/codes.dart';
import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/level_board.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DateTime now;
  late FakeDailyService service;
  late MemoryStorage storage;
  late FakeLevelBoardService board;
  late ProviderContainer container;

  setUp(() {
    now = DateTime.utc(2026, 12, 7, 12);
    service = FakeDailyService(clock: () => now);
    board = FakeLevelBoardService();
    storage = MemoryStorage(
      wallet: const Wallet(dust: 100, hintTokens: 1),
      cosmetics: const Cosmetics(owned: {'ocean'}),
    );
    container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(storage),
        dailyServiceProvider.overrideWithValue(service),
        levelBoardServiceProvider.overrideWithValue(board),
      ],
    );
    addTearDown(container.dispose);
  });

  CodeRedeemer redeemer() => container.read(codeRedeemerProvider);

  Future<CodeProblem?> problemOf(String input) async {
    try {
      await redeemer().redeem(input);
      return null;
    } on CodeException catch (e) {
      return e.problem;
    }
  }

  test('a code hands out everything it gives', () async {
    service.codes['GZFT2345'] = FakeCode(
      const CodeReward(
        dust: 500,
        hintTokens: 2,
        undoTokens: 3,
        rewindTokens: 1,
        adFree: true,
        items: ['ocean', 'forest', 'star.nova', 'no.such.item', 'night'],
      ),
    );
    final redeemed = await redeemer().redeem('gzft-2345');
    final wallet = container.read(walletProvider);
    expect(wallet.dust, 600);
    expect(wallet.hintTokens, 3);
    expect(wallet.undoTokens, 3);
    expect(wallet.rewindTokens, 1);
    expect(container.read(adsProvider).adFree, isTrue);
    expect(
      [for (final i in redeemed.newItems) i.id],
      ['forest', 'star.nova'],
      reason: 'owned, unknown and free items are skipped',
    );
    expect(container.read(cosmeticsProvider).owned, {
      'ocean',
      'forest',
      'star.nova',
    });
    expect(
      equippedItem(container.read(cosmeticsProvider), CosmeticSlot.theme).id,
      'night',
      reason: 'given items are not put in use',
    );
    expect(storage.loadWallet().dust, 600, reason: 'saved');
    expect(storage.loadAds().adFree, isTrue);
  });

  test('a code gives lost levels back, without inventing statistics', () async {
    service.codes['BACK2345'] = FakeCode(
      const CodeReward(solvedLevel: 177, dust: 2500),
    );
    final redeemed = await redeemer().redeem('BACK2345');
    expect(redeemed.restoredLevel, 178);
    expect(container.read(progressProvider).currentLevel, 178);
    expect(container.read(progressProvider).solvedCount, 0);
    expect(storage.loadProgress().currentLevel, 178, reason: 'saved');
    expect(container.read(walletProvider).dust, 2600);
    expect(board.submitted, [177]);
  });

  test('a level code never takes progress away', () async {
    container.read(progressProvider.notifier).restoreUpTo(200);
    service.codes['BACK2345'] = FakeCode(
      const CodeReward(solvedLevel: 177, dust: 10),
    );
    final redeemed = await redeemer().redeem('BACK2345');
    expect(redeemed.restoredLevel, isNull);
    expect(container.read(progressProvider).currentLevel, 201);
    expect(
      container.read(walletProvider).dust,
      110,
      reason: 'dust still given',
    );
    expect(board.submitted, isEmpty);
  });

  test('the level survives the trip through the server form', () {
    const reward = CodeReward(solvedLevel: 177);
    expect(reward.isEmpty, isFalse);
    expect(CodeReward.fromJson(reward.toJson()).solvedLevel, 177);
  });

  test('each account uses a code once', () async {
    service.codes['MANY2345'] = FakeCode(
      const CodeReward(dust: 50),
      maxUses: 10,
    );
    expect(await problemOf('MANY2345'), isNull);
    expect(await problemOf('MANY2345'), CodeProblem.alreadyUsed);
    expect(container.read(walletProvider).dust, 150);
  });

  test('typos, used-up, expired and offline codes are explained', () async {
    service.codes['FULL2345'] = FakeCode(const CodeReward(dust: 5))..uses = 1;
    service.codes['XPRD2345'] = FakeCode(
      const CodeReward(dust: 5),
      expiresAt: DateTime.utc(2026, 12, 1),
    );
    expect(await problemOf('ABC'), CodeProblem.invalid);
    expect(await problemOf('ABCD-0000'), CodeProblem.invalid);
    expect(await problemOf('NXNE2345'), CodeProblem.invalid);
    expect(await problemOf('FULL2345'), CodeProblem.usedUp);
    expect(await problemOf('XPRD2345'), CodeProblem.expired);
    service.offline = true;
    expect(await problemOf('TEST2345'), CodeProblem.offline);
    expect(container.read(walletProvider).dust, 100, reason: 'nothing given');
  });
}
