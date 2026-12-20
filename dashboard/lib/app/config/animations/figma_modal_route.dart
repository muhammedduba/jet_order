import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

/// Modal that grows out of the button that opened it. The page behind
/// blurs and dims while the card flies from the button's rect to the
/// middle of the screen with a soft overshoot; closing runs it back.
///
/// ```dart
/// Navigator.of(context).push(FigmaModalRoute(from: rect, child: const AddTagModal()));
/// ```
class FigmaModalRoute<T> extends PopupRoute<T> {
  /// Creates the route.
  FigmaModalRoute({required this.child, this.from});

  /// The modal.
  final Widget child;

  /// Global rect it grows out of.
  final Rect? from;

  @override
  Color? get barrierColor => Colors.transparent;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'Close';

  @override
  Duration get transitionDuration => const Duration(milliseconds: 560);

  @override
  Duration get reverseTransitionDuration => const Duration(milliseconds: 340);

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) => child;

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    final size = MediaQuery.sizeOf(context);
    final grow = CurvedAnimation(parent: animation, curve: const Cubic(0.3, 1.25, 0.4, 1), reverseCurve: const Cubic(0.5, 0, 0.75, 0));
    final fade = CurvedAnimation(
      parent: animation,
      curve: const Interval(0, 0.45, curve: Curves.easeOut),
    );
    final origin = from?.center ?? size.center(Offset.zero);
    final startScale = from == null ? 0.9 : (from!.width / (size.width * 0.75)).clamp(0.08, 0.9);
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, c) {
        final t = grow.value;
        final center = size.center(Offset.zero);
        final shift = Offset.lerp(origin - center, Offset.zero, t.clamp(0, 1))!;
        return Stack(
          children: [
            Positioned.fill(
              child: IgnorePointer(
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 8 * fade.value, sigmaY: 8 * fade.value),
                  child: ColoredBox(color: const Color(0xFF212138).withValues(alpha: 0.32 * fade.value)),
                ),
              ),
            ),
            Positioned.fill(
              child: Opacity(
                opacity: fade.value,
                child: Transform.translate(
                  offset: shift,
                  child: Transform.scale(scale: startScale + (1 - startScale) * t, child: c),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
