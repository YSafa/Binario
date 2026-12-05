import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../game/economy.dart';
import '../../game/wallet.dart';
import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// The star dust icon (a small sparkle), used wherever dust is shown.
class DustIcon extends StatelessWidget {
  const DustIcon({super.key, this.size = 16});

  final double size;

  @override
  Widget build(BuildContext context) =>
      Icon(Icons.auto_awesome, size: size, color: context.colors.amber);
}

/// The player's star dust as a small pill. Its tooltip also lists the hint
/// and undo tokens.
class DustCounter extends ConsumerWidget {
  const DustCounter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final wallet = ref.watch(walletProvider);
    return Tooltip(
      message: context.s.dustBalance(
        wallet.dust,
        wallet.hintTokens,
        wallet.undoTokens,
      ),
      child: Container(
        key: const ValueKey('dust-counter'),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: c.glassFill,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: c.glassBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const DustIcon(size: 15),
            const SizedBox(width: 6),
            Text(
              '${wallet.dust}',
              key: const ValueKey('dust-amount'),
              style: AppTheme.monoText(size: 14, color: c.amber),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small tag on a button showing how pressing it is paid: the free uses
/// left in this level ("3 ÜCRETSİZ"), the tokens left when a token pays
/// ("2 HAK"), or the dust price ("5 ✦").
class CostBadge extends StatelessWidget {
  const CostBadge(this.cost, {super.key, this.freeLeft = 0, this.tokens = 0});

  final Cost cost;

  /// Free uses left in this level (shown while [cost] is free).
  final int freeLeft;

  /// Tokens the player owns (shown while a token pays).
  final int tokens;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final (color, text) = switch (cost.kind) {
      CostKind.free => (c.cyan, '$freeLeft ${context.s.upper(context.s.free)}'),
      CostKind.token => (
        c.emerald,
        '$tokens ${context.s.upper(context.s.token)}',
      ),
      CostKind.dust => (c.amber, '${cost.amount}'),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: Color.alphaBlend(color.withValues(alpha: 0.18), c.overlay),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: cost.kind == CostKind.dust
                ? AppTheme.monoText(size: 11, color: color)
                : AppTheme.label(size: 9, color: color),
          ),
          if (cost.kind == CostKind.dust) ...[
            const SizedBox(width: 2),
            const DustIcon(size: 10),
          ],
        ],
      ),
    );
  }
}
