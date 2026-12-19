import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Wraps a like button: on [liked] turning true it pops the child and
/// throws a ring of small brand-colored sparks around it.
///
/// ```dart
/// HeartBurst(liked: isLiked, child: Icon(...))
/// ```
class HeartBurst extends StatefulWidget {
  /// Creates the effect.
  const HeartBurst({required this.liked, required this.child, super.key, this.colors = const []});

  /// Current like state.
  final bool liked;

  /// The button.
  final Widget child;

  /// Spark colors. Uses the theme's primary and tertiary when empty.
  final List<Color> colors;

  @override
  State<HeartBurst> createState() => _HeartBurstState();
}

class _HeartBurstState extends State<HeartBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

  @override
  void didUpdateWidget(covariant HeartBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.liked && !oldWidget.liked) {
      HapticFeedback.lightImpact();
      _c.forward(from: 0);
    } else if (!widget.liked && oldWidget.liked) {
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = widget.colors.isEmpty ? [scheme.primary, scheme.tertiary, scheme.secondary] : widget.colors;
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = _c.value;
        final scale = t == 0 ? 1.0 : (t < 0.25 ? 1 - 0.25 * (t / 0.25) : 0.75 + 0.25 * Curves.elasticOut.transform((t - 0.25) / 0.75));
        return CustomPaint(
          foregroundPainter: _SparkPainter(t, colors),
          child: Transform.scale(scale: scale, child: child),
        );
      },
    );
  }
}

class _SparkPainter extends CustomPainter {
  _SparkPainter(this.t, this.colors);

  final double t;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0.15 || t >= 1) return;
    final p = AppConstants.glide.transform((t - 0.15) / 0.85);
    final c = size.center(Offset.zero);
    final r0 = size.shortestSide * 0.55;
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 + 0.3;
      final dir = Offset(math.cos(a), math.sin(a));
      final paint = Paint()
        ..color = colors[i % colors.length].withValues(alpha: 1 - p)
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 2.6 * (1 - p) + 0.4;
      canvas.drawLine(c + dir * (r0 + 10 * p), c + dir * (r0 + 4 + 16 * p), paint);
    }
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3 * (1 - p)
      ..color = colors.first.withValues(alpha: 0.5 * (1 - p));
    canvas.drawCircle(c, r0 * (0.6 + 0.9 * p), ring);
  }

  @override
  bool shouldRepaint(covariant _SparkPainter old) => old.t != t;
}
