import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// iOS-style pull to refresh with a twist: pulling down reveals the logo
/// rocket, which tilts and charges up; releasing past the line makes it
/// rumble with a flame while [onRefresh] runs, then launch off the top.
///
/// The child scroll view must use bouncing physics so it can overscroll.
///
/// ```dart
/// JetRefresh(rocket: AppAssets.logo, onRefresh: cubit.load, child: ListView(physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics())))
/// ```
class JetRefresh extends StatefulWidget {
  /// Creates the refresher.
  const JetRefresh({required this.child, required this.onRefresh, required this.rocket, super.key, this.trigger = 90, this.top = 0});

  /// Scroll view.
  final Widget child;

  /// Work to run.
  final Future<void> Function() onRefresh;

  /// Rocket SVG asset.
  final String rocket;

  /// Pull distance that triggers the refresh.
  final double trigger;

  /// Offset from the top of the stack.
  final double top;

  @override
  State<JetRefresh> createState() => _JetRefreshState();
}

class _JetRefreshState extends State<JetRefresh> with TickerProviderStateMixin {
  double _pull = 0;
  bool _armed = false;
  bool _busy = false;
  late final AnimationController _rumble = AnimationController(vsync: this, duration: const Duration(milliseconds: 90));
  late final AnimationController _launch = AnimationController(vsync: this, duration: const Duration(milliseconds: 650));

  bool _onScroll(ScrollNotification n) {
    if (n.depth != 0 || _busy) return false;
    if (n is ScrollUpdateNotification || n is OverscrollNotification) {
      final px = n.metrics.pixels - n.metrics.minScrollExtent;
      final pull = px < 0 ? -px : 0.0;
      final armed = pull >= widget.trigger;
      if (armed && !_armed) HapticFeedback.mediumImpact();
      setState(() {
        _pull = pull;
        _armed = armed;
      });
      final dragging = n is ScrollUpdateNotification && n.dragDetails != null;
      if (!dragging && _armed && n is ScrollUpdateNotification) _start();
    } else if (n is ScrollEndNotification && _armed) {
      _start();
    }
    return false;
  }

  Future<void> _start() async {
    if (_busy) return;
    setState(() => _busy = true);
    _rumble.repeat(reverse: true);
    try {
      await widget.onRefresh();
    } finally {
      _rumble.stop();
      HapticFeedback.lightImpact();
      await _launch.forward(from: 0);
      if (mounted) {
        setState(() {
          _busy = false;
          _armed = false;
          _pull = 0;
        });
        _launch.value = 0;
      }
    }
  }

  @override
  void dispose() {
    _rumble.dispose();
    _launch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_busy ? 1.0 : _pull / widget.trigger).clamp(0.0, 1.0);
    return Stack(
      children: [
        NotificationListener<ScrollNotification>(onNotification: _onScroll, child: widget.child),
        if (progress > 0)
          Positioned(
            top: widget.top,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: Listenable.merge([_rumble, _launch]),
                builder: (context, _) {
                  final l = Curves.easeInCubic.transform(_launch.value);
                  final shake = _busy && _launch.value == 0 ? (_rumble.value - 0.5) * 3 : 0.0;
                  final y = (_busy ? widget.trigger * 0.45 : _pull * 0.45) - 900 * l;
                  return Transform.translate(
                    offset: Offset(shake, y),
                    child: Opacity(
                      opacity: progress,
                      child: Column(
                        children: [
                          Transform.rotate(
                            angle: (1 - progress) * -0.6,
                            child: Transform.scale(scale: 0.5 + 0.5 * progress, child: SvgPicture.asset(widget.rocket, height: 46)),
                          ),
                          if (_busy) CustomPaint(size: const Size(22, 26), painter: _FlamePainter(_rumble.value, Theme.of(context).colorScheme)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _FlamePainter extends CustomPainter {
  _FlamePainter(this.t, this.scheme);

  final double t;
  final ColorScheme scheme;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height * (0.7 + 0.3 * t);
    for (final (i, c) in [scheme.tertiary, scheme.primary].indexed) {
      final w = size.width * (1 - i * 0.45);
      final path = Path()
        ..moveTo(size.width / 2 - w / 2, 0)
        ..quadraticBezierTo(size.width / 2, h * (1.2 - i * 0.4) + math.sin(t * math.pi) * 3, size.width / 2 + w / 2, 0)
        ..close();
      canvas.drawPath(path, Paint()..color = c.withValues(alpha: 0.9));
    }
  }

  @override
  bool shouldRepaint(covariant _FlamePainter old) => old.t != t;
}
