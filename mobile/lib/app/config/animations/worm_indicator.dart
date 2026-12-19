import 'package:material_ui/material_ui.dart';

/// Paints a pill that "worms" between slots: while moving, its leading edge
/// runs ahead and the trailing edge catches up, so it stretches and then
/// snaps back. Drive it with a fractional [position] (0 = first slot).
///
/// ```dart
/// WormIndicator(position: pageValue, count: 3, slotWidth: 11, dotSize: Size(7, 7))
/// ```
class WormIndicator extends StatelessWidget {
  /// Creates the indicator.
  const WormIndicator({
    required this.position,
    required this.count,
    required this.slotWidth,
    required this.dotSize,
    required this.color,
    super.key,
    this.trackColor,
    this.radius,
  });

  /// Fractional index.
  final double position;

  /// Number of slots.
  final int count;

  /// Distance between two slot origins.
  final double slotWidth;

  /// Size of a resting dot.
  final Size dotSize;

  /// Active color.
  final Color color;

  /// Inactive dots color; no track when null.
  final Color? trackColor;

  /// Corner radius, defaults to a full pill.
  final double? radius;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(slotWidth * (count - 1) + dotSize.width, dotSize.height), painter: _WormPainter(this, Directionality.of(context)));
}

class _WormPainter extends CustomPainter {
  _WormPainter(this.w, this.dir);

  final WormIndicator w;
  final TextDirection dir;

  double _x(double i, Size size) {
    final x = i * w.slotWidth;
    return dir == TextDirection.rtl ? size.width - w.dotSize.width - x : x;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = Radius.circular(w.radius ?? w.dotSize.height / 2);
    if (w.trackColor != null) {
      final p = Paint()..color = w.trackColor!;
      for (var i = 0; i < w.count; i++) {
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(_x(i.toDouble(), size), 0, w.dotSize.width, w.dotSize.height), r), p);
      }
    }
    final from = w.position.floorToDouble();
    final f = w.position - from;
    final lead = Curves.easeOutCubic.transform((f * 1.6).clamp(0, 1));
    final tail = Curves.easeInCubic.transform(((f - 0.25) / 0.75).clamp(0, 1));
    final a = _x(from + tail, size);
    final b = _x(from + lead, size);
    final left = a < b ? a : b;
    final right = (a < b ? b : a) + w.dotSize.width;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTRB(left, 0, right, w.dotSize.height), r), Paint()..color = w.color);
  }

  @override
  bool shouldRepaint(covariant _WormPainter old) => old.w.position != w.position || old.dir != dir;
}

/// Animates [WormIndicator.position] to [index] with a soft spring-like ease.
///
/// ```dart
/// AnimatedWorm(index: tab, count: 4, slotWidth: 88, dotSize: Size(9, 4), color: pink)
/// ```
class AnimatedWorm extends StatelessWidget {
  /// Creates the indicator.
  const AnimatedWorm({
    required this.index,
    required this.count,
    required this.slotWidth,
    required this.dotSize,
    required this.color,
    super.key,
    this.trackColor,
  });

  /// Target slot.
  final int index;

  /// Number of slots.
  final int count;

  /// Distance between slots.
  final double slotWidth;

  /// Resting dot size.
  final Size dotSize;

  /// Active color.
  final Color color;

  /// Inactive color.
  final Color? trackColor;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(end: index.toDouble()),
    duration: const Duration(milliseconds: 520),
    curve: const Cubic(0.2, 0.9, 0.25, 1),
    builder: (context, v, _) => WormIndicator(position: v, count: count, slotWidth: slotWidth, dotSize: dotSize, color: color, trackColor: trackColor),
  );
}
