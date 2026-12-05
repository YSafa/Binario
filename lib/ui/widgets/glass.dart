import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Frosted-glass panel of the design (`GlassCard`): translucent fill, thin
/// light border, soft shadow and a blur of whatever is behind it.
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 16,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final shape = BorderRadius.circular(radius);
    Widget content = Padding(padding: padding, child: child);
    if (onTap != null) {
      content = Material(
        type: MaterialType.transparency,
        child: InkWell(onTap: onTap, borderRadius: shape, child: content),
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          BoxShadow(
            color: colors.glassShadow,
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            decoration: BoxDecoration(
              color: colors.glassFill,
              borderRadius: shape,
              border: Border.all(color: colors.glassBorder),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}

/// Colour variants of [ActionButton].
enum ActionVariant { normal, primary, danger, success }

/// The design's toolbar button: glass background, coloured outline, icon
/// and a small upper-case label; shrinks slightly while pressed.
class ActionButton extends StatefulWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.variant = ActionVariant.normal,
    this.badge,
    this.large = false,
  });

  final IconData icon;
  final String label;

  /// `null` disables the button.
  final VoidCallback? onPressed;
  final ActionVariant variant;

  /// Optional small tag on the top right corner (e.g. a price).
  final Widget? badge;

  /// A taller button with a bigger icon and label, for the main actions.
  final bool large;

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (fg, border) = switch (widget.variant) {
      ActionVariant.normal => (colors.textMuted, colors.glassBorder),
      ActionVariant.primary => (colors.cyan, colors.cyanBorder),
      ActionVariant.danger => (colors.rose, colors.roseBorder),
      ActionVariant.success => (colors.emerald, colors.cyanBorder),
    };
    final enabled = widget.onPressed != null;
    final button = Opacity(
      opacity: enabled ? 1 : 0.5,
      child: GestureDetector(
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onPressed,
        child: AnimatedScale(
          scale: _pressed ? 0.97 : 1,
          duration: const Duration(milliseconds: 120),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 8,
              vertical: widget.large ? 20 : 14,
            ),
            decoration: BoxDecoration(
              color: colors.glassFill,
              borderRadius: BorderRadius.circular(widget.large ? 16 : 12),
              border: Border.all(color: border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: widget.large ? 26 : 18, color: fg),
                SizedBox(width: widget.large ? 10 : 6),
                // Shrink rather than cut the label on narrow phones.
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      context.s.upper(widget.label),
                      softWrap: false,
                      style: AppTheme.label(
                        size: widget.large ? 15 : 11,
                        color: fg,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final badge = widget.badge;
    if (badge == null) return button;
    return Stack(
      // Keep the width the parent gives (e.g. Expanded) for the button.
      fit: StackFit.passthrough,
      clipBehavior: Clip.none,
      children: [
        button,
        PositionedDirectional(top: -9, end: -4, child: badge),
      ],
    );
  }
}

/// A rounded glass "pill" with a small label and a monospaced value, as in
/// the design's status bar (TIME 01:23).
class StatPill extends StatelessWidget {
  const StatPill({
    super.key,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  final String label;
  final Widget value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GlassCard(
      radius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      // Scales down rather than overflowing on very narrow phones.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.s.upper(label),
              style: AppTheme.label(size: 11, color: colors.textMuted),
            ),
            const SizedBox(width: 10),
            DefaultTextStyle(
              style: AppTheme.monoText(size: 14, color: valueColor),
              child: value,
            ),
          ],
        ),
      ),
    );
  }
}

/// The design's big title: thin, widely spaced capitals painted with a
/// left-to-right colour gradient.
class GradientTitle extends StatelessWidget {
  const GradientTitle(this.text, {super.key, this.size = 40});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (rect) =>
          LinearGradient(colors: colors.titleGradient).createShader(rect),
      child: Text(
        text.toUpperCase(), // English title: no Turkish dotted I
        textAlign: TextAlign.center,
        style: AppTheme.text(
          size: size,
          weight: 300,
          spacing: 0.2,
          height: 1.2,
        ),
      ),
    );
  }
}
