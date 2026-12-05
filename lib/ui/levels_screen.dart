import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/levels.dart';
import '../game/game_controller.dart';
import '../game/level_records.dart';
import '../game/progress.dart';
import 'app.dart';
import 'game_screen.dart';
import 'loading_screen.dart';
import 'sound.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';

/// How many locked levels after the current one the list shows (faded), as
/// a glimpse of what comes next.
const lockedPreview = 3;

/// Every level the player has unlocked as a grid of numbered tiles: solved
/// ones ticked, challenges marked with ✦, the current one outlined. Opens
/// scrolled to the current level; tapping a tile shows that level's records
/// and lets the player play it again.
class LevelsScreen extends ConsumerStatefulWidget {
  const LevelsScreen({super.key});

  @override
  ConsumerState<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends ConsumerState<LevelsScreen> {
  static const _columns = 5;
  static const _tileHeight = 64.0;
  static const _spacing = 10.0;

  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    // Bring the current level's row to the middle once the grid is laid out.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      final current = ref.read(progressProvider).currentLevel;
      final row = (current - 1) ~/ _columns;
      final position = _scroll.position;
      final target =
          row * (_tileHeight + _spacing) -
          position.viewportDimension / 2 +
          _tileHeight / 2;
      _scroll.jumpTo(target.clamp(0, position.maxScrollExtent));
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final current = ref.watch(progressProvider).currentLevel;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Row(
                    children: [
                      IconButton(
                        key: const ValueKey('levels-back'),
                        tooltip: context.s.back,
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: Icon(Icons.chevron_left, color: c.textMuted),
                      ),
                      Expanded(
                        child: Text(
                          context.s.upper(context.s.levels),
                          textAlign: TextAlign.center,
                          style: AppTheme.text(
                            size: 18,
                            weight: 300,
                            spacing: 0.15,
                            color: c.textStrong,
                          ),
                        ),
                      ),
                      // Balances the back button so the title stays centred.
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.builder(
                    key: const ValueKey('levels-grid'),
                    controller: _scroll,
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: _columns,
                          mainAxisExtent: _tileHeight,
                          mainAxisSpacing: _spacing,
                          crossAxisSpacing: _spacing,
                        ),
                    itemCount: current + lockedPreview,
                    itemBuilder: (context, index) {
                      final level = index + 1;
                      return _LevelTile(
                        level: level,
                        solved: level < current,
                        current: level == current,
                        locked: level > current,
                        onTap: () => showLevelDialog(context, ref, level),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One numbered tile of the level grid.
class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.level,
    required this.solved,
    required this.current,
    required this.locked,
    required this.onTap,
  });

  final int level;
  final bool solved;
  final bool current;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final challenge = isChallengeLevel(level);
    final shape = BorderRadius.circular(14);
    return Opacity(
      opacity: locked ? 0.35 : 1,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: ValueKey('level-tile-$level'),
          borderRadius: shape,
          onTap: locked ? null : onTap,
          child: Ink(
            decoration: BoxDecoration(
              color: current ? c.cyan.withValues(alpha: 0.10) : c.glassFill,
              borderRadius: shape,
              border: Border.all(
                color: current ? c.cyanBorder : c.glassBorder,
                width: current ? 1.5 : 1,
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      '$level',
                      style: AppTheme.monoText(
                        size: 17,
                        color: current
                            ? c.cyan
                            : (challenge ? c.purple : c.textStrong),
                      ),
                    ),
                  ),
                ),
                if (challenge)
                  PositionedDirectional(
                    top: 4,
                    start: 6,
                    child: Icon(Icons.auto_awesome, size: 11, color: c.purple),
                  ),
                if (solved)
                  PositionedDirectional(
                    bottom: 4,
                    end: 5,
                    child: Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: c.emerald,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Shows [level]'s records (if any) with a button that plays it, or continues
/// it when it is the unfinished level.
Future<void> showLevelDialog(
  BuildContext context,
  WidgetRef ref,
  int level,
) => showDialog<void>(
  context: context,
  builder: (dialogContext) {
    final c = dialogContext.colors;
    final record = ref.read(levelRecordsProvider)[level];
    final solved = level < ref.read(progressProvider).currentLevel;
    final game = ref.read(gameControllerProvider);
    final unfinishedHere = game != null && !game.isWon && game.level == level;
    final rows = record == null
        ? null
        : [
            (
              Icons.timer_outlined,
              context.s.recordTime,
              formatDuration(record.bestTime),
              c.cyan,
            ),
            (
              Icons.tag,
              context.s.recordMoves,
              '${record.fewestMoves}',
              c.purple,
            ),
            (
              Icons.auto_awesome,
              context.s.recordNoHints,
              record.solvedWithoutHints ? context.s.yes : context.s.no,
              c.emerald,
            ),
          ];
    return AlertDialog(
      key: const ValueKey('level-dialog'),
      title: Row(
        children: [
          Expanded(
            child: Text(
              context.s.upper(context.s.level(level)),
              style: AppTheme.text(
                size: 18,
                weight: 300,
                spacing: 0.15,
                color: c.textStrong,
              ),
            ),
          ),
          if (isChallengeLevel(level))
            Icon(Icons.auto_awesome, size: 18, color: c.purple),
        ],
      ),
      content: SizedBox(
        width: 320,
        child: rows == null
            ? Text(
                solved ? context.s.levelNoRecord : context.s.levelNotSolved,
                style: AppTheme.text(weight: 300, color: c.textMuted),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final (icon, label, value, color) in rows)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: c.glassFill,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: c.glassBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(icon, size: 16, color: c.textMuted),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              label,
                              style: AppTheme.text(weight: 300, color: c.text),
                            ),
                          ),
                          Text(
                            value,
                            style: AppTheme.monoText(size: 15, color: color),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(
            context.s.cancel,
            style: AppTheme.text(color: c.textMuted),
          ),
        ),
        TextButton(
          key: const ValueKey('level-play'),
          onPressed: () {
            Navigator.of(dialogContext).pop();
            playLevel(context, ref, level);
          },
          child: Text(
            unfinishedHere ? context.s.continueGame : context.s.play,
            style: AppTheme.text(weight: 500, color: c.cyan),
          ),
        ),
      ],
    );
  },
);

/// Opens [level] in the game screen. Continues it if it is the unfinished
/// level; if another level is unfinished, asks first, because starting a
/// level discards the unfinished one. Replaying an old level never moves
/// progress back.
Future<void> playLevel(BuildContext context, WidgetRef ref, int level) async {
  final controller = ref.read(gameControllerProvider.notifier);
  final navigator = Navigator.of(context);
  final game = ref.read(gameControllerProvider);
  final unfinished = game != null && !game.isWon;
  playSfx(ref, Sfx.click);
  if (unfinished && game.level == level) {
    controller.resume();
    navigator.push(fadeRoute<void>(const GameScreen()));
    return;
  }
  if (unfinished) {
    final ok = await _confirmAbandon(context, game.level, level);
    if (!ok || !context.mounted) return;
  }
  openLevel(navigator, level);
}

/// Asks whether to drop unfinished level [unfinished] for [next].
Future<bool> _confirmAbandon(
  BuildContext context,
  int unfinished,
  int next,
) async {
  final answer = await showDialog<bool>(
    context: context,
    builder: (context) {
      final c = context.colors;
      return AlertDialog(
        key: const ValueKey('abandon-dialog'),
        title: Text(
          context.s.upper(context.s.abandonTitle),
          style: AppTheme.text(
            size: 18,
            weight: 300,
            spacing: 0.15,
            color: c.textStrong,
          ),
        ),
        content: Text(
          context.s.abandonBody(unfinished, next),
          style: AppTheme.text(weight: 300, color: c.text),
        ),
        actions: [
          TextButton(
            key: const ValueKey('abandon-no'),
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.s.no, style: AppTheme.text(color: c.textMuted)),
          ),
          TextButton(
            key: const ValueKey('abandon-yes'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.s.yes, style: AppTheme.text(color: c.rose)),
          ),
        ],
      );
    },
  );
  return answer ?? false;
}
