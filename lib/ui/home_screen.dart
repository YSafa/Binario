import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../game/game_controller.dart';
import '../game/progress.dart';
import '../game/settings.dart';
import 'app.dart';
import 'game_screen.dart';
import 'levels_screen.dart';
import 'loading_screen.dart';
import 'shop_screen.dart';
import 'sound.dart';
import 'strings.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'tutorial_screen.dart';
import 'widgets/dust_counter.dart';
import 'widgets/glass.dart';
import 'widgets/settings_dialog.dart';
import 'widgets/stats_card.dart';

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
                          child: GradientTitle(Strings.appTitle, size: 42),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          Strings.upper(Strings.subtitle),
                          textAlign: TextAlign.center,
                          style: AppTheme.text(
                            size: 12,
                            weight: 300,
                            spacing: 0.25,
                            color: c.subtitle,
                          ),
                        ),
                        const SizedBox(height: 48),
                        _PlayButton(
                          label: unfinished
                              ? Strings.continueLevel(level)
                              : Strings.playLevel(level),
                          onPressed: open,
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          children: [
                            TextButton.icon(
                              onPressed: () => showRulesDialog(context),
                              icon: Icon(
                                Icons.help_outline,
                                size: 18,
                                color: c.textMuted,
                              ),
                              label: Text(
                                Strings.howToPlay,
                                style: AppTheme.text(
                                  size: 14,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              key: const ValueKey('levels-button'),
                              onPressed: () => Navigator.of(context)
                                  .push(fadeRoute<void>(const LevelsScreen())),
                              icon: Icon(
                                Icons.grid_view_rounded,
                                size: 18,
                                color: c.textMuted,
                              ),
                              label: Text(
                                Strings.levels,
                                style: AppTheme.text(
                                  size: 14,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              key: const ValueKey('shop-button'),
                              onPressed: () => Navigator.of(
                                context,
                              ).push(fadeRoute<void>(const ShopScreen())),
                              icon: Icon(
                                Icons.storefront_outlined,
                                size: 18,
                                color: c.textMuted,
                              ),
                              label: Text(
                                Strings.shop,
                                style: AppTheme.text(
                                  size: 14,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              key: const ValueKey('inventory-button'),
                              onPressed: () => Navigator.of(context).push(
                                fadeRoute<void>(
                                  const ShopScreen(inventory: true),
                                ),
                              ),
                              icon: Icon(
                                Icons.checkroom_outlined,
                                size: 18,
                                color: c.textMuted,
                              ),
                              label: Text(
                                Strings.inventory,
                                style: AppTheme.text(
                                  size: 14,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                            TextButton.icon(
                              key: const ValueKey('stats-button'),
                              onPressed: () =>
                                  showStatsDialog(context, progress),
                              icon: Icon(
                                Icons.bar_chart_rounded,
                                size: 18,
                                color: c.textMuted,
                              ),
                              label: Text(
                                Strings.statsTitle,
                                style: AppTheme.text(
                                  size: 14,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const Positioned(top: 16, left: 16, child: DustCounter()),
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                key: const ValueKey('home-settings'),
                tooltip: Strings.settings,
                icon: Icon(Icons.settings_outlined, color: c.textMuted),
                onPressed: () => showSettingsDialog(context),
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
                    Strings.upper(widget.label),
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
        Strings.upper(Strings.howToPlay),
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
            for (final rule in Strings.rules)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6, right: 10),
                      child: Icon(Icons.circle, size: 6, color: c.cyan),
                    ),
                    Expanded(
                      child: Text(
                        rule,
                        style: AppTheme.text(
                          size: 14,
                          weight: 300,
                          color: c.text,
                        ),
                      ),
                    ),
                  ],
                ),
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
            Strings.openTutorial,
            style: AppTheme.text(color: c.textMuted),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(Strings.ok, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  },
);
