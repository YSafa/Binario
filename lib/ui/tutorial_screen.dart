import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/game_state.dart';
import '../game/settings.dart';
import '../game/tutorial.dart';
import 'sound.dart';
import 'strings.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/board_view.dart';
import 'widgets/glass.dart';

/// Interactive tutorial: one rule per step on a hand-made board. The glowing
/// cell must be filled correctly to move on; other cells ignore taps.
///
/// [onDone] runs after the last step or a skip (e.g. to start level 1);
/// without it the screen just closes.
class TutorialScreen extends ConsumerStatefulWidget {
  const TutorialScreen({super.key, this.onDone});

  final VoidCallback? onDone;

  @override
  ConsumerState<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends ConsumerState<TutorialScreen> {
  /// Pause after a correct move before the next lesson appears.
  static const advanceDelay = Duration(milliseconds: 700);

  final _tutorial = Tutorial();
  late Board _board = _tutorial.startBoard();
  int _index = 0;
  bool _wrong = false;
  bool _solved = false;
  Timer? _advance;

  TutorialStep get _step => _tutorial.steps[_index];

  @override
  void dispose() {
    _advance?.cancel();
    super.dispose();
  }

  void _tap(CellPosition pos) {
    final step = _step;
    if (_solved || step.target != pos) return;
    final next = nextSymbolOnTap(_board[pos]);
    playSfx(ref, Sfx.move);
    setState(() {
      _board = _board.withSymbol(pos, next);
      _solved = next == step.symbol;
      _wrong = !_solved && next != CellSymbol.empty;
    });
    if (_solved) {
      _advance = Timer(advanceDelay, () {
        if (!mounted) return;
        setState(() {
          _index++;
          _solved = false;
          _wrong = false;
        });
        if (_step.kind == TutorialStepKind.finish) playSfx(ref, Sfx.win);
      });
    }
  }

  void _finish() {
    playSfx(ref, Sfx.click);
    ref.read(settingsProvider.notifier).markTutorialDone();
    if (widget.onDone != null) {
      widget.onDone!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final step = _step;
    final key = step.kind.name;
    final last = step.kind == TutorialStepKind.finish;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Row(
                  children: [
                    const SizedBox(width: 64),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            Strings.upper(Strings.tutorial),
                            style: AppTheme.label(size: 13, color: c.textMuted),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            Strings.tutorialProgress(
                              _index + 1,
                              _tutorial.steps.length,
                            ),
                            key: const ValueKey('tutorial-progress'),
                            style: AppTheme.monoText(size: 14, color: c.amber),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 64,
                      child: last
                          ? null
                          : TextButton(
                              key: const ValueKey('tutorial-skip'),
                              onPressed: _finish,
                              child: Text(
                                Strings.skip,
                                style: AppTheme.text(color: c.textMuted),
                              ),
                            ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: GlassCard(
                    key: ValueKey('tutorial-step-$key'),
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Strings.upper(Strings.tutorialTitles[key]!),
                          style: AppTheme.label(size: 13, color: c.cyan),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          Strings.tutorialBodies[key]!,
                          style: AppTheme.text(
                            size: 15,
                            weight: 300,
                            height: 1.45,
                            color: c.text,
                          ),
                        ),
                        if (_wrong || _solved) ...[
                          const SizedBox(height: 10),
                          Text(
                            _solved ? Strings.tutorialWell : Strings.tutorialWrong,
                            key: const ValueKey('tutorial-feedback'),
                            style: AppTheme.text(
                              size: 14,
                              weight: 500,
                              color: _solved ? c.emerald : c.amber,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                BoardView(
                  puzzle: _tutorial.puzzle,
                  board: _board,
                  hintTarget: _solved ? null : step.target,
                  hintReasons: step.highlight,
                  onCellTap: last ? null : _tap,
                ),
                if (last) ...[
                  const SizedBox(height: 24),
                  OutlinedButton.icon(
                    key: const ValueKey('tutorial-start'),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: c.cyan.withValues(alpha: 0.10),
                      side: BorderSide(color: c.cyanBorder),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: _finish,
                    iconAlignment: IconAlignment.end,
                    icon: Icon(Icons.arrow_forward, size: 20, color: c.cyan),
                    label: Text(
                      Strings.upper(Strings.start),
                      style: AppTheme.text(
                        size: 15,
                        weight: 500,
                        spacing: 0.12,
                        color: c.textStrong,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
