import 'package:material_ui/material_ui.dart';

import '../../core/model.dart';
import '../../game/hints.dart';
import '../hint_text.dart';
import '../strings.dart';

/// Explains the current hint under the board, with buttons to apply or
/// dismiss it.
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
    final theme = Theme.of(context);
    final mistake =
        hint.kind == HintKind.ruleBroken || hint.kind == HintKind.wrongCell;
    return Card(
      key: const ValueKey('hint-panel'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              mistake ? Strings.hintMistakeTitle : Strings.hintTitle,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(hintText(hint, puzzle), style: theme.textTheme.bodyMedium),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onClose, child: const Text(Strings.close)),
                if (hint.canApply)
                  FilledButton.tonal(
                    key: const ValueKey('apply-hint'),
                    onPressed: onApply,
                    child: Text(hint.kind == HintKind.wrongCell
                        ? Strings.clearCell
                        : Strings.applyHint),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
