import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/game_controller.dart';
import '../game/progress.dart';
import '../game/settings.dart';
import 'app.dart';
import 'daily_ui.dart';
import 'game_screen.dart';
import 'leaderboard_screen.dart';
import 'levels_screen.dart';
import 'loading_screen.dart';
import 'shop_screen.dart';
import 'sound.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'tutorial_screen.dart';
import 'widgets/dust_counter.dart';
import 'widgets/glass.dart';
import 'widgets/rule_list.dart';
import 'widgets/settings_dialog.dart';
import 'widgets/stats_card.dart';
import 'widgets/streak_counter.dart';

/// Main menu in the style of the design: sparkle, gradient title, a glowing
/// pill button that plays or continues the current level, the rules and the
/// player's statistics.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final progress = ref.watch(progressProvider);
    final game = ref.watch(gameControllerProvider);
    final unfinished = game != null && !game.isWon;
    final level = unfinished ? game.level : progress.currentLevel;

    void open() {
      playSfx(ref, Sfx.click);
      final controller = ref.read(gameControllerProvider.notifier);
      final navigator = Navigator.of(context);
      if (unfinished) {
        controller.resume();
        navigator.push(fadeRoute<void>(const GameScreen()));
        return;
      }
      // Until the tutorial is finished or skipped once, it comes before the
      // next level (also for players who updated mid-way).
      if (!ref.read(settingsProvider).tutorialDone) {
        navigator.push(
          fadeRoute<void>(
            TutorialScreen(
              onDone: () {
                openLevel(navigator, level, replace: true);
              },
            ),
          ),
        );
        return;
      }
      openLevel(navigator, level);
    }

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: _Entrance(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          size: 32,
                          color: c.cyan.withValues(alpha: 0.5),
                        ),
                        const SizedBox(height: 16),
                        const FittedBox(
                          fit: BoxFit.scaleDown,
                          child: GradientTitle(appTitle, size: 42),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          context.s.upper(context.s.subtitle),
                          textAlign: TextAlign.center,
                          style: AppTheme.text(
                            size: 12,
                            weight: 300,
                            spacing: 0.25,
                            color: c.subtitle,
                          ),
                        ),
                        const SizedBox(height: 48),
                        // The daily button sits under "play", as wide.
                        IntrinsicWidth(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _PlayButton(
                                label: unfinished
                                    ? context.s.continueLevel(level)
                                    : context.s.playLevel(level),
                                onPressed: open,
                              ),
                              const SizedBox(height: 12),
                              DailyMenuButton(
                                onPressed: () => openDaily(context, ref),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        // A fixed 2 + 2 + 1 layout, so the buttons stay in
                        // place whatever the language's text lengths.
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 340),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  _MenuButton(
                                    icon: Icons.help_outline,
                                    label: context.s.howToPlay,
                                    onPressed: () => showRulesDialog(context),
                                  ),
                                  _MenuButton(
                                    key: const ValueKey('levels-button'),
                                    icon: Icons.grid_view_rounded,
                                    label: context.s.levels,
                                    onPressed: () => Navigator.of(context).push(
                                      fadeRoute<void>(const LevelsScreen()),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  _MenuButton(
                                    key: const ValueKey('shop-button'),
                                    icon: Icons.storefront_outlined,
                                    label: context.s.shop,
                                    onPressed: () => Navigator.of(
                                      context,
                                    ).push(fadeRoute<void>(const ShopScreen())),
                                  ),
                                  _MenuButton(
                                    key: const ValueKey('inventory-button'),
                                    icon: Icons.checkroom_outlined,
                                    label: context.s.inventory,
                                    onPressed: () => Navigator.of(context).push(
                                      fadeRoute<void>(
                                        const ShopScreen(inventory: true),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  _MenuButton(
                                    key: const ValueKey('stats-button'),
                                    icon: Icons.bar_chart_rounded,
                                    label: context.s.statsTitle,
                                    onPressed: () =>
                                        showStatsDialog(context, progress),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const PositionedDirectional(
              top: 16,
              start: 16,
              child: Row(
                children: [DustCounter(), SizedBox(width: 8), StreakCounter()],
              ),
            ),
            PositionedDirectional(
              top: 8,
              end: 8,
              child: Row(
                children: [
                  IconButton(
                    key: const ValueKey('home-leaderboard'),
                    tooltip: context.s.leaderboard,
                    icon: Icon(Icons.emoji_events_outlined, color: c.textMuted),
                    onPressed: () {
                      playSfx(ref, Sfx.click);
                      Navigator.of(context)
                          .push(fadeRoute<void>(const LeaderboardScreen()));
                    },
                  ),
                  IconButton(
                    key: const ValueKey('home-settings'),
                    tooltip: context.s.settings,
                    icon: Icon(Icons.settings_outlined, color: c.textMuted),
                    onPressed: () => showSettingsDialog(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The big rounded "play" button with a play icon and widely spaced caps.
class _PlayButton extends StatefulWidget {
  const _PlayButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  State<_PlayButton> createState() => _PlayButtonState();
}

class _PlayButtonState extends State<_PlayButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        scale: _hover ? 1.02 : 1,
        duration: const Duration(milliseconds: 200),
        child: GlassCard(
          key: const ValueKey('play-button'),
          radius: 999,
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
          onTap: widget.onPressed,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.play_arrow_rounded,
                color: c.cyan,
                size: 24,
                shadows: [
                  Shadow(color: c.cyan.withValues(alpha: 0.5), blurRadius: 8),
                ],
              ),
              const SizedBox(width: 14),
              // Shrinks instead of overflowing for long labels on narrow
              // phones ("DEVAM ET · BÖLÜM 128").
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    context.s.upper(widget.label),
                    style: AppTheme.text(
                      size: 14,
                      weight: 500,
                      spacing: 0.2,
                      color: c.textStrong,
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
}

/// Fades and zooms its child in once (the menu's entrance animation).
class _Entrance extends StatelessWidget {
  const _Entrance({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: const Duration(milliseconds: 500),
    curve: const Cubic(0.22, 1, 0.36, 1),
    builder: (context, t, child) => Opacity(
      opacity: t,
      child: Transform.scale(scale: 0.95 + 0.05 * t, child: child),
    ),
    child: child,
  );
}

/// Shows the rules of the game.
Future<void> showRulesDialog(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) {
    final c = context.colors;
    return AlertDialog(
      title: Text(
        context.s.upper(context.s.howToPlay),
        style: AppTheme.text(
          size: 18,
          weight: 300,
          spacing: 0.15,
          color: c.textStrong,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RuleList(context.s.rules),
            RuleHeading(context.s.helpersAndRewards),
            RuleList(
              context.s.helperRules,
              key: const ValueKey('rules-helpers'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          key: const ValueKey('open-tutorial'),
          onPressed: () {
            final navigator = Navigator.of(context);
            navigator.pop();
            navigator.push(fadeRoute<void>(const TutorialScreen()));
          },
          child: Text(
            context.s.openTutorial,
            style: AppTheme.text(color: c.textMuted),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.s.ok, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  },
);

/// One of the main menu's small text buttons. It takes an equal share of its
/// row and shrinks a long label instead of wrapping, so the menu keeps the
/// same layout in every language.
class _MenuButton extends StatelessWidget {
  const _MenuButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: TextButton(
        onPressed: onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: c.textMuted),
              const SizedBox(width: 8),
              Text(label, style: AppTheme.text(size: 14, color: c.textMuted)),
            ],
          ),
        ),
      ),
    );
  }
}
