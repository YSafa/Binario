import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../../game/hints.dart';
import '../hint_text.dart';
import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';

/// Glass card under the board that explains the current hint, with buttons
/// to apply or dismiss it.
class HintPanel extends StatelessWidget {
  const HintPanel({
    super.key,
    required this.hint,
    required this.puzzle,
    required this.onApply,
    required this.onClose,
  });

  final Hint hint;
  final Puzzle puzzle;
  final VoidCallback onApply;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final mistake =
        hint.kind == HintKind.ruleBroken || hint.kind == HintKind.wrongCell;
    final accent = mistake ? c.rose : c.amber;
    return GlassCard(
      key: const ValueKey('hint-panel'),
      padding: const EdgeInsetsDirectional.fromSTEB(18, 16, 12, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                mistake ? Icons.error_outline : Icons.lightbulb_outline,
                size: 18,
                color: accent,
              ),
              const SizedBox(width: 8),
              Text(
                context.s.upper(
                  mistake ? context.s.hintMistakeTitle : context.s.hintTitle,
                ),
                style: AppTheme.label(size: 12, color: accent),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            hintText(context.s, hint, puzzle),
            style: AppTheme.text(
              size: 14,
              weight: 300,
              height: 1.45,
              color: c.text,
            ),
          ),
          const SizedBox(height: 6),
          // Long translations shrink to fit instead of overflowing.
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Flexible(
                child: TextButton(
                  onPressed: onClose,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      context.s.upper(context.s.close),
                      style: AppTheme.label(color: c.textMuted),
                    ),
                  ),
                ),
              ),
              if (hint.canApply)
                Flexible(
                  child: TextButton(
                    key: const ValueKey('apply-hint'),
                    onPressed: onApply,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        context.s.upper(
                          hint.kind == HintKind.wrongCell
                              ? context.s.clearCell
                              : context.s.applyHint,
                        ),
                        style: AppTheme.label(color: c.cyan),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
