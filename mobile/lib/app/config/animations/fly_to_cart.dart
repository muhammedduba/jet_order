import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Marks the widget that items fly into (the cart button or cart bar).
/// The most recently mounted target is used.
///
/// ```dart
/// FlyToCartTarget(child: CartButton())
/// ```
class FlyToCartTarget extends StatefulWidget {
  /// Creates the target.
  const FlyToCartTarget({required this.child, super.key});

  /// Content.
  final Widget child;

  @override
  State<FlyToCartTarget> createState() => _FlyToCartTargetState();
}

class _FlyToCartTargetState extends State<FlyToCartTarget> {
  final GlobalKey _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    FlyToCart._targets.add(_key);
  }

  @override
  void dispose() {
    FlyToCart._targets.remove(_key);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => KeyedSubtree(key: _key, child: widget.child);
}

/// Throws a thumbnail from a widget into the cart along an arc, leaving a
/// short jet trail of brand-colored puffs behind it.
///
/// ```dart
/// final key = GlobalKey();
/// Image(key: key, ...);
/// FlyToCart.launch(context, from: key, image: AssetImage(path));
/// ```
abstract final class FlyToCart {
  static final List<GlobalKey> _targets = [];

  /// Starts a flight. [onArrive] runs when the thumbnail lands.
  static void launch(BuildContext context, {required GlobalKey from, required ImageProvider image, VoidCallback? onArrive}) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    final fromBox = from.currentContext?.findRenderObject() as RenderBox?;
    if (overlay == null || fromBox == null || !fromBox.attached) {
      onArrive?.call();
      return;
    }
    final start = fromBox.localToGlobal(fromBox.size.center(Offset.zero));
    final size = fromBox.size.shortestSide.clamp(40.0, 120.0);
    final media = MediaQuery.sizeOf(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    Offset end = Offset(rtl ? 40 : media.width - 40, 90);
    for (final k in _targets.reversed) {
      final box = k.currentContext?.findRenderObject() as RenderBox?;
      if (box != null && box.attached) {
        end = box.localToGlobal(box.size.center(Offset.zero));
        break;
      }
    }
    HapticFeedback.mediumImpact();
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Flight(
        start: start,
        end: end,
        size: size,
        image: image,
        onDone: () {
          entry.remove();
          HapticFeedback.selectionClick();
          onArrive?.call();
        },
      ),
    );
    overlay.insert(entry);
  }
}

class _Flight extends StatefulWidget {
  const _Flight({required this.start, required this.end, required this.size, required this.image, required this.onDone});

  final Offset start;
  final Offset end;
  final double size;
  final ImageProvider image;
  final VoidCallback onDone;

  @override
  State<_Flight> createState() => _FlightState();
}

class _FlightState extends State<_Flight> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 820))
    ..addStatusListener((s) {
      if (s == AnimationStatus.completed) widget.onDone();
    })
    ..forward();

  Offset _at(double t) {
    final s = widget.start;
    final e = widget.end;
    final control = Offset((s.dx + e.dx) / 2, math.min(s.dy, e.dy) - 160);
    final u = 1 - t;
    return s * (u * u) + control * (2 * u * t) + e * (t * t);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final trail = [scheme.primary, scheme.tertiary, scheme.secondary];
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final raw = _c.value;
          final t = Curves.easeInOutCubic.transform(raw);
          final p = _at(t);
          final lift = raw < 0.18 ? Curves.easeOut.transform(raw / 0.18) : 1.0;
          final s = widget.size * (1 + 0.15 * lift) * (1 - 0.8 * t);
          return Stack(
            children: [
              for (var i = 1; i <= 7; i++)
                if (t - i * 0.045 > 0)
                  Builder(
                    builder: (_) {
                      final tt = t - i * 0.045;
                      final pp = _at(tt);
                      final r = (s * 0.22) * (1 - i / 8) + 2;
                      return Positioned(
                        left: pp.dx - r,
                        top: pp.dy - r,
                        child: Container(
                          width: r * 2,
                          height: r * 2,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: trail[i % trail.length].withValues(alpha: 0.55 * (1 - i / 8) * (1 - t * 0.6)),
                          ),
                        ),
                      );
                    },
                  ),
              Positioned(
                left: p.dx - s / 2,
                top: p.dy - s / 2,
                child: Transform.rotate(
                  angle: -0.5 * t,
                  child: ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(sigmaX: 1.5 * t, sigmaY: 1.5 * t),
                    child: Container(
                      width: s,
                      height: s,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(s * (0.2 + 0.3 * t)),
                        image: DecorationImage(image: widget.image, fit: BoxFit.cover),
                        boxShadow: [
                          BoxShadow(
                            color: scheme.primary.withValues(alpha: 0.35 * (1 - t)),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Plays a brief "landing" squash on its child each time [pulse] changes.
///
/// ```dart
/// CartLandingBump(pulse: cart.pulse, child: CartIcon())
/// ```
class CartLandingBump extends StatefulWidget {
  /// Creates the effect.
  const CartLandingBump({required this.pulse, required this.child, super.key});

  /// Changes trigger the bump.
  final int pulse;

  /// Content.
  final Widget child;

  @override
  State<CartLandingBump> createState() => _CartLandingBumpState();
}

class _CartLandingBumpState extends State<CartLandingBump> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppConstants.slow);

  @override
  void didUpdateWidget(covariant CartLandingBump oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.pulse != oldWidget.pulse) {
      Future<void>.delayed(const Duration(milliseconds: 760), () {
        if (mounted) _c.forward(from: 0);
      });
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    child: widget.child,
    builder: (context, child) {
      final v = _c.value;
      final squash = math.sin(v * math.pi) * (1 - v);
      return Transform(alignment: Alignment.bottomCenter, transform: Matrix4.diagonal3Values(1 + 0.25 * squash, 1 - 0.18 * squash, 1), child: child);
    },
  );
}
