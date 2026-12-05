import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/daily.dart';
import '../../game/daily_controller.dart';
import '../../game/economy.dart';
import '../../game/wallet.dart';
import '../sound.dart';
import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dust_counter.dart';
import 'glass.dart';

/// The icon of each helper, the same as on the game screen's buttons.
IconData helperIcon(Helper helper) => switch (helper) {
  Helper.hint => Icons.lightbulb_outline,
  Helper.undo => Icons.undo,
  Helper.rewind => Icons.verified_outlined,
};

/// The tokens the player owns of [helper].
int helperTokens(Wallet wallet, Helper helper) => switch (helper) {
  Helper.hint => wallet.hintTokens,
  Helper.undo => wallet.undoTokens,
  Helper.rewind => wallet.rewindTokens,
};

/// The shop's "Yardımcılar" tab: hint, undo and "Hatasız" tokens.
///
/// Each row has `[ − ] [ X ] [ + ] [ Tümü ]` to pick an amount (at least 1,
/// at most what the dust pays for; "Tümü" picks the most). Tapping a row
/// selects it; the button at the bottom shows the total and buys after a
/// confirmation.
class HelperShop extends ConsumerStatefulWidget {
  const HelperShop({super.key});

  @override
  ConsumerState<HelperShop> createState() => _HelperShopState();
}

class _HelperShopState extends ConsumerState<HelperShop> {
  Helper _selected = Helper.hint;
  final Map<Helper, int> _amounts = {for (final h in Helper.values) h: 1};

  /// The most of [helper] the dust pays for, but at least 1 (the amount
  /// shown never drops to 0; the buy button is off when it is too dear).
  int _max(Helper helper, int dust) {
    final most = Economy.affordable(helper, dust);
    return most < 1 ? 1 : most;
  }

  void _setAmount(Helper helper, int amount, int dust) {
    playSfx(ref, Sfx.click);
    setState(() {
      _selected = helper;
      _amounts[helper] = amount.clamp(1, _max(helper, dust));
    });
  }

  Future<void> _buy(Helper helper, int count) async {
    playSfx(ref, Sfx.click);
    final name = context.s.helper(helper);
    final price = helper.price * count;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.colors;
        return AlertDialog(
          key: const ValueKey('helper-confirm'),
          title: Text(
            context.s.upper(context.s.confirmPurchase),
            style: AppTheme.label(size: 14, color: c.textStrong),
          ),
          content: Text(
            context.s.confirmHelpers(count, name, price),
            style: AppTheme.text(size: 15, color: c.text),
          ),
          actions: [
            TextButton(
              key: const ValueKey('helper-confirm-no'),
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                context.s.cancel,
                style: AppTheme.text(color: c.textMuted),
              ),
            ),
            TextButton(
              key: const ValueKey('helper-confirm-yes'),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(context.s.yes, style: AppTheme.text(color: c.cyan)),
            ),
          ],
        );
      },
    );
    if (ok != true || !mounted) return;
    if (!ref.read(walletProvider.notifier).buy(helper, count)) return;
    playSfx(ref, Sfx.win);
    setState(() => _amounts[helper] = 1);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.s.helpersBought(count, name)),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final wallet = ref.watch(walletProvider);
    final selected = _selected;
    final count = _amounts[selected]!.clamp(1, _max(selected, wallet.dust));
    final price = selected.price * count;
    return Column(
      children: [
        Expanded(
          child: ListView(
            key: const ValueKey('helper-list'),
            children: [
              for (final helper in Helper.values) ...[
                _HelperRow(
                  helper: helper,
                  owned: helperTokens(wallet, helper),
                  amount: _amounts[helper]!.clamp(1, _max(helper, wallet.dust)),
                  selected: helper == selected,
                  onSelect: () => setState(() => _selected = helper),
                  onAmount: (n) => _setAmount(helper, n, wallet.dust),
                  onAll: () => _setAmount(
                    helper,
                    _max(helper, wallet.dust),
                    wallet.dust,
                  ),
                ),
                const SizedBox(height: 10),
              ],
              const _FreezeRow(),
            ],
          ),
        ),
        const SizedBox(height: 4),
        ActionButton(
          key: const ValueKey('helper-buy'),
          icon: Icons.shopping_bag_outlined,
          label: context.s.buyHelpers(count, context.s.helper(selected), price),
          variant: ActionVariant.success,
          large: true,
          onPressed: wallet.dust >= price ? () => _buy(selected, count) : null,
        ),
      ],
    );
  }
}

/// The daily streak freeze: what it does, how many the player holds (of
/// [DailyRules.maxFreezes]), its price and its own buy button, which asks
/// first. The dialog always opens; when the most are held or the dust is
/// too little it says why and its buy button is off.
class _FreezeRow extends ConsumerWidget {
  const _FreezeRow();

  Future<void> _buy(BuildContext context, WidgetRef ref) async {
    playSfx(ref, Sfx.click);
    final full = !ref.read(dailyProvider.notifier).streak.canAddFreeze;
    final poor = ref.read(walletProvider).dust < Economy.freezePrice;
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) {
        final c = context.colors;
        final why = full
            ? context.s.freezeFull(DailyRules.maxFreezes)
            : poor
            ? context.s.notEnoughDust
            : null;
        return AlertDialog(
          key: const ValueKey('freeze-confirm'),
          title: Text(
            context.s.upper(context.s.confirmPurchase),
            style: AppTheme.label(size: 14, color: c.textStrong),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.s.freezeConfirm(Economy.freezePrice),
                style: AppTheme.text(size: 15, color: c.text),
              ),
              if (why != null) ...[
                const SizedBox(height: 10),
                Text(
                  why,
                  key: const ValueKey('freeze-why'),
                  style: AppTheme.text(size: 13, color: c.rose),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                context.s.cancel,
                style: AppTheme.text(color: c.textMuted),
              ),
            ),
            TextButton(
              key: const ValueKey('freeze-confirm-yes'),
              onPressed: why == null
                  ? () => Navigator.of(context).pop(true)
                  : null,
              child: Text(
                context.s.yes,
                style: AppTheme.text(color: why == null ? c.cyan : c.textMuted),
              ),
            ),
          ],
        );
      },
    );
    if (ok != true || !context.mounted) return;
    if (!ref.read(dailyProvider.notifier).buyFreeze()) return;
    playSfx(ref, Sfx.win);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.s.freezeBought),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    ref.watch(dailyProvider);
    final streak = ref.read(dailyProvider.notifier).streak;
    final dust = ref.watch(walletProvider).dust;
    final canBuy = streak.canAddFreeze && dust >= Economy.freezePrice;
    return Container(
      key: const ValueKey('freeze-row'),
      decoration: BoxDecoration(
        color: c.glassFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.glassBorder),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.ac_unit, size: 22, color: c.cyan),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.s.freezeName,
                  style: AppTheme.text(
                    size: 16,
                    weight: 500,
                    color: c.textStrong,
                  ),
                ),
              ),
              Text(
                '${streak.freezes} / ${DailyRules.maxFreezes}',
                key: const ValueKey('freeze-owned'),
                style: AppTheme.text(size: 13, color: c.emerald),
              ),
              const SizedBox(width: 12),
              Text(
                '${Economy.freezePrice}',
                style: AppTheme.monoText(size: 14, color: c.amber),
              ),
              const SizedBox(width: 3),
              const DustIcon(size: 13),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            context.s.freezeInfo(DailyRules.maxFreezes),
            style: AppTheme.text(size: 13, weight: 300, color: c.text),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              key: const ValueKey('freeze-buy'),
              onPressed: () => _buy(context, ref),
              child: Text(
                context.s.upper(context.s.freezeBuy),
                style: AppTheme.label(
                  size: 12,
                  color: canBuy ? c.cyan : c.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One helper: icon, name, what it does, how many the player owns, the
/// price, and the amount picker.
class _HelperRow extends StatelessWidget {
  const _HelperRow({
    required this.helper,
    required this.owned,
    required this.amount,
    required this.selected,
    required this.onSelect,
    required this.onAmount,
    required this.onAll,
  });

  final Helper helper;
  final int owned;
  final int amount;
  final bool selected;
  final VoidCallback onSelect;
  final ValueChanged<int> onAmount;
  final VoidCallback onAll;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final shape = BorderRadius.circular(16);
    Widget step(IconData icon, String key, VoidCallback onTap) => IconButton(
      key: ValueKey('helper-${helper.name}-$key'),
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
      icon: Icon(icon, size: 20, color: c.textMuted),
    );
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        key: ValueKey('helper-${helper.name}'),
        borderRadius: shape,
        onTap: onSelect,
        child: Ink(
          decoration: BoxDecoration(
            color: selected ? c.cyan.withValues(alpha: 0.10) : c.glassFill,
            borderRadius: shape,
            border: Border.all(
              color: selected ? c.cyanBorder : c.glassBorder,
              width: selected ? 1.5 : 1,
            ),
          ),
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 10, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(helperIcon(helper), size: 22, color: c.cyan),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.s.helper(helper),
                      style: AppTheme.text(
                        size: 16,
                        weight: 500,
                        color: c.textStrong,
                      ),
                    ),
                  ),
                  Text(
                    context.s.ownedCount(owned),
                    key: ValueKey('helper-${helper.name}-owned'),
                    style: AppTheme.text(size: 13, color: c.emerald),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${helper.price}',
                    style: AppTheme.monoText(size: 14, color: c.amber),
                  ),
                  const SizedBox(width: 3),
                  const DustIcon(size: 13),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                context.s.helperInfo(helper),
                style: AppTheme.text(size: 13, weight: 300, color: c.text),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  step(Icons.remove, 'minus', () => onAmount(amount - 1)),
                  Container(
                    constraints: const BoxConstraints(minWidth: 44),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: c.glassBorder),
                    ),
                    child: Text(
                      '$amount',
                      key: ValueKey('helper-${helper.name}-amount'),
                      textAlign: TextAlign.center,
                      style: AppTheme.monoText(size: 15, color: c.textStrong),
                    ),
                  ),
                  step(Icons.add, 'plus', () => onAmount(amount + 1)),
                  const SizedBox(width: 4),
                  TextButton(
                    key: ValueKey('helper-${helper.name}-all'),
                    onPressed: onAll,
                    child: Text(
                      context.s.upper(context.s.all),
                      style: AppTheme.label(size: 11, color: c.cyan),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// How many hint, undo and "Hatasız" tokens the player owns, as a row of
/// small pills (top of the inventory).
class HelperCounts extends ConsumerWidget {
  const HelperCounts({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final wallet = ref.watch(walletProvider);
    return Row(
      key: const ValueKey('inventory-helpers'),
      children: [
        for (final helper in Helper.values) ...[
          if (helper != Helper.hint) const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              decoration: BoxDecoration(
                color: c.glassFill,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: c.glassBorder),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(helperIcon(helper), size: 16, color: c.cyan),
                    const SizedBox(width: 6),
                    Text(
                      context.s.helper(helper),
                      style: AppTheme.text(size: 12, color: c.textMuted),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${helperTokens(wallet, helper)}',
                      key: ValueKey('inventory-${helper.name}'),
                      style: AppTheme.monoText(size: 14, color: c.textStrong),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
