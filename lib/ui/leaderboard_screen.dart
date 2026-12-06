import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/daily.dart';
import '../game/daily_controller.dart';
import '../game/daily_service.dart';
import '../game/economy.dart';
import 'daily_ui.dart';
import 'l10n.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/glass.dart';

/// The daily leaderboard: a note that days change at 00:00 UTC, "today" and
/// "yesterday" tabs, the top five and the player's own row under them.
class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key, this.yesterday = false});

  /// Opens on the "yesterday" tab.
  final bool yesterday;

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  late bool _yesterday = widget.yesterday;
  late Future<DailyLeaderboard> _board = _load();

  Future<DailyLeaderboard> _load() {
    final daily = ref.read(dailyProvider.notifier);
    final today = daily.today;
    return daily.leaderboard(_yesterday ? today.previous : today);
  }

  void _show({required bool yesterday}) {
    if (yesterday == _yesterday) return;
    setState(() {
      _yesterday = yesterday;
      _board = _load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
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
                    IconButton(
                      key: const ValueKey('leaderboard-back'),
                      tooltip: context.s.back,
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: Icon(Icons.chevron_left, color: c.textMuted),
                    ),
                    Expanded(
                      child: Text(
                        context.s.upper(context.s.leaderboard),
                        textAlign: TextAlign.center,
                        style: AppTheme.text(
                          size: 18,
                          weight: 300,
                          spacing: 0.15,
                          color: c.textStrong,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  context.s.leaderboardNote,
                  key: const ValueKey('leaderboard-note'),
                  textAlign: TextAlign.center,
                  style: AppTheme.text(size: 12, color: c.textMuted),
                ),
                const SizedBox(height: 16),
                SegmentedButton<bool>(
                  key: const ValueKey('leaderboard-tabs'),
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                      value: false,
                      label: Text(context.s.leaderboardToday),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text(context.s.leaderboardYesterday),
                    ),
                  ],
                  selected: {_yesterday},
                  onSelectionChanged: (s) => _show(yesterday: s.first),
                ),
                const SizedBox(height: 16),
                FutureBuilder<DailyLeaderboard>(
                  future: _board,
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      final error = snapshot.error;
                      return _Message(
                        error is DailyException
                            ? dailyProblemText(
                                context,
                                error.problem,
                                error.detail,
                              )
                            : context.s.dailyFailed,
                      );
                    }
                    final board = snapshot.data;
                    if (board == null) {
                      return const Padding(
                        padding: EdgeInsets.all(32),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return LeaderboardList(board: board);
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  context.s.leaderboardPrizes(
                    Economy.dailyPrizes[0],
                    Economy.dailyPrizes[1],
                    Economy.dailyPrizes[2],
                  ),
                  textAlign: TextAlign.center,
                  style: AppTheme.text(size: 12, color: c.amber),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The top rows of a [DailyLeaderboard] and, unless the player is among
/// them, the player's own row under a gap. Says so when nobody solved it
/// yet or the player did not.
class LeaderboardList extends StatelessWidget {
  const LeaderboardList({super.key, required this.board});

  final DailyLeaderboard board;

  @override
  Widget build(BuildContext context) {
    final me = board.me;
    final meShown = me != null && board.top.any((e) => e.isMe);
    return GlassCard(
      key: const ValueKey('leaderboard-list'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (board.top.isEmpty)
            _Message(context.s.leaderboardEmpty)
          else
            for (final e in board.top) _Row(entry: e),
          if (me != null && !meShown) ...[const _Gap(), _Row(entry: me)],
          if (me == null && board.top.isNotEmpty) ...[
            const _Gap(),
            _Message(context.s.leaderboardNotPlayed),
          ],
        ],
      ),
    );
  }
}

/// One leaderboard row: place, name, time; the player's own row stands out.
class _Row extends StatelessWidget {
  const _Row({required this.entry});

  final DailyEntry entry;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final medal = switch (entry.rank) {
      1 => c.amber,
      2 => c.textStrong,
      3 => c.purple,
      _ => c.textMuted,
    };
    final mine = entry.isMe;
    return Container(
      key: ValueKey(mine ? 'leaderboard-me' : 'leaderboard-${entry.rank}'),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: mine
          ? BoxDecoration(
              color: c.cyan.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: c.cyanBorder),
            )
          : null,
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              '${entry.rank}.',
              style: AppTheme.monoText(size: 15, color: medal),
            ),
          ),
          Expanded(
            child: Text(
              entry.name,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.text(
                size: 15,
                weight: mine ? 500 : 400,
                color: mine ? c.textStrong : c.text,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            formatDuration(Duration(seconds: entry.result.seconds)),
            style: AppTheme.monoText(size: 15, color: c.cyan),
          ),
        ],
      ),
    );
  }
}

class _Gap extends StatelessWidget {
  const _Gap();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Center(
      child: Text(
        '⋮',
        style: AppTheme.text(size: 16, color: context.colors.textMuted),
      ),
    ),
  );
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppTheme.text(size: 14, color: context.colors.textMuted),
    ),
  );
}

/// The leaderboard of [day] for the daily win screen. Loaded once the
/// player's result is known, and again whenever it changes.
class DailyDayLeaderboard extends ConsumerStatefulWidget {
  const DailyDayLeaderboard({super.key, required this.day});

  final DailyDay day;

  @override
  ConsumerState<DailyDayLeaderboard> createState() =>
      _DailyDayLeaderboardState();
}

class _DailyDayLeaderboardState extends ConsumerState<DailyDayLeaderboard> {
  Future<DailyLeaderboard>? _board;

  @override
  void initState() {
    super.initState();
    if (ref.read(dailyProvider).resultOf(widget.day) != null) _load();
  }

  void _load() => _board = ref
      .read(dailyProvider.notifier)
      .leaderboard(widget.day)
      // Shown as nothing when it fails; the player's row is above anyway.
      .catchError(
        (Object _) => DailyLeaderboard(day: widget.day, top: [], players: 0),
      );

  @override
  Widget build(BuildContext context) {
    ref.listen(
      dailyProvider.select((s) => s.resultOf(widget.day)),
      (_, _) => setState(_load),
    );
    final board = _board;
    if (board == null) return const SizedBox.shrink();
    return FutureBuilder<DailyLeaderboard>(
      future: board,
      builder: (context, snapshot) {
        final data = snapshot.data;
        if (data == null || data.top.isEmpty) return const SizedBox.shrink();
        return LeaderboardList(board: data);
      },
    );
  }
}
