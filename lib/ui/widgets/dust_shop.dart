import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../game/ads.dart';
import '../../game/purchases.dart';
import '../l10n.dart';
import '../sound.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dust_counter.dart';
import 'glass.dart';

/// The shop's "Dust" tab: star dust packs and "remove ads" for real money
/// through Google Play, with the prices Play gives. Google Play shows its
/// own confirmation, so there is no extra dialog here.
class DustShop extends ConsumerStatefulWidget {
  const DustShop({super.key});

  @override
  ConsumerState<DustShop> createState() => _DustShopState();
}

class _DustShopState extends ConsumerState<DustShop> {
  StreamSubscription<StoreEvent>? _events;

  @override
  void initState() {
    super.initState();
    _events = ref.read(storeProvider.notifier).events.listen(_onEvent);
  }

  @override
  void dispose() {
    _events?.cancel();
    super.dispose();
  }

  void _onEvent(StoreEvent event) {
    if (!mounted) return;
    final s = context.s;
    final message = switch (event) {
      StoreDelivered(item: StoreItem.removeAds) => s.codeRewardAdFree,
      StoreDelivered(:final item) => s.dustBought(item.dust),
      StorePending() => s.storePending,
      StoreFailed() => s.storeFailed,
    };
    if (event is StoreDelivered) playSfx(ref, Sfx.win);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _buy(StoreItem item) {
    playSfx(ref, Sfx.click);
    ref.read(storeProvider.notifier).buy(item);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final store = ref.watch(storeProvider);
    final adFree = ref.watch(adsProvider.select((a) => a.adFree));
    if (store.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (!store.available) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            context.s.storeUnavailable,
            key: const ValueKey('store-unavailable'),
            textAlign: TextAlign.center,
            style: AppTheme.text(size: 14, color: c.textMuted),
          ),
        ),
      );
    }
    final packs = [
      for (final item in StoreItem.values)
        if (item.consumable && store.products[item] != null) item,
    ];
    final removeAds = store.products[StoreItem.removeAds];
    return ListView(
      key: const ValueKey('dust-shop'),
      children: [
        for (final item in packs) ...[
          _PackRow(
            item: item,
            price: store.products[item]!.price,
            busy: store.buying == item,
            onBuy: store.buying == null ? () => _buy(item) : null,
          ),
          const SizedBox(height: 10),
        ],
        if (removeAds != null)
          _RemoveAdsRow(
            price: removeAds.price,
            owned: adFree,
            busy: store.buying == StoreItem.removeAds,
            onBuy: store.buying == null && !adFree
                ? () => _buy(StoreItem.removeAds)
                : null,
          ),
      ],
    );
  }
}

/// A dust pack: amount, "X% more" tag and the price button.
class _PackRow extends StatelessWidget {
  const _PackRow({
    required this.item,
    required this.price,
    required this.busy,
    required this.onBuy,
  });

  final StoreItem item;
  final String price;
  final bool busy;
  final VoidCallback? onBuy;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          const DustIcon(size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.s.dustPack(item.dust),
                  style: AppTheme.text(
                    size: 16,
                    weight: 500,
                    color: c.textStrong,
                  ),
                ),
                if (item.bonusPercent > 0)
                  Text(
                    context.s.dustBonus(item.bonusPercent),
                    style: AppTheme.text(size: 12, color: c.emerald),
                  ),
              ],
            ),
          ),
          _PriceButton(
            key: ValueKey('store-buy-${item.productId}'),
            price: price,
            busy: busy,
            onPressed: onBuy,
          ),
        ],
      ),
    );
  }
}

/// "Remove ads": what it does, and the price, or a mark once bought.
class _RemoveAdsRow extends StatelessWidget {
  const _RemoveAdsRow({
    required this.price,
    required this.owned,
    required this.busy,
    required this.onBuy,
  });

  final String price;
  final bool owned;
  final bool busy;
  final VoidCallback? onBuy;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.block, size: 22, color: c.rose),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.s.removeAds,
                  style: AppTheme.text(
                    size: 16,
                    weight: 500,
                    color: c.textStrong,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  context.s.removeAdsBody,
                  style: AppTheme.text(size: 12, color: c.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (owned)
            Row(
              key: const ValueKey('store-ads-removed'),
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, size: 16, color: c.emerald),
                const SizedBox(width: 4),
                Text(
                  context.s.adFreeActive,
                  style: AppTheme.text(size: 13, color: c.emerald),
                ),
              ],
            )
          else
            _PriceButton(
              key: const ValueKey('store-buy-remove_ads'),
              price: price,
              busy: busy,
              onPressed: onBuy,
            ),
        ],
      ),
    );
  }
}

/// The price as a button; a small spinner while the payment window is open.
class _PriceButton extends StatelessWidget {
  const _PriceButton({
    super.key,
    required this.price,
    required this.busy,
    required this.onPressed,
  });

  final String price;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: c.cyan.withValues(alpha: 0.16),
        foregroundColor: c.cyan,
        disabledBackgroundColor: c.glassFill,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      child: busy
          ? const SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(price, style: AppTheme.monoText(size: 14, color: c.cyan)),
    );
  }
}
