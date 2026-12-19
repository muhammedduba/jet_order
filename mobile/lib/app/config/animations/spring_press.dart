import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shrinks its child while pressed and springs back on release, with a
/// light haptic tick. Use it on any tappable surface.
///
/// ```dart
/// SpringPress(onTap: () {}, child: const Card())
/// ```
class SpringPress extends StatefulWidget {
  /// Creates the effect.
  const SpringPress({required this.child, super.key, this.onTap, this.onLongPress, this.scale = 0.96, this.haptic = true});

  /// The content.
  final Widget child;

  /// Called on tap.
  final VoidCallback? onTap;

  /// Called on long press.
  final VoidCallback? onLongPress;

  /// Scale while pressed.
  final double scale;

  /// Whether to play a selection haptic.
  final bool haptic;

  @override
  State<SpringPress> createState() => _SpringPressState();
}

class _SpringPressState extends State<SpringPress> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController.unbounded(vsync: this, value: 1);
  static const _spring = SpringDescription(mass: 1, stiffness: 420, damping: 22);

  void _to(double target, {double velocity = 0}) {
    _c.animateWith(SpringSimulation(_spring, _c.value, target, velocity));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null || widget.onLongPress != null;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: enabled ? (_) => _to(widget.scale) : null,
      onTapCancel: enabled ? () => _to(1) : null,
      onTapUp: enabled
          ? (_) {
              _to(1, velocity: 4);
              if (widget.haptic) HapticFeedback.selectionClick();
            }
          : null,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: AnimatedBuilder(
        animation: _c,
        child: widget.child,
        builder: (context, child) => Transform.scale(scale: _c.value, child: child),
      ),
    );
  }
}
