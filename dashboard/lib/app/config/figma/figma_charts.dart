import 'dart:math' as math;

import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:material_ui/material_ui.dart';

/// Charts for the vector groups the export could not keep: a wide group is
/// a sales line, a square one a donut. Both draw themselves on.
abstract final class FigmaCharts {
  /// The chart for [n], or null.
  static Widget? forNode(FNode n) {
    if (n.w > n.h * 2.2) return const FLineChart();
    if ((n.w - n.h).abs() < 8) return const FDonut();
    return null;
  }
}

/// Smooth area line that draws from left to right, with a glowing dot at
/// its tip.
class FLineChart extends StatelessWidget {
  /// Creates the chart.
  const FLineChart({super.key});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: const Duration(milliseconds: 1600),
    curve: const Cubic(0.65, 0, 0.35, 1),
    builder: (context, t, _) => CustomPaint(painter: _LinePainter(t), size: Size.infinite),
  );
}

class _LinePainter extends CustomPainter {
  _LinePainter(this.t);

  final double t;
  static const _values = [0.35, 0.52, 0.41, 0.66, 0.58, 0.81, 0.62, 0.74, 0.92, 0.7, 0.86];

  @override
  void paint(Canvas canvas, Size size) {
    final pts = [for (final (i, v) in _values.indexed) Offset(size.width * i / (_values.length - 1), size.height * (1 - v * 0.9))];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final a = pts[i - 1];
      final b = pts[i];
      final mx = (a.dx + b.dx) / 2;
      path.cubicTo(mx, a.dy, mx, b.dy, b.dx, b.dy);
    }
    final metric = path.computeMetrics().first;
    final drawn = metric.extractPath(0, metric.length * t);
    final tip = metric.getTangentForOffset(metric.length * t)?.position ?? pts.first;
    final area = Path.from(drawn)
      ..lineTo(tip.dx, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas
      ..drawPath(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [FigmaColors.pink.withValues(alpha: 0.25), FigmaColors.pink.withValues(alpha: 0)],
          ).createShader(Offset.zero & size),
      )
      ..drawPath(
        drawn,
        Paint()
          ..color = FigmaColors.pink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      )
      ..drawCircle(tip, 9, Paint()..color = FigmaColors.pink.withValues(alpha: 0.18))
      ..drawCircle(tip, 4.5, Paint()..color = FigmaColors.pink)
      ..drawCircle(tip, 2, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_LinePainter old) => old.t != t;
}

/// Donut whose slices sweep in one after another.
class FDonut extends StatelessWidget {
  /// Creates the donut.
  const FDonut({super.key});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: const Duration(milliseconds: 1400),
    curve: const Cubic(0.16, 1, 0.3, 1),
    builder: (context, t, _) => CustomPaint(painter: _DonutPainter(t), size: Size.infinite),
  );
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.t);

  final double t;
  static const _parts = [(0.42, FigmaColors.pink), (0.26, FigmaColors.orange), (0.18, FigmaColors.blue), (0.14, FigmaColors.green)];

  @override
  void paint(Canvas canvas, Size size) {
    final r = math.min(size.width, size.height) / 2;
    final stroke = r * 0.26;
    final rect = Rect.fromCircle(center: size.center(Offset.zero), radius: r - stroke / 2);
    canvas.drawArc(
      rect,
      0,
      math.pi * 2,
      false,
      Paint()
        ..color = FigmaColors.gray
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    var start = -math.pi / 2;
    for (final (i, (v, c)) in _parts.indexed) {
      final local = ((t - i * 0.12) / 0.64).clamp(0.0, 1.0);
      final sweep = math.pi * 2 * v * local;
      canvas.drawArc(
        rect,
        start,
        math.max(0, sweep - 0.04),
        false,
        Paint()
          ..color = c
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = stroke,
      );
      start += math.pi * 2 * v;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter old) => old.t != t;
}
