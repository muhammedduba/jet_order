import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A card that tilts in 3D toward the finger while pressed, then springs
/// flat on release. Feels like pressing into a soft surface.
///
/// ```dart
/// TiltPress(onTap: open, child: CategoryCard())
/// ```
class TiltPress extends StatefulWidget {
  /// Creates the card.
  const TiltPress({required this.child, super.key, this.onTap, this.maxTilt = 0.12});

  /// Content.
  final Widget child;

  /// Tap callback.
  final VoidCallback? onTap;

  /// Max tilt in radians.
  final double maxTilt;

  @override
  State<TiltPress> createState() => _TiltPressState();
}

class _TiltPressState extends State<TiltPress> with TickerProviderStateMixin {
  late final AnimationController _press = AnimationController.unbounded(vsync: this);
  Offset _focus = Offset.zero;
  static const _spring = SpringDescription(mass: 1, stiffness: 380, damping: 20);

  void _set(Offset local, Size size) {
    setState(() {
      _focus = Offset(((local.dx / size.width) * 2 - 1).clamp(-1, 1), ((local.dy / size.height) * 2 - 1).clamp(-1, 1));
    });
  }

  void _springTo(double v) => _press.animateWith(SpringSimulation(_spring, _press.value, v, 0));

  @override
  void dispose() {
    _press.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      final size = Size(c.maxWidth.isFinite ? c.maxWidth : 100, c.maxHeight.isFinite ? c.maxHeight : 100);
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (d) {
          _set(d.localPosition, size);
          _springTo(1);
        },
        onPanUpdate: (d) => _set(d.localPosition, size),
        onPanEnd: (_) => _springTo(0),
        onTapCancel: () => _springTo(0),
        onTapUp: (_) {
          _springTo(0);
          HapticFeedback.selectionClick();
        },
        onTap: widget.onTap,
        child: AnimatedBuilder(
          animation: _press,
          child: widget.child,
          builder: (context, child) {
            final p = _press.value;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0016)
                ..rotateX(-_focus.dy * widget.maxTilt * p)
                ..rotateY(_focus.dx * widget.maxTilt * p)
                ..scaleByDouble(1 - 0.035 * p, 1 - 0.035 * p, 1, 1),
              child: child,
            );
          },
        ),
      );
    },
  );
}
