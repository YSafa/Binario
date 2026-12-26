import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../game/codes.dart';
import '../../game/daily_controller.dart';
import '../../game/economy.dart';
import '../l10n.dart';
import '../sound.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// The shop's "Redeem a code" window: the player types a code, it is
/// checked with the server and its reward handed out, then a second window
/// lists what was given.
Future<void> showRedeemCodeDialog(BuildContext context, WidgetRef ref) async {
  final redeemed = await showDialog<RedeemedCode>(
    context: context,
    builder: (_) => _RedeemCodeDialog(ref: ref),
  );
  if (redeemed == null || !context.mounted) return;
  playSfx(ref, Sfx.win);
  final linked = await ref
      .read(dailyProvider.notifier)
      .isLinkedToGooglePlay()
      .catchError((Object _) => false);
  if (!context.mounted) return;
  await showDialog<void>(
    context: context,
    builder: (_) => _RewardDialog(redeemed: redeemed, linked: linked),
  );
}

/// The text shown for a [CodeProblem].
String codeProblemText(
  BuildContext context,
  CodeProblem problem,
  String? detail,
) => switch (problem) {
  CodeProblem.invalid => context.s.codeInvalid,
  CodeProblem.alreadyUsed => context.s.codeAlreadyUsed,
  CodeProblem.usedUp => context.s.codeUsedUp,
  CodeProblem.expired => context.s.codeExpired,
  CodeProblem.offline => context.s.codeOffline,
  CodeProblem.server => context.s.dailyServerError(detail ?? '?'),
};

class _RedeemCodeDialog extends StatefulWidget {
  const _RedeemCodeDialog({required this.ref});

  final WidgetRef ref;

  @override
  State<_RedeemCodeDialog> createState() => _RedeemCodeDialogState();
}

class _RedeemCodeDialogState extends State<_RedeemCodeDialog> {
  final _field = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  Future<void> _redeem() async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final redeemed = await widget.ref
          .read(codeRedeemerProvider)
          .redeem(_field.text);
      if (mounted) Navigator.of(context).pop(redeemed);
    } on CodeException catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = codeProblemText(context, e.problem, e.detail);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return AlertDialog(
      key: const ValueKey('code-dialog'),
      title: Text(
        context.s.upper(context.s.redeemCode),
        style: AppTheme.text(
          size: 18,
          weight: 300,
          spacing: 0.15,
          color: c.textStrong,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.s.redeemCodeBody,
            style: AppTheme.text(size: 13, color: c.textMuted),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('code-field'),
            controller: _field,
            autofocus: true,
            enabled: !_busy,
            // Room for a code typed with spaces or a dash.
            maxLength: RedeemCodes.length + 4,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _redeem(),
            style: AppTheme.monoText(size: 18, color: c.textStrong),
            decoration: InputDecoration(
              hintText: 'XXXX-XXXX',
              counterText: '',
              errorText: _error,
              errorMaxLines: 3,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(
            context.s.cancel,
            style: AppTheme.text(color: c.textMuted),
          ),
        ),
        TextButton(
          key: const ValueKey('code-redeem'),
          onPressed: _busy ? null : _redeem,
          child: _busy
              ? const SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(context.s.redeem, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  }
}

/// Lists what a code gave.
class _RewardDialog extends StatelessWidget {
  const _RewardDialog({required this.redeemed, required this.linked});

  final RedeemedCode redeemed;

  /// Whether the profile is linked to Google Play (otherwise ad-free play
  /// comes with a tip to link it).
  final bool linked;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final s = context.s;
    final r = redeemed.reward;
    final lines = [
      if (redeemed.restoredLevel case final level?) s.continueLevel(level),
      if (r.dust > 0) s.codeRewardDust(r.dust),
      for (final (helper, count) in [
        (Helper.hint, r.hintTokens),
        (Helper.undo, r.undoTokens),
        (Helper.rewind, r.rewindTokens),
      ])
        if (count > 0) s.codeRewardTokens(count, s.helper(helper)),
      if (r.adFree) s.codeRewardAdFree,
      for (final item in redeemed.newItems)
        s.codeRewardItem(s.cosmeticName(item.id)),
    ];
    return AlertDialog(
      key: const ValueKey('code-reward-dialog'),
      icon: Icon(Icons.redeem, color: c.amber, size: 40),
      title: Text(
        s.codeRedeemed,
        textAlign: TextAlign.center,
        style: AppTheme.text(size: 20, weight: 500, color: c.textStrong),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (lines.isEmpty)
            Text(
              s.codeRewardNothingNew,
              textAlign: TextAlign.center,
              style: AppTheme.text(size: 15, color: c.text),
            ),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(
                line,
                textAlign: TextAlign.center,
                style: AppTheme.text(size: 15, color: c.text),
              ),
            ),
          if (r.adFree && !linked) ...[
            const SizedBox(height: 12),
            Text(
              s.codeAdFreeLinkTip,
              textAlign: TextAlign.center,
              style: AppTheme.text(size: 13, color: c.textMuted),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          key: const ValueKey('code-reward-ok'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(s.ok, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  }
}
