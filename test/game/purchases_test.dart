import 'package:binario/game/ads.dart';
import 'package:binario/game/purchases.dart';
import 'package:binario/game/wallet.dart';
import 'package:binario/storage/game_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late FakePurchaseService store;
  late MemoryStorage storage;
  late ProviderContainer container;

  /// Lets the store's async work and stream events run.
  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Future<StoreController> start() async {
    container = ProviderContainer(
      overrides: [
        storageProvider.overrideWithValue(storage),
        purchaseServiceProvider.overrideWithValue(store),
      ],
    );
    addTearDown(container.dispose);
    container.read(storeProvider);
    await settle();
    await settle();
    return container.read(storeProvider.notifier);
  }

  int dust() => container.read(walletProvider).dust;

  setUp(() {
    store = FakePurchaseService();
    storage = MemoryStorage(wallet: const Wallet(dust: 100));
  });

  test('product ids and packs stay as entered in the Play Console', () {
    expect(
      [for (final i in StoreItem.values) i.productId],
      ['dust_500', 'dust_1500', 'dust_4000', 'dust_10000', 'remove_ads'],
    );
    expect(StoreItem.removeAds.consumable, isFalse);
    expect(StoreItem.dust4000.consumable, isTrue);
    expect(StoreItem.byProductId('dust_1500'), StoreItem.dust1500);
    expect(StoreItem.byProductId('nope'), isNull);
  });

  test('the store loads prices', () async {
    await start();
    final status = container.read(storeProvider);
    expect(status.loading, isFalse);
    expect(status.available, isTrue);
    expect(status.products[StoreItem.dust500]!.price, '₺29,99');
    expect(status.products, hasLength(5));
  });

  test('without a store nothing is offered', () async {
    store.available = false;
    await start();
    expect(container.read(storeProvider).available, isFalse);
    expect(
      await container.read(storeProvider.notifier).buy(StoreItem.dust500),
      isFalse,
    );
  });

  test('a dust pack is delivered, then consumed', () async {
    final controller = await start();
    final events = <StoreEvent>[];
    controller.events.listen(events.add);
    expect(await controller.buy(StoreItem.dust1500), isTrue);
    await settle();
    expect(dust(), 1600);
    expect(store.finished, ['FAKE.1']);
    expect(storage.loadDeliveredPurchases(), {'FAKE.1'});
    expect(events.single, isA<StoreDelivered>());
    expect(container.read(storeProvider).buying, isNull);
    await controller.buy(StoreItem.dust1500);
    await settle();
    expect(dust(), 3100, reason: 'packs can be bought again');
  });

  test('a purchase reported twice is delivered once', () async {
    await start();
    const purchase = StorePurchase(
      productId: 'dust_500',
      purchaseId: 'GPA.1',
      state: PurchaseState.purchased,
      needsFinish: true,
    );
    store.report([purchase]);
    await settle();
    // E.g. the app stopped before Play heard that it was consumed.
    store.report([
      const StorePurchase(
        productId: 'dust_500',
        purchaseId: 'GPA.1',
        state: PurchaseState.restored,
      ),
    ]);
    await settle();
    expect(dust(), 600);
    expect(store.finished, ['GPA.1', 'GPA.1'], reason: 'consumed again');
  });

  test('a pending payment is delivered when it goes through', () async {
    store.payInstantly = false;
    final controller = await start();
    final events = <StoreEvent>[];
    controller.events.listen(events.add);
    await controller.buy(StoreItem.dust500);
    await settle();
    expect(events.single, isA<StorePending>());
    expect(dust(), 100);
    store.complete(
      const StorePurchase(
        productId: 'dust_500',
        purchaseId: 'FAKE.1',
        state: PurchaseState.pending,
      ),
    );
    await settle();
    expect(dust(), 600);
  });

  test('remove ads is delivered and restored from the account', () async {
    final controller = await start();
    await controller.buy(StoreItem.removeAds);
    await settle();
    expect(container.read(adsProvider).adFree, isTrue);
    expect(
      await controller.buy(StoreItem.removeAds),
      isFalse,
      reason: 'not twice',
    );

    // A new phone: the store reports the earlier purchase at start.
    storage = MemoryStorage();
    store = FakePurchaseService()
      ..restorable.add(
        const StorePurchase(
          productId: 'remove_ads',
          purchaseId: 'GPA.9',
          state: PurchaseState.restored,
        ),
      );
    await start();
    expect(container.read(adsProvider).adFree, isTrue);
    expect(store.finished, isEmpty, reason: 'already acknowledged');
  });

  test('a failed or cancelled payment gives nothing', () async {
    final controller = await start();
    final events = <StoreEvent>[];
    controller.events.listen(events.add);
    store.report([
      const StorePurchase(productId: 'dust_500', state: PurchaseState.canceled),
      const StorePurchase(productId: 'dust_500', state: PurchaseState.error),
    ]);
    await settle();
    expect(dust(), 100);
    expect(events.single, isA<StoreFailed>());
  });
}
