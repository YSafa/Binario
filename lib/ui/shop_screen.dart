import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/cosmetics.dart';
import '../game/settings.dart';
import '../game/wallet.dart';
import 'sound.dart';
import 'strings.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'theme/cosmetic_themes.dart';
import 'widgets/dust_counter.dart';
import 'widgets/glass.dart';
import 'widgets/symbol_view.dart';

/// The shop's tabs: one per item kind, plus the inventory of owned items.
enum _Tab { themes, stars, moons, inventory }

/// The cosmetics shop: colour themes, star styles and moon styles bought
/// with star dust, and an inventory to switch between owned ones.
///
/// Tapping an item previews it on the small board at the top (combined with
/// the items in use); the button at the bottom buys it, or puts an owned
/// item in use.
class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key});

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  _Tab _tab = _Tab.themes;

  /// The item being previewed, or `null` to show the items in use.
  CosmeticItem? _selected;

  void _openTab(_Tab tab) {
    playSfx(ref, Sfx.click);
    setState(() {
      _tab = tab;
      _selected = null;
    });
  }

  void _select(CosmeticItem item) {
    playSfx(ref, Sfx.click);
    setState(() => _selected = item);
  }

  void _say(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _buy(CosmeticItem item) {
    playSfx(ref, Sfx.click);
    final result = ref.read(cosmeticsProvider.notifier).buy(item.id);
    switch (result) {
      case PurchaseResult.bought:
        playSfx(ref, Sfx.win);
        _say(Strings.bought);
      case PurchaseResult.notEnoughDust:
        _say(Strings.notEnoughDust);
      case PurchaseResult.alreadyOwned || PurchaseResult.unknownItem:
        break;
    }
  }

  void _use(CosmeticItem item) {
    playSfx(ref, Sfx.click);
    ref.read(cosmeticsProvider.notifier).equip(item.id);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final cosmetics = ref.watch(cosmeticsProvider);
    final wallet = ref.watch(walletProvider);
    final dark = ref.watch(settingsProvider.select((s) => s.darkMode));
    final selected = _selected;

    // What the preview shows: the selected item over the items in use.
    String shown(CosmeticKind kind) => selected?.kind == kind
        ? selected!.id
        : equippedItem(cosmetics, kind).id;

    final items = switch (_tab) {
      _Tab.themes => CosmeticCatalog.ofKind(CosmeticKind.theme),
      _Tab.stars => CosmeticCatalog.ofKind(CosmeticKind.star),
      _Tab.moons => CosmeticCatalog.ofKind(CosmeticKind.moon),
      _Tab.inventory => [
        for (final i in CosmeticCatalog.items)
          if (ownsItem(cosmetics, i)) i,
      ],
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        key: const ValueKey('shop-back'),
                        tooltip: Strings.back,
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: Icon(Icons.chevron_left, color: c.textMuted),
                      ),
                      Expanded(
                        child: Text(
                          Strings.upper(Strings.shop),
                          textAlign: TextAlign.center,
                          style: AppTheme.text(
                            size: 18,
                            weight: 300,
                            spacing: 0.15,
                            color: c.textStrong,
                          ),
                        ),
                      ),
                      const DustCounter(),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ItemTheme(
                    dark: dark,
                    theme: shown(CosmeticKind.theme),
                    star: shown(CosmeticKind.star),
                    moon: shown(CosmeticKind.moon),
                    child: const _PreviewBoard(),
                  ),
                  const SizedBox(height: 14),
                  _Tabs(current: _tab, onTap: _openTab),
                  const SizedBox(height: 12),
                  Expanded(
                    child: GridView.builder(
                      key: const ValueKey('shop-grid'),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisExtent: 122,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                          ),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return _ItemTile(
                          item: item,
                          dark: dark,
                          owned: ownsItem(cosmetics, item),
                          inUse: equippedItem(cosmetics, item.kind) == item,
                          selected: selected == item,
                          // The inventory switches items at once.
                          onTap: _tab == _Tab.inventory
                              ? () => _use(item)
                              : () => _select(item),
                        );
                      },
                    ),
                  ),
                  if (selected != null && _tab != _Tab.inventory) ...[
                    const SizedBox(height: 12),
                    _ActionBar(
                      item: selected,
                      owned: ownsItem(cosmetics, selected),
                      inUse: equippedItem(cosmetics, selected.kind) == selected,
                      canAfford: wallet.dust >= selected.price,
                      onBuy: () => _buy(selected),
                      onUse: () => _use(selected),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Applies a theme and symbol styles to [child] only (previews and tiles).
class _ItemTheme extends StatelessWidget {
  const _ItemTheme({
    required this.dark,
    required this.theme,
    required this.star,
    required this.moon,
    required this.child,
  });

  final bool dark;
  final String theme;
  final String star;
  final String moon;
  final Widget child;

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(
      extensions: [
        themedColors(theme, dark: dark),
        SymbolStyles(star: star, moon: moon),
      ],
    ),
    child: child,
  );
}

/// A small 4x4 board on the preview's background, with player symbols and
/// a few outlined given ones.
class _PreviewBoard extends StatelessWidget {
  const _PreviewBoard();

  static const _rows = ['SMMS', 'MSsm', 'smSM', 'MSMS'];

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      key: const ValueKey('shop-preview'),
      height: 170,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: c.backgroundGradient,
        ),
        border: Border.all(color: c.glassBorder),
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                color: c.boardFill,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.boardBorder),
              ),
              padding: const EdgeInsets.all(4),
              child: Column(
                children: [
                  for (final row in _rows)
                    Expanded(
                      child: Row(
                        children: [
                          for (final ch in row.split(''))
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.all(1),
                                decoration: BoxDecoration(
                                  border: Border.all(color: c.gridLine),
                                  color: ch.toLowerCase() == ch
                                      ? c.lockedCell
                                      : null,
                                ),
                                child: SymbolView(
                                  ch.toUpperCase() == 'S'
                                      ? CellSymbol.star
                                      : CellSymbol.moon,
                                  outlined: ch.toLowerCase() == ch,
                                  scale: 0.62,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  blendMode: BlendMode.srcIn,
                  shaderCallback: (rect) =>
                      LinearGradient(colors: c.titleGradient)
                          .createShader(rect),
                  child: Text(
                    'CELESTIAL',
                    style: AppTheme.text(size: 18, weight: 300, spacing: 0.2),
                  ),
                ),
                const SizedBox(height: 14),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox.square(
                      dimension: 44,
                      child: SymbolView(CellSymbol.star, scale: 0.9),
                    ),
                    SizedBox(width: 12),
                    SizedBox.square(
                      dimension: 44,
                      child: SymbolView(CellSymbol.moon, scale: 0.9),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The row of tab chips.
class _Tabs extends StatelessWidget {
  const _Tabs({required this.current, required this.onTap});

  final _Tab current;
  final ValueChanged<_Tab> onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    const labels = {
      _Tab.themes: Strings.shopThemes,
      _Tab.stars: Strings.shopStars,
      _Tab.moons: Strings.shopMoons,
      _Tab.inventory: Strings.inventory,
    };
    return Row(
      children: [
        for (final tab in _Tab.values) ...[
          if (tab != _Tab.themes) const SizedBox(width: 6),
          Expanded(
            child: InkWell(
              key: ValueKey('shop-tab-${tab.name}'),
              borderRadius: BorderRadius.circular(999),
              onTap: () => onTap(tab),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: tab == current
                      ? c.cyan.withValues(alpha: 0.12)
                      : c.glassFill,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: tab == current ? c.cyanBorder : c.glassBorder,
                  ),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    Strings.upper(labels[tab]!),
                    style: AppTheme.label(
                      size: 11,
                      color: tab == current ? c.cyan : c.textMuted,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// One shop item: a sample of it, its name and its state (in use, owned or
/// the price).
class _ItemTile extends StatelessWidget {
  const _ItemTile({
    required this.item,
    required this.dark,
    required this.owned,
    required this.inUse,
    required this.selected,
    required this.onTap,
  });

  final CosmeticItem item;
  final bool dark;
  final bool owned;
  final bool inUse;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = BorderRadius.circular(14);
    final Widget status;
    if (inUse) {
      status = Text(
        Strings.upper(Strings.inUse),
        style: AppTheme.label(size: 9, color: c.cyan),
      );
    } else if (owned) {
      status = Text(
        Strings.upper(Strings.owned),
        style: AppTheme.label(size: 9, color: c.emerald),
      );
    } else {
      status = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${item.price}',
            style: AppTheme.monoText(size: 13, color: c.amber),
          ),
          const SizedBox(width: 3),
          const DustIcon(size: 12),
        ],
      );
    }
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        key: ValueKey('shop-item-${item.id}'),
        borderRadius: shape,
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            color: selected ? c.cyan.withValues(alpha: 0.10) : c.glassFill,
            borderRadius: shape,
            border: Border.all(
              color: selected || inUse ? c.cyanBorder : c.glassBorder,
              width: selected ? 1.5 : 1,
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Expanded(
                child: _Sample(item: item, dark: dark),
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  Strings.cosmeticName(item.id),
                  style: AppTheme.text(size: 12, color: c.text),
                ),
              ),
              const SizedBox(height: 3),
              SizedBox(height: 16, child: Center(child: status)),
            ],
          ),
        ),
      ),
    );
  }
}

/// What an item looks like: a theme as its background with a star and a
/// moon, a star or moon style as that symbol alone.
class _Sample extends StatelessWidget {
  const _Sample({required this.item, required this.dark});

  final CosmeticItem item;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    switch (item.kind) {
      case CosmeticKind.theme:
        return _ItemTheme(
          dark: dark,
          theme: item.id,
          star: 'star.classic',
          moon: 'moon.classic',
          child: Builder(
            builder: (context) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: context.colors.backgroundGradient,
                ),
              ),
              child: const Row(
                children: [
                  Expanded(child: SymbolView(CellSymbol.star, scale: 0.7)),
                  Expanded(child: SymbolView(CellSymbol.moon, scale: 0.7)),
                ],
              ),
            ),
          ),
        );
      case CosmeticKind.star:
      case CosmeticKind.moon:
        final styles =
            Theme.of(context).extension<SymbolStyles>() ?? const SymbolStyles();
        return Theme(
          data: Theme.of(context).copyWith(
            extensions: [
              context.colors,
              item.kind == CosmeticKind.star
                  ? styles.copyWith(star: item.id)
                  : styles.copyWith(moon: item.id),
            ],
          ),
          child: SymbolView(
            item.kind == CosmeticKind.star ? CellSymbol.star : CellSymbol.moon,
            scale: 0.75,
          ),
        );
    }
  }
}

/// The button under the grid for the previewed item: buy it, use it, or a
/// disabled "in use".
class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.item,
    required this.owned,
    required this.inUse,
    required this.canAfford,
    required this.onBuy,
    required this.onUse,
  });

  final CosmeticItem item;
  final bool owned;
  final bool inUse;
  final bool canAfford;
  final VoidCallback onBuy;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    if (owned) {
      return ActionButton(
        key: const ValueKey('shop-use'),
        icon: inUse ? Icons.check_rounded : Icons.brush_outlined,
        label: inUse ? Strings.inUse : Strings.use,
        variant: ActionVariant.primary,
        large: true,
        onPressed: inUse ? null : onUse,
      );
    }
    return ActionButton(
      key: const ValueKey('shop-buy'),
      icon: Icons.shopping_bag_outlined,
      label: Strings.buyFor(item.price),
      variant: ActionVariant.success,
      large: true,
      onPressed: canAfford ? onBuy : null,
    );
  }
}
