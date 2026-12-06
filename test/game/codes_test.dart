import 'package:binario/game/ads.dart';
import 'package:binario/game/codes.dart';
import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late DateTime now;
  late FakeDailyService service;
  late MemoryStorage storage;
  late ProviderContainer container;

  setUp(() {
    now = DateTime.utc(2026, 12, 7, 12);
    service = FakeDailyService(clock: () => now);
    storage = MemoryStorage(
      wallet: const Wallet(dust: 100, hintTokens: 1),
      cosmetics: const Cosmetics(owned: {'ocean'}),
    );
    container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(storage),
        dailyServiceProvider.overrideWithValue(service),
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
