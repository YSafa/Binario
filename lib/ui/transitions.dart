import 'package:material_ui/material_ui.dart';

/// The app's page change: the old page fades out first, then the new one
/// fades in.
///
/// Pages have no background of their own (the starry backdrop sits behind
/// the navigator), so a plain cross-fade showed the old page's text through
/// the new one until the very end. Here the two fades barely overlap. Only
/// opacity changes, which stays cheap (a changing scale made the board's
/// glowing symbols redraw on every frame).
Widget calmPageTransition(
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  // The page coming in: invisible for the first third, then fades in.
  final enter = CurvedAnimation(
    parent: animation,
    curve: const Interval(0.35, 1, curve: Curves.easeOut),
  );
  // The page being covered: gone within the first half.
  final leave = CurvedAnimation(
    parent: secondaryAnimation,
    curve: const Interval(0, 0.45, curve: Curves.easeOut),
  );
  return FadeTransition(
    opacity: enter,
    child: FadeTransition(opacity: ReverseAnimation(leave), child: child),
  );
}

/// [calmPageTransition] as the theme's page transition, for every route.
///
/// All pages use material page routes with this builder: only routes of
/// the same family drive each other's fade-out, so a custom route type
/// would leave the page below fully visible.
class CalmPageTransitionsBuilder extends PageTransitionsBuilder {
  const CalmPageTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 450);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 300);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => calmPageTransition(animation, secondaryAnimation, child);
}
