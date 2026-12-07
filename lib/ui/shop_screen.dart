import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/ads.dart';
import '../game/cosmetics.dart';
import '../game/settings.dart';
import '../game/wallet.dart';
import 'sound.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'theme/cosmetic_themes.dart';
import 'widgets/ad_offers.dart';
import 'widgets/code_dialog.dart';
import 'widgets/dust_counter.dart';
import 'widgets/dust_shop.dart';
import 'widgets/glass.dart';
import 'widgets/helper_shop.dart';
import 'widgets/symbol_view.dart';

/// The tabs of the shop and the inventory: one per item kind, plus the
/// helper tokens and star dust for real money (shop only).
enum _Tab {
  themes(CosmeticKind.theme),
  stars(CosmeticKind.star),
  moons(CosmeticKind.moon),
  colors(CosmeticKind.color),
  helpers(null),
  dust(null);

  const _Tab(this.kind);

  /// The cosmetic kind listed, or `null` for the helpers and dust tabs.
  final CosmeticKind? kind;

  /// The tab's title in the game's language.
  String label(AppLocalizations s) => switch (this) {
    themes => s.shopThemes,
    stars => s.shopStars,
    moons => s.shopMoons,
    colors => s.shopColors,
    helpers => s.helpers,
    dust => s.shopDust,
  };
}

/// The cosmetics shop, or with [inventory] the player's inventory.
///
/// The shop sells background themes, 32 star shapes, 32 moon shapes and
/// symbol colours for star dust: tapping an item previews it on the small
/// board at the top (combined with the items in use), and the button at the
/// bottom buys it or puts it in use. The inventory lists only owned items
/// and puts a tapped one in use at once. In both, the colours tab has a
/// switch for whether a colour goes on the stars or on the moons.
class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key, this.inventory = false});

  final bool inventory;

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  _Tab _tab = _Tab.themes;

  /// The item being previewed, or `null` to show the items in use.
  CosmeticItem? _selected;

  /// Where a colour goes: the stars or the moons.
  CosmeticSlot _colorSlot = CosmeticSlot.starColor;

  /// The slot [item] goes into.
  CosmeticSlot _slotOf(CosmeticItem item) => item.kind == CosmeticKind.color
      ? _colorSlot
      : CosmeticSlot.values.firstWhere((s) => s.kind == item.kind);

  void _openTab(_Tab tab) {
    playSfx(ref, Sfx.click);
    setState(() {
      _tab = tab;
      _selected = null;
    });
  }

  void _chooseColorSlot(CosmeticSlot slot) {
    playSfx(ref, Sfx.click);
    setState(() => _colorSlot = slot);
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
    final result = ref
        .read(cosmeticsProvider.notifier)
        .buy(item.id, slot: _slotOf(item));
    switch (result) {
      case PurchaseResult.bought:
        playSfx(ref, Sfx.win);
        _say(context.s.bought);
      case PurchaseResult.notEnoughDust:
        sayNotEnoughDust(context, ref);
      case PurchaseResult.alreadyOwned || PurchaseResult.unknownItem:
        break;
    }
  }

  /// Where colour [item] is already worn by the other symbol ("Aylarda" /
  /// "Yıldızlarda"), or `null` when it is free for the chosen symbol.
  String? _takenLabel(Cosmetics cosmetics, CosmeticItem item) {
    if (!colorTakenByOther(cosmetics, item, _slotOf(item))) return null;
    return _colorSlot == CosmeticSlot.starColor
        ? context.s.usedOnMoons
        : context.s.usedOnStars;
  }

  void _use(CosmeticItem item) {
    playSfx(ref, Sfx.click);
    final cosmetics = ref.read(cosmeticsProvider);
    if (colorTakenByOther(cosmetics, item, _slotOf(item))) {
      _say(
        context.s.colorTakenOn(onMoons: _colorSlot == CosmeticSlot.starColor),
      );
      return;
    }
    ref.read(cosmeticsProvider.notifier).equip(item.id, slot: _slotOf(item));
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final cosmetics = ref.watch(cosmeticsProvider);
    final wallet = ref.watch(walletProvider);
    final dark = ref.watch(settingsProvider.select((s) => s.darkMode));
    final selected = _selected;
    final inventory = widget.inventory;

    // What the preview shows: the selected item over the items in use.
    CosmeticItem shown(CosmeticSlot slot) =>
        selected != null && _slotOf(selected) == slot
        ? selected
        : equippedItem(cosmetics, slot);
    final look = _Look(
      theme: shown(CosmeticSlot.theme).id,
      star: shown(CosmeticSlot.star).index,
      moon: shown(CosmeticSlot.moon).index,
      starColor: shown(CosmeticSlot.starColor).id,
      moonColor: shown(CosmeticSlot.moonColor).id,
    );
    final inUseLook = _Look.of(cosmetics);

    final kind = _tab.kind;
    final items = [
      if (kind != null)
        for (final item in CosmeticCatalog.ofKind(kind))
          if (!inventory || ownsItem(cosmetics, item)) item,
    ];
    final helpers = _tab == _Tab.helpers;
    final dustTab = _tab == _Tab.dust;
    final wide = _tab != _Tab.themes;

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
                        tooltip: context.s.back,
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: Icon(Icons.chevron_left, color: c.textMuted),
                      ),
                      Expanded(
                        child: Text(
                          context.s.upper(
                            inventory ? context.s.inventory : context.s.shop,
                          ),
                          textAlign: TextAlign.center,
                          style: AppTheme.text(
                            size: 18,
                            weight: 300,
                            spacing: 0.15,
                            color: c.textStrong,
                          ),
                        ),
                      ),
                      if (inventory)
                        const SizedBox(width: 48)
                      else
                        GestureDetector(
                          key: const ValueKey('shop-dust-counter'),
                          onTap: () => _openTab(_Tab.dust),
                          child: const DustCounter(),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (inventory) ...[
                    const HelperCounts(),
                    const SizedBox(height: 12),
                  ],
                  if (!helpers && !dustTab) ...[
                    _LookTheme(
                      dark: dark,
                      look: look,
                      child: const _PreviewBoard(),
                    ),
                    const SizedBox(height: 14),
                  ],
                  _Tabs(
                    tabs: [
                      for (final tab in _Tab.values)
                        if (!inventory || tab.kind != null) tab,
                    ],
                    current: _tab,
                    onTap: _openTab,
                  ),
                  if (_tab == _Tab.colors) ...[
                    const SizedBox(height: 10),
                    _ColorSlotSwitch(
                      current: _colorSlot,
                      onChanged: _chooseColorSlot,
                    ),
                  ],
                  const SizedBox(height: 12),
                  if (helpers)
                    const Expanded(child: HelperShop())
                  else if (dustTab)
                    const Expanded(child: DustShop())
                  else
                    Expanded(
                      child: GridView.builder(
                        key: const ValueKey('shop-grid'),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: wide ? 4 : 3,
                          mainAxisExtent: wide ? 108 : 122,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return _ItemTile(
                            item: item,
                            dark: dark,
                            look: inUseLook,
                            colorSlot: _colorSlot,
                            owned: ownsItem(cosmetics, item),
                            inUse:
                                equippedItem(cosmetics, _slotOf(item)) == item,
                            taken: _takenLabel(cosmetics, item),
                            selected: selected == item,
                            showPrice: !inventory,
                            // The inventory switches items at once.
                            onTap: inventory
                                ? () => _use(item)
                                : () => _select(item),
                          );
                        },
                      ),
                    ),
                  if (selected != null && !inventory) ...[
                    const SizedBox(height: 12),
                    _ActionBar(
                      item: selected,
                      owned: ownsItem(cosmetics, selected),
                      inUse:
                          equippedItem(cosmetics, _slotOf(selected)) ==
                          selected,
                      canAfford: wallet.dust >= selected.price,
                      taken: _takenLabel(cosmetics, selected),
                      onBuy: () => _buy(selected),
                      onUse: () => _use(selected),
                    ),
                  ],
                  if (!inventory) const _ShopFooter(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The line under the shop: "Redeem a code" and, for an ad-free account,
/// a mark saying so.
class _ShopFooter extends ConsumerWidget {
  const _ShopFooter();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adFree = ref.watch(adsProvider.select((a) => a.adFree));
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 16,
        children: [
          TextButton.icon(
            key: const ValueKey('shop-redeem-code'),
            onPressed: () {
              playSfx(ref, Sfx.click);
              showRedeemCodeDialog(context, ref);
            },
            icon: Icon(Icons.redeem, size: 18, color: c.cyan),
            label: Text(
              context.s.redeemCode,
              style: AppTheme.text(size: 14, color: c.cyan),
            ),
          ),
          if (adFree)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, size: 16, color: c.emerald),
                const SizedBox(width: 6),
                Text(
                  context.s.adFreeActive,
                  key: const ValueKey('shop-ad-free'),
                  style: AppTheme.text(size: 14, color: c.emerald),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// A full look: background theme, star and moon shapes and their colours.
class _Look {
  const _Look({
    required this.theme,
    required this.star,
    required this.moon,
    required this.starColor,
    required this.moonColor,
  });

  /// The look in use.
  factory _Look.of(Cosmetics cosmetics) => _Look(
    theme: equippedItem(cosmetics, CosmeticSlot.theme).id,
    star: equippedItem(cosmetics, CosmeticSlot.star).index,
    moon: equippedItem(cosmetics, CosmeticSlot.moon).index,
    starColor: equippedItem(cosmetics, CosmeticSlot.starColor).id,
    moonColor: equippedItem(cosmetics, CosmeticSlot.moonColor).id,
  );

  final String theme;
  final int star;
  final int moon;
  final String starColor;
  final String moonColor;

  _Look copyWith({
    String? theme,
    int? star,
    int? moon,
    String? starColor,
    String? moonColor,
  }) => _Look(
    theme: theme ?? this.theme,
    star: star ?? this.star,
    moon: moon ?? this.moon,
    starColor: starColor ?? this.starColor,
    moonColor: moonColor ?? this.moonColor,
  );
}

/// Applies [look] to [child] only (previews and tiles).
class _LookTheme extends StatelessWidget {
  const _LookTheme({
    required this.dark,
    required this.look,
    required this.child,
  });

  final bool dark;
  final _Look look;
  final Widget child;

  @override
  Widget build(BuildContext context) => Theme(
    data: Theme.of(context).copyWith(
      extensions: [
        themedColors(
          look.theme,
          dark: dark,
          starColor: look.starColor,
          moonColor: look.moonColor,
        ),
        SymbolStyles(star: look.star, moon: look.moon),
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

/// The row of tab chips. When they all fit, they share the width evenly;
/// otherwise each keeps its natural size and the row scrolls sideways
/// (with a fade at the cut-off edge), and the tab in use is scrolled into
/// view, so labels are never shrunk.
class _Tabs extends StatefulWidget {
  const _Tabs({required this.tabs, required this.current, required this.onTap});

  final List<_Tab> tabs;
  final _Tab current;
  final ValueChanged<_Tab> onTap;

  @override
  State<_Tabs> createState() => _TabsState();
}

class _TabsState extends State<_Tabs> {
  static const _gap = 6.0;
  static const _padding = 14.0;

  final _keys = <_Tab, GlobalKey>{};

  GlobalKey _keyOf(_Tab tab) => _keys.putIfAbsent(tab, GlobalKey.new);

  @override
  void didUpdateWidget(_Tabs old) {
    super.didUpdateWidget(old);
    if (old.current != widget.current) _showCurrent();
  }

  @override
  void initState() {
    super.initState();
    _showCurrent();
  }

  /// Scrolls the tab in use into view (after this frame's layout).
  void _showCurrent() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chip = _keys[widget.current]?.currentContext;
      if (chip == null || !chip.mounted) return;
      Scrollable.ensureVisible(
        chip,
        alignment: 0.5,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.s;
    final scaler = MediaQuery.textScalerOf(context);
    TextStyle styleOf(_Tab tab) => AppTheme.label(
      size: 11,
      color: tab == widget.current ? c.cyan : c.textMuted,
    );
    // The width every label needs at its normal size.
    double labelWidth(_Tab tab) {
      final painter = TextPainter(
        text: TextSpan(text: s.upper(tab.label(s)), style: styleOf(tab)),
        textDirection: Directionality.of(context),
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      final width = painter.width;
      painter.dispose();
      return width;
    }

    Widget chip(_Tab tab, {required bool natural}) => InkWell(
      key: ValueKey('shop-tab-${tab.name}'),
      borderRadius: BorderRadius.circular(999),
      onTap: () => widget.onTap(tab),
      child: Container(
        key: _keyOf(tab),
        padding: EdgeInsets.symmetric(
          vertical: 9,
          horizontal: natural ? _padding : 4,
        ),
        decoration: BoxDecoration(
          color: tab == widget.current
              ? c.cyan.withValues(alpha: 0.12)
              : c.glassFill,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: tab == widget.current ? c.cyanBorder : c.glassBorder,
          ),
        ),
        child: Text(
          s.upper(tab.label(s)),
          maxLines: 1,
          textAlign: TextAlign.center,
          style: styleOf(tab),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final tabs = widget.tabs;
        // Room each chip needs when the width is shared evenly.
        final share =
            (constraints.maxWidth - _gap * (tabs.length - 1)) / tabs.length;
        final fits = tabs.every((tab) => labelWidth(tab) + 2 * 4 + 2 <= share);
        if (fits) {
          return Row(
            children: [
              for (final tab in tabs) ...[
                if (tab != tabs.first) const SizedBox(width: _gap),
                Expanded(child: chip(tab, natural: false)),
              ],
            ],
          );
        }
        return ShaderMask(
          // Fades the edges, so the row reads as scrollable.
          shaderCallback: (rect) => const LinearGradient(
            colors: [
              Colors.transparent,
              Colors.black,
              Colors.black,
              Colors.transparent,
            ],
            stops: [0, 0.04, 0.92, 1],
          ).createShader(rect),
          blendMode: BlendMode.dstIn,
          child: SingleChildScrollView(
            key: const ValueKey('shop-tabs-scroll'),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                for (final tab in tabs) ...[
                  if (tab != tabs.first) const SizedBox(width: _gap),
                  chip(tab, natural: true),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// "Renk: Yıldızlar | Aylar": whether colours go on the stars or the moons.
class _ColorSlotSwitch extends StatelessWidget {
  const _ColorSlotSwitch({required this.current, required this.onChanged});

  final CosmeticSlot current;
  final ValueChanged<CosmeticSlot> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    Widget option(CosmeticSlot slot, CellSymbol symbol, String label) {
      final on = slot == current;
      return Expanded(
        child: InkWell(
          key: ValueKey(
            slot == CosmeticSlot.starColor
                ? 'color-slot-star'
                : 'color-slot-moon',
          ),
          borderRadius: BorderRadius.circular(999),
          onTap: () => onChanged(slot),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: on ? c.purple.withValues(alpha: 0.12) : null,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: on ? c.purple.withValues(alpha: 0.5) : c.glassBorder,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox.square(
                  dimension: 22,
                  child: SymbolView(symbol, scale: 0.9),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: AppTheme.text(
                        size: 13,
                        color: on ? c.textStrong : c.textMuted,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        Text(
          context.s.colorFor,
          style: AppTheme.text(size: 13, color: c.textMuted),
        ),
        const SizedBox(width: 10),
        option(CosmeticSlot.starColor, CellSymbol.star, context.s.forStars),
        const SizedBox(width: 8),
        option(CosmeticSlot.moonColor, CellSymbol.moon, context.s.forMoons),
      ],
    );
  }
}

/// One item: a sample of it, its name and its state (in use, owned or the
/// price).
class _ItemTile extends StatelessWidget {
  const _ItemTile({
    required this.item,
    required this.dark,
    required this.look,
    required this.colorSlot,
    required this.owned,
    required this.inUse,
    required this.taken,
    required this.selected,
    required this.showPrice,
    required this.onTap,
  });

  final CosmeticItem item;
  final bool dark;

  /// The look in use, which the sample changes only in this item's part.
  final _Look look;
  final CosmeticSlot colorSlot;
  final bool owned;
  final bool inUse;
  final bool selected;
  final bool showPrice;

  /// Set when the other symbol wears this colour: where.
  final String? taken;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = BorderRadius.circular(14);
    final Widget? status;
    final taken = this.taken;
    if (taken != null) {
      status = Text(
        context.s.upper(taken),
        style: AppTheme.label(size: 9, color: c.textMuted),
      );
    } else if (inUse) {
      status = Text(
        context.s.upper(context.s.inUse),
        style: AppTheme.label(size: 9, color: c.cyan),
      );
    } else if (owned) {
      status = showPrice
          ? Text(
              context.s.upper(context.s.owned),
              style: AppTheme.label(size: 9, color: c.emerald),
            )
          : null;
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
          padding: const EdgeInsets.all(6),
          child: Column(
            children: [
              Expanded(
                child: _Sample(
                  item: item,
                  dark: dark,
                  look: look,
                  colorSlot: colorSlot,
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  context.s.cosmeticName(item.id),
                  style: AppTheme.text(size: 12, color: c.text),
                ),
              ),
              const SizedBox(height: 2),
              SizedBox(height: 14, child: Center(child: status)),
            ],
          ),
        ),
      ),
    );
  }
}

/// What an item looks like: a theme as its background with a star and a
/// moon, a shape as that symbol, a colour on the symbol it is meant for.
class _Sample extends StatelessWidget {
  const _Sample({
    required this.item,
    required this.dark,
    required this.look,
    required this.colorSlot,
  });

  final CosmeticItem item;
  final bool dark;
  final _Look look;
  final CosmeticSlot colorSlot;

  @override
  Widget build(BuildContext context) {
    final forStars = colorSlot == CosmeticSlot.starColor;
    final (sampleLook, CellSymbol? symbol) = switch (item.kind) {
      CosmeticKind.theme => (look.copyWith(theme: item.id), null),
      CosmeticKind.star => (look.copyWith(star: item.index), CellSymbol.star),
      CosmeticKind.moon => (look.copyWith(moon: item.index), CellSymbol.moon),
      CosmeticKind.color =>
        forStars
            ? (look.copyWith(starColor: item.id), CellSymbol.star)
            : (look.copyWith(moonColor: item.id), CellSymbol.moon),
    };
    return _LookTheme(
      dark: dark,
      look: sampleLook,
      child: Builder(
        builder: (context) {
          if (symbol != null) return SymbolView(symbol, scale: 0.72);
          return Container(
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
          );
        },
      ),
    );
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
    required this.taken,
    required this.onBuy,
    required this.onUse,
  });

  final CosmeticItem item;
  final bool owned;
  final bool inUse;
  final bool canAfford;

  /// Set when the other symbol wears this colour (see [_ItemTile.taken]).
  final String? taken;
  final VoidCallback onBuy;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final taken = this.taken;
    if (owned && taken != null) {
      return ActionButton(
        key: const ValueKey('shop-use'),
        icon: Icons.block_rounded,
        label: context.s.usedOn(taken),
        large: true,
        onPressed: null,
      );
    }
    if (owned) {
      return ActionButton(
        key: const ValueKey('shop-use'),
        icon: inUse ? Icons.check_rounded : Icons.brush_outlined,
        label: inUse ? context.s.inUse : context.s.use,
        variant: ActionVariant.primary,
        large: true,
        onPressed: inUse ? null : onUse,
      );
    }
    return ActionButton(
      key: const ValueKey('shop-buy'),
      icon: Icons.shopping_bag_outlined,
      label: context.s.buyFor(item.price),
      variant: ActionVariant.success,
      large: true,
      onPressed: canAfford ? onBuy : null,
    );
  }
}
