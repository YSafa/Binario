import 'package:binario/game/ads.dart';
import 'package:binario/game/cloud_save.dart';
import 'package:binario/game/cosmetics.dart';
import 'package:binario/game/daily_controller.dart';
import 'package:binario/game/daily_service.dart';
import 'package:binario/game/economy.dart';
import 'package:binario/game/game_controller.dart';
import 'package:binario/game/level_records.dart';
import 'package:binario/game/progress.dart';
import 'package:binario/game/settings.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakeDailyService service;
  late MemoryStorage storage;
  late ProviderContainer container;

  final now = DateTime.utc(2026, 12, 7, 10);

  /// A save from "another phone": further on, with other items.
  final otherPhone = CloudSave(
    progress: const Progress(currentLevel: 120, solvedCount: 130),
    levelRecords: {
      5: const LevelRecord(bestTime: Duration(seconds: 30), fewestMoves: 18),
    },
    wallet: const Wallet(dust: 900, hintTokens: 4),
    cosmetics: const Cosmetics(owned: {'theme.aurora'}, theme: 'theme.aurora'),
    tutorialDone: true,
  );

  /// Lets timers of [cloudSyncDelayProvider] (set to zero) and async calls
  /// finish.
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 5));

  Future<CloudSync> start({bool linked = false}) async {
    service.linked = linked;
    container = ProviderContainer(
      overrides: [
        clockProvider.overrideWithValue(() => now),
        storageProvider.overrideWithValue(storage),
        dailyServiceProvider.overrideWithValue(service),
        cloudSyncDelayProvider.overrideWithValue(Duration.zero),
      ],
    );
    addTearDown(container.dispose);
    final sync = container.read(cloudSyncProvider);
    await settle(); // the linked check at start
    return sync;
  }

  void solveLevel(int level) => container
      .read(progressProvider.notifier)
      .levelCompleted(level, time: const Duration(seconds: 50), moves: 20);

  setUp(() {
    service = FakeDailyService(clock: () => now, name: 'Tester');
    storage = MemoryStorage(
      progress: const Progress(currentLevel: 7, solvedCount: 6),
      wallet: const Wallet(dust: 200),
      settings: const AppSettings(tutorialDone: true),
    );
  });

  test('a save survives the trip to the server and back', () {
    final back = CloudSave.fromJson(otherPhone.toJson());
    expect(back.sameDataAs(otherPhone), isTrue);
    expect(back.level, 120);
    expect(back.levelRecords[5]!.fewestMoves, 18);
    expect(back.cosmetics.owned, {'theme.aurora'});
  });

  test('nothing is uploaded for a profile not linked to Google Play', () async {
    await start();
    solveLevel(7);
    await settle();
    expect(service.cloudSaves, 0);
  });

  test('changes of a linked profile become one upload', () async {
    await start(linked: true);
    solveLevel(7);
    container.read(walletProvider.notifier).add(const Reward(dust: 10));
    await settle();
    expect(service.cloudSaves, 1);
    expect(service.cloud!.level, 8);
    expect(service.cloud!.wallet.dust, 210);
  });

  test('an offline upload is tried again with the next change', () async {
    await start(linked: true);
    service.offline = true;
    solveLevel(7);
    await settle();
    expect(service.cloudSaves, 0);
    service.offline = false;
    container.read(walletProvider.notifier).add(const Reward(dust: 5));
    await settle();
    expect(service.cloudSaves, 1);
    expect(service.cloud!.level, 8);
  });

  test(
    'after linking without a cloud save the phone\'s data is uploaded',
    () async {
      final sync = await start();
      service.linked = true;
      expect(await sync.afterLink(), isNull);
      expect(service.cloud!.level, 7);
      solveLevel(7);
      await settle();
      expect(service.cloud!.level, 8, reason: 'later changes are uploaded too');
    },
  );

  test('after linking a different cloud save is offered', () async {
    final sync = await start();
    service
      ..linked = true
      ..cloud = otherPhone;
    final offered = await sync.afterLink();
    expect(offered?.level, 120);
    expect(service.cloudSaves, 0, reason: 'nothing overwritten before asking');
    expect(sync.phoneIsNew, isFalse);
  });

  test('a cloud save with the same data is not offered', () async {
    final sync = await start();
    service
      ..linked = true
      ..cloud = sync.collect();
    expect(await sync.afterLink(), isNull);
  });

  test('restoring replaces the data and drops the unfinished level', () async {
    storage = MemoryStorage(
      progress: const Progress(currentLevel: 7, solvedCount: 6),
      game: const SavedGame(level: 7, board: '......'),
      settings: const AppSettings(tutorialDone: false, sfxVolume: 20),
    );
    final sync = await start(linked: true);
    await sync.restore(otherPhone);
    await settle();
    expect(container.read(progressProvider).currentLevel, 120);
    expect(container.read(walletProvider).dust, 900);
    expect(container.read(walletProvider).hintTokens, 4);
    expect(container.read(levelRecordsProvider).keys, [5]);
    expect(container.read(cosmeticsProvider).theme, 'theme.aurora');
    expect(container.read(settingsProvider).tutorialDone, isTrue);
    expect(container.read(settingsProvider).sfxVolume, 20, reason: 'kept');
    expect(storage.loadGame(), isNull);
    expect(container.read(gameControllerProvider), isNull);
    expect(service.cloudSaves, 0, reason: 'restoring is not a change');
  });

  test('when the cloud save cannot be read nothing is uploaded', () async {
    final sync = await start();
    service
      ..linked = true
      ..offline = true;
    expect(await sync.afterLink(), isNull);
    service.offline = false;
    solveLevel(7);
    await settle();
    expect(service.cloudSaves, 0);
  });

  test('ad-free from the cloud stays, whichever progress is kept', () async {
    final sync = await start();
    service
      ..linked = true
      ..cloud = CloudSave.fromJson({...otherPhone.toJson(), 'adFree': true});
    final offered = await sync.afterLink();
    expect(offered, isNotNull);
    expect(container.read(adsProvider).adFree, isTrue);
    await settle();
    expect(service.cloudSaves, 0, reason: 'still nothing uploaded unasked');
    await sync.upload(); // the player keeps this phone's progress
    expect(service.cloud!.level, 7);
    expect(service.cloud!.adFree, isTrue);
  });

  test('ad-free is part of the cloud save', () async {
    await start(linked: true);
    container.read(adsProvider.notifier).setAdFree(true);
    await settle();
    expect(service.cloud!.adFree, isTrue);
  });

  test('a phone with no solved level counts as new', () async {
    storage = MemoryStorage();
    final sync = await start();
    expect(sync.phoneIsNew, isTrue);
  });

  test('a phone whose levels came from a code does not count as new', () async {
    storage = MemoryStorage();
    final sync = await start();
    container.read(progressProvider.notifier).restoreUpTo(177);
    expect(sync.phoneIsNew, isFalse);
  });
}
