import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../ads/ad_service.dart';
import '../../game/ads.dart';
import '../../game/economy.dart';
import '../../game/game_controller.dart';
import '../../game/wallet.dart';
import '../l10n.dart';

/// Shows a short message at the bottom of the screen, with an optional
/// button.
void showGameSnackBar(
  BuildContext context,
  String message, {
  SnackBarAction? action,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: action == null ? 2 : 4),
        behavior: SnackBarBehavior.floating,
        action: action,
      ),
    );
}

/// Tells the player they have too little star dust, and — where ads work
/// and today's limit is not reached — offers a rewarded ad for
/// [AdRules.dustAdReward] dust.
void sayNotEnoughDust(BuildContext context, WidgetRef ref) {
  final ads = ref.read(adServiceProvider);
  final now = ref.read(clockProvider)();
  final canOffer =
      ads.available && ref.read(adsProvider.notifier).dustAdsLeft(now) > 0;
  showGameSnackBar(
    context,
    context.s.notEnoughDust,
    action: canOffer
        ? SnackBarAction(
            key: const ValueKey('dust-ad'),
            label: context.s.dustAdOffer(AdRules.dustAdReward),
            onPressed: () => watchAdForDust(context, ref),
          )
        : null,
  );
}

/// Shows a rewarded ad and, when it was watched to the end, gives
/// [AdRules.dustAdReward] dust and counts it towards today's limit.
Future<void> watchAdForDust(BuildContext context, WidgetRef ref) async {
  final earned = await ref.read(adServiceProvider).showRewarded();
  if (!context.mounted) return;
  if (!earned) {
    showGameSnackBar(context, context.s.adUnavailable);
    return;
  }
  ref
      .read(walletProvider.notifier)
      .add(const Reward(dust: AdRules.dustAdReward));
  ref.read(adsProvider.notifier).dustAdWatched(ref.read(clockProvider)());
  showGameSnackBar(context, context.s.dustEarned(AdRules.dustAdReward));
}
