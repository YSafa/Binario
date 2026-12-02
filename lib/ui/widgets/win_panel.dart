import 'package:material_ui/material_ui.dart';

import '../strings.dart';

/// Shown over the board when the level is solved.
class WinPanel extends StatelessWidget {
  const WinPanel({
    super.key,
    required this.level,
    required this.onNext,
    this.details = const [],
  });

  final int level;

  /// Starts the next level.
  final VoidCallback onNext;

  /// Extra lines such as the solve time, shown under the title.
  final List<String> details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(Strings.winTitle, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(Strings.winBody(level), style: theme.textTheme.titleMedium),
            for (final line in details) ...[
              const SizedBox(height: 4),
              Text(line, style: theme.textTheme.bodyLarge),
            ],
            const SizedBox(height: 20),
            FilledButton(
              key: const ValueKey('next-level'),
              onPressed: onNext,
              child: const Text(Strings.nextLevel),
            ),
          ],
        ),
      ),
    );
  }
}
