import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../storage/game_storage.dart';
import 'ads.dart';
import 'economy.dart';
import 'wallet.dart';

/// What the shop sells for real money through Google Play. Product ids are
/// entered in the Play Console with the same names: never rename them.
enum StoreItem {
  dust500('dust_500', dust: 500),
  dust1500('dust_1500', dust: 1500, bonusPercent: 10),
  dust4000('dust_4000', dust: 4000, bonusPercent: 20),
  dust10000('dust_10000', dust: 10000, bonusPercent: 30),
  removeAds('remove_ads');

  const StoreItem(this.productId, {this.dust = 0, this.bonusPercent = 0});

  /// The product id in the Play Console.
  final String productId;

  /// Star dust it gives (0 for [removeAds]).
  final int dust;

  /// How much more dust per price than the smallest pack, shown as a tag.
  final int bonusPercent;

  /// Dust packs can be bought again and again (Play "consumes" them);
  /// removing ads is bought once and stays with the Google account.
  bool get consumable => this != removeAds;

  static StoreItem? byProductId(String id) {
    for (final item in values) {
      if (item.productId == id) return item;
    }
    return null;
  }
}

/// A product as the store knows it: its price in the player's currency.
class StoreProduct {
  const StoreProduct({required this.item, required this.price, this.raw});

  final StoreItem item;

  /// The price as Play formats it (e.g. "₺29,99").
  final String price;

  /// The store's own object, for [PurchaseService.buy].
  final Object? raw;
}

/// Where a purchase stands.
enum PurchaseState {
  /// Waiting for the payment (e.g. paid in cash at a shop later).
  pending,

  /// Paid: deliver it, then [PurchaseService.finish] it.
  purchased,

  /// Found again by [PurchaseService.restore] (earlier purchase).
  restored,

  /// Failed.
  error,

  /// The player closed the payment window.
  canceled,
}

/// One purchase update from the store.
class StorePurchase {
  const StorePurchase({
    required this.productId,
    required this.state,
    this.purchaseId,
    this.needsFinish = false,
    this.raw,
  });

  final String productId;
  final PurchaseState state;

  /// The order id; unique per purchase (also per bought dust pack).
  final String? purchaseId;

  /// Whether the store waits for [PurchaseService.finish].
  final bool needsFinish;

  /// The store's own object, for [PurchaseService.finish].
  final Object? raw;
}

/// Talks to the store (Google Play on Android; [FakePurchaseService] on
/// Windows and in tests).
abstract interface class PurchaseService {
  /// Whether the store can be used on this device.
  Future<bool> isAvailable();

  /// Purchase updates: new purchases, pending ones that went through and,
  /// after [restore], earlier ones.
  Stream<List<StorePurchase>> get purchases;

  /// The products of [items] with their prices; missing ones are left out.
  Future<List<StoreProduct>> products(Iterable<StoreItem> items);

  /// Opens the store's payment window. The result comes on [purchases].
  /// Returns whether the window could be opened.
  Future<bool> buy(StoreProduct product);

  /// Tells the store the purchase was delivered: a dust pack is consumed
  /// (so it can be bought again), removing ads is acknowledged.
  Future<void> finish(StorePurchase purchase);

  /// Asks the store for earlier purchases; they come on [purchases].
  Future<void> restore();
}

/// The store used by the app; `main` puts the Google Play one on Android.
final purchaseServiceProvider = Provider<PurchaseService>(
  (ref) => FakePurchaseService(),
);

/// A store that "sells" at once, for Windows (development) and tests.
class FakePurchaseService implements PurchaseService {
  FakePurchaseService({this.available = true, this.payInstantly = true});

  bool available;

  /// Whether [buy] pays at once (else it stays pending until [complete]).
  bool payInstantly;

  /// Earlier purchases [restore] reports (e.g. remove_ads on another phone).
  final restorable = <StorePurchase>[];

  /// Purchases finished with [finish], by id.
  final finished = <String>[];

  final _controller = StreamController<List<StorePurchase>>.broadcast();
  int _orders = 0;

  static const _prices = {
    StoreItem.dust500: '₺29,99',
    StoreItem.dust1500: '₺79,99',
    StoreItem.dust4000: '₺179,99',
    StoreItem.dust10000: '₺379,99',
    StoreItem.removeAds: '₺99,99',
  };

  @override
  Future<bool> isAvailable() async => available;

  @override
  Stream<List<StorePurchase>> get purchases => _controller.stream;

  @override
  Future<List<StoreProduct>> products(Iterable<StoreItem> items) async => [
    if (available)
      for (final item in items) StoreProduct(item: item, price: _prices[item]!),
  ];

  @override
  Future<bool> buy(StoreProduct product) async {
    if (!available) return false;
    final purchase = StorePurchase(
      productId: product.item.productId,
      purchaseId: 'FAKE.${++_orders}',
      state: payInstantly ? PurchaseState.purchased : PurchaseState.pending,
      needsFinish: payInstantly,
    );
    _controller.add([purchase]);
    return true;
  }

  /// Lets a pending fake purchase go through.
  void complete(StorePurchase pending) => _controller.add([
    StorePurchase(
      productId: pending.productId,
      purchaseId: pending.purchaseId,
      state: PurchaseState.purchased,
      needsFinish: true,
    ),
  ]);

  /// Sends [purchases] as if the store reported them (tests).
  void report(List<StorePurchase> purchases) => _controller.add(purchases);

  @override
  Future<void> finish(StorePurchase purchase) async {
    if (purchase.purchaseId != null) finished.add(purchase.purchaseId!);
  }

  @override
  Future<void> restore() async {
    if (restorable.isNotEmpty) _controller.add(List.of(restorable));
  }
}

/// What the shop's dust tab shows.
class StoreStatus {
  const StoreStatus({
    this.available = false,
    this.loading = true,
    this.products = const {},
    this.buying,
  });

  /// Whether the store works here (Play present, products found).
  final bool available;

  /// Still asking the store for products.
  final bool loading;

  final Map<StoreItem, StoreProduct> products;

  /// The item whose payment window is open.
  final StoreItem? buying;

  StoreStatus copyWith({
    bool? available,
    bool? loading,
    Map<StoreItem, StoreProduct>? products,
    StoreItem? buying,
    bool clearBuying = false,
  }) => StoreStatus(
    available: available ?? this.available,
    loading: loading ?? this.loading,
    products: products ?? this.products,
    buying: clearBuying ? null : (buying ?? this.buying),
  );
}

/// Something the shop should tell the player about a purchase.
sealed class StoreEvent {
  const StoreEvent();
}

/// [item] was delivered (dust added or ads removed).
class StoreDelivered extends StoreEvent {
  const StoreDelivered(this.item);
  final StoreItem item;
}

/// [item] waits for the payment; it is delivered once paid.
class StorePending extends StoreEvent {
  const StorePending(this.item);
  final StoreItem item;
}

/// The purchase of [item] failed.
class StoreFailed extends StoreEvent {
  const StoreFailed(this.item);
  final StoreItem? item;
}

/// The store: prices, buying and delivering. Created by the app's root
/// widget, so purchases that finished while the app was closed (or pending
/// ones that went through) are delivered at start; it also restores
/// "remove ads" from the Google account.
///
/// Delivery comes before telling the store ([PurchaseService.finish]): if
/// the app stops in between, the store reports the purchase again and the
/// delivered ids (saved as `purchases.v1`) keep it from counting twice.
final storeProvider = NotifierProvider<StoreController, StoreStatus>(
  StoreController.new,
);

class StoreController extends Notifier<StoreStatus> {
  StreamSubscription<List<StorePurchase>>? _subscription;
  final _events = StreamController<StoreEvent>.broadcast();

  PurchaseService get _service => ref.read(purchaseServiceProvider);

  /// Messages for the shop screen.
  Stream<StoreEvent> get events => _events.stream;

  @override
  StoreStatus build() {
    _subscription = _service.purchases.listen(_onPurchases);
    ref.onDispose(() => _subscription?.cancel());
    unawaited(_load());
    return const StoreStatus();
  }

  Future<void> _load() async {
    try {
      if (!await _service.isAvailable()) {
        state = state.copyWith(available: false, loading: false);
        return;
      }
      final products = await _service.products(StoreItem.values);
      state = state.copyWith(
        available: products.isNotEmpty,
        loading: false,
        products: {for (final p in products) p.item: p},
      );
      await _service.restore();
    } on Object {
      state = state.copyWith(available: false, loading: false);
    }
  }

  /// Opens the payment window for [item]. Returns whether it opened.
  Future<bool> buy(StoreItem item) async {
    final product = state.products[item];
    if (product == null || state.buying != null) return false;
    if (item == StoreItem.removeAds && ref.read(adsProvider).adFree) {
      return false;
    }
    state = state.copyWith(buying: item);
    try {
      final opened = await _service.buy(product);
      if (!opened) state = state.copyWith(clearBuying: true);
      return opened;
    } on Object {
      state = state.copyWith(clearBuying: true);
      _events.add(StoreFailed(item));
      return false;
    }
  }

  Future<void> _onPurchases(List<StorePurchase> purchases) async {
    for (final purchase in purchases) {
      final item = StoreItem.byProductId(purchase.productId);
      if (item == state.buying) state = state.copyWith(clearBuying: true);
      switch (purchase.state) {
        case PurchaseState.pending:
          if (item != null) _events.add(StorePending(item));
        case PurchaseState.canceled:
          break;
        case PurchaseState.error:
          _events.add(StoreFailed(item));
        case PurchaseState.purchased:
        case PurchaseState.restored:
          if (item != null && _deliver(item, purchase)) {
            _events.add(StoreDelivered(item));
          }
      }
      // A dust pack is always consumed once delivered, so it can be
      // bought again; anything else only when the store waits for it.
      final paid =
          purchase.state == PurchaseState.purchased ||
          purchase.state == PurchaseState.restored;
      if (purchase.needsFinish || (paid && (item?.consumable ?? false))) {
        try {
          await _service.finish(purchase);
        } on Object {
          // Reported again next time, and not delivered twice.
        }
      }
    }
  }

  /// Gives what [purchase] bought, once. Returns whether anything new was
  /// given (a restored "remove ads" on an ad-free phone is not new).
  bool _deliver(StoreItem item, StorePurchase purchase) {
    if (item == StoreItem.removeAds) {
      if (ref.read(adsProvider).adFree) return false;
      ref.read(adsProvider.notifier).setAdFree(true);
      return true;
    }
    final id = purchase.purchaseId;
    if (id == null) return false;
    final storage = ref.read(storageProvider);
    final delivered = storage.loadDeliveredPurchases();
    if (delivered.contains(id)) return false;
    // Dust first: if the app stops in between, the player gets it twice
    // rather than not at all.
    ref.read(walletProvider.notifier).add(Reward(dust: item.dust));
    storage.saveDeliveredPurchases({...delivered, id});
    return true;
  }
}
