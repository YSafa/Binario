import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/model.dart';
import '../game/economy.dart';
import '../game/game_state.dart';
import '../game/settings.dart';
import '../game/tutorial.dart';
import 'sound.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/board_view.dart';
import 'widgets/glass.dart';
import 'widgets/helper_shop.dart';
import 'widgets/rule_list.dart';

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

  /// Whether the step's helper was pressed (steps that teach one).
  bool _helperUsed = false;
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
    // A helper lesson: the helper comes first.
    if (step.helper != null && !_helperUsed) return;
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
          _helperUsed = false;
          // The next lesson's mistakes appear; the end shows the full board.
          _step.wrong.forEach((p, s) => _board = _board.withSymbol(p, s));
          if (_step.kind == TutorialStepKind.finish) {
            _board = _tutorial.solution;
          }
        });
        if (_step.kind == TutorialStepKind.finish) playSfx(ref, Sfx.win);
      });
    }
  }

  /// Presses [helper]: only the one the lesson teaches works. Undo takes
  /// back the wrong symbol, "Hatasız" all of the lesson's mistakes.
  void _useHelper(Helper helper) {
    final step = _step;
    if (step.helper != helper || _helperUsed) return;
    playSfx(ref, Sfx.click);
    setState(() {
      _helperUsed = true;
      if (helper != Helper.hint) {
        for (final p in step.wrong.keys) {
          _board = _board.withSymbol(p, CellSymbol.empty);
        }
      }
    });
  }

  /// Cells holding a symbol that is not the solution's.
  Set<CellPosition> get _mistakes => {
    for (final p in _board.positions)
      if (_board[p] != CellSymbol.empty && _board[p] != _tutorial.solution[p])
        p,
  };

  Future<void> _finish() async {
    playSfx(ref, Sfx.click);
    ref.read(settingsProvider.notifier).markTutorialDone();
    // What the helpers give each level, once, before playing.
    await showHelperRulesDialog(context);
    if (!mounted) return;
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
                            context.s.upper(context.s.tutorial),
                            style: AppTheme.label(size: 13, color: c.textMuted),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            context.s.tutorialProgress(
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
                                context.s.skip,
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
                          context.s.upper(context.s.tutorialTitle(key)),
                          style: AppTheme.label(size: 13, color: c.cyan),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _helperUsed
                              ? context.s.tutorialAfter(key) ??
                                    context.s.tutorialBody(key)
                              : context.s.tutorialBody(key),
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
                            _solved
                                ? context.s.tutorialWell
                                : context.s.tutorialWrong,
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
                  // In a helper lesson the target glows once the helper
                  // was pressed (the hint "shows" it).
                  hintTarget: _solved || (step.helper != null && !_helperUsed)
                      ? null
                      : step.target,
                  hintReasons: step.helper == Helper.hint && !_helperUsed
                      ? const {}
                      : step.highlight,
                  errorCells: _mistakes,
                  onCellTap: last ? null : _tap,
                ),
                if (!last) ...[
                  const SizedBox(height: 20),
                  // The game's helper buttons; only the one this lesson
                  // teaches can be pressed.
                  Row(
                    children: [
                      for (final helper in Helper.values) ...[
                        if (helper != Helper.hint) const SizedBox(width: 10),
                        Expanded(
                          child: ActionButton(
                            key: ValueKey('tutorial-${helper.name}'),
                            icon: helperIcon(helper),
                            label: context.s.helper(helper),
                            variant: step.helper == helper && !_helperUsed
                                ? ActionVariant.primary
                                : ActionVariant.normal,
                            onPressed: step.helper == helper && !_helperUsed
                                ? () => _useHelper(helper)
                                : null,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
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
                      context.s.upper(context.s.start),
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
