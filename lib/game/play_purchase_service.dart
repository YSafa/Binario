import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import 'purchases.dart';

/// The real [PurchaseService] on Android: Google Play Billing through the
/// `in_app_purchase` plugin.
///
/// Dust packs are bought without the plugin's auto-consume, which consumes
/// before the app has delivered; [finish] consumes them after delivery.
class PlayPurchaseService implements PurchaseService {
  PlayPurchaseService({InAppPurchase? iap})
    : _iap = iap ?? InAppPurchase.instance;

  final InAppPurchase _iap;

  @override
  Future<bool> isAvailable() => _iap.isAvailable();

  @override
  Stream<List<StorePurchase>> get purchases => _iap.purchaseStream.map(
    (list) => [
      for (final d in list)
        StorePurchase(
          productId: d.productID,
          purchaseId: d.purchaseID,
          state: switch (d.status) {
            PurchaseStatus.pending => PurchaseState.pending,
            PurchaseStatus.purchased => PurchaseState.purchased,
            PurchaseStatus.restored => PurchaseState.restored,
            PurchaseStatus.error => PurchaseState.error,
            PurchaseStatus.canceled => PurchaseState.canceled,
          },
          needsFinish: d.pendingCompletePurchase,
          raw: d,
        ),
    ],
  );

  @override
  Future<List<StoreProduct>> products(Iterable<StoreItem> items) async {
    final response = await _iap.queryProductDetails({
      for (final item in items) item.productId,
    });
    return [
      for (final details in response.productDetails)
        if (StoreItem.byProductId(details.id) case final item?)
          StoreProduct(item: item, price: details.price, raw: details),
    ];
  }

  @override
  Future<bool> buy(StoreProduct product) {
    final param = PurchaseParam(productDetails: product.raw! as ProductDetails);
    return product.item.consumable
        ? _iap.buyConsumable(purchaseParam: param, autoConsume: false)
        : _iap.buyNonConsumable(purchaseParam: param);
  }

  @override
  Future<void> finish(StorePurchase purchase) async {
    final details = purchase.raw;
    if (details is! PurchaseDetails) return;
    final item = StoreItem.byProductId(purchase.productId);
    final paid =
        purchase.state == PurchaseState.purchased ||
        purchase.state == PurchaseState.restored;
    if (paid && (item?.consumable ?? false)) {
      // Consuming also acknowledges the purchase.
      await _iap
          .getPlatformAddition<InAppPurchaseAndroidPlatformAddition>()
          .consumePurchase(details);
    } else if (details.pendingCompletePurchase) {
      await _iap.completePurchase(details);
    }
  }

  @override
  Future<void> restore() => _iap.restorePurchases();
}
