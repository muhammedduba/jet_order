import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// A one-shot burst of ribbon confetti in the brand stripe colors. Put it
/// in a [Stack] above the content and change [trigger] to fire.
///
/// ```dart
/// BrandConfetti(trigger: placedCount, colors: stripeColors)
/// ```
class BrandConfetti extends StatefulWidget {
  /// Creates the confetti.
  const BrandConfetti({required this.trigger, required this.colors, super.key, this.count = 70});

  /// Changing it fires a burst.
  final int trigger;

  /// Ribbon colors.
  final List<Color> colors;

  /// Number of ribbons.
  final int count;

  @override
  State<BrandConfetti> createState() => _BrandConfettiState();
}

class _Ribbon {
  _Ribbon(math.Random r)
    : angle = -math.pi / 2 + (r.nextDouble() - 0.5) * 1.9,
      speed = 520 + r.nextDouble() * 520,
      spin = (r.nextDouble() - 0.5) * 14,
      wobble = r.nextDouble() * math.pi * 2,
      width = 6 + r.nextDouble() * 6,
      length = 12 + r.nextDouble() * 12,
      color = r.nextInt(1000);

  final double angle;
  final double speed;
  final double spin;
  final double wobble;
  final double width;
  final double length;
  final int color;
}

class _BrandConfettiState extends State<BrandConfetti> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));
  List<_Ribbon> _ribbons = const [];

  @override
  void didUpdateWidget(covariant BrandConfetti oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger != oldWidget.trigger) {
      final r = math.Random(widget.trigger);
      _ribbons = List.generate(widget.count, (_) => _Ribbon(r));
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: _c,
      builder: (context, _) => CustomPaint(size: Size.infinite, painter: _ConfettiPainter(_c.value, _ribbons, widget.colors)),
    ),
  );
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter(this.t, this.ribbons, this.colors);

  final double t;
  final List<_Ribbon> ribbons;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0 || t == 1 || colors.isEmpty) return;
    final origin = Offset(size.width / 2, size.height * 0.62);
    final secs = t * 2.6;
    for (final r in ribbons) {
      final drag = 1 - math.exp(-secs * 2.2);
      final x = origin.dx + math.cos(r.angle) * r.speed * drag / 2.2 + math.sin(secs * 3 + r.wobble) * 18;
      final y = origin.dy + math.sin(r.angle) * r.speed * drag / 2.2 + 260 * secs * secs * 0.5;
      final paint = Paint()..color = colors[r.color % colors.length].withValues(alpha: (1 - t).clamp(0, 1));
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(r.spin * secs)
        ..scale(1, math.cos(secs * 6 + r.wobble).abs() * 0.8 + 0.2);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: r.width, height: r.length), const Radius.circular(2)), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter old) => old.t != t;
}
