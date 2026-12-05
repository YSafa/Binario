import 'package:material_ui/material_ui.dart';

import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// A list of rules, one dot per line (rules window, helper info).
class RuleList extends StatelessWidget {
  const RuleList(this.rules, {super.key});

  final List<String> rules;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final rule in rules)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 6, end: 10),
                  child: Icon(Icons.circle, size: 6, color: c.cyan),
                ),
                Expanded(
                  child: Text(
                    rule,
                    style: AppTheme.text(size: 14, weight: 300, color: c.text),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A section title inside the rules window.
class RuleHeading extends StatelessWidget {
  const RuleHeading(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6, bottom: 12),
    child: Text(
      context.s.upper(text),
      style: AppTheme.label(size: 12, color: context.colors.cyan),
    ),
  );
}

/// What the helpers give and cost ([AppStrings.helperRules]), shown once when
/// the tutorial ends or is skipped.
Future<void> showHelperRulesDialog(BuildContext context) => showDialog<void>(
  context: context,
  builder: (context) {
    final c = context.colors;
    return AlertDialog(
      key: const ValueKey('helper-rules'),
      title: Text(
        context.s.upper(context.s.helpersAndRewards),
        style: AppTheme.text(
          size: 18,
          weight: 300,
          spacing: 0.15,
          color: c.textStrong,
        ),
      ),
      content: SingleChildScrollView(child: RuleList(context.s.helperRules)),
      actions: [
        TextButton(
          key: const ValueKey('helper-rules-ok'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.s.ok, style: AppTheme.text(color: c.cyan)),
        ),
      ],
    );
  },
);
