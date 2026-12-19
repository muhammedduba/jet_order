import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Lets a parent ask a [Shake] to wiggle, for example on a wrong code.
class ShakeController extends ChangeNotifier {
  /// Plays the shake.
  void shake() {
    HapticFeedback.heavyImpact();
    notifyListeners();
  }
}

/// A damped horizontal shake, like iOS' wrong-passcode wiggle.
///
/// ```dart
/// final shake = ShakeController();
/// Shake(controller: shake, child: OtpBoxes());
/// shake.shake();
/// ```
class Shake extends StatefulWidget {
  /// Creates the effect.
  const Shake({required this.controller, required this.child, super.key, this.distance = 14});

  /// Triggers the shake.
  final ShakeController controller;

  /// Content.
  final Widget child;

  /// Max offset.
  final double distance;

  @override
  State<Shake> createState() => _ShakeState();
}

class _ShakeState extends State<Shake> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 520));

  void _play() => _c.forward(from: 0);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_play);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_play);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    child: widget.child,
    builder: (context, child) {
      final t = _c.value;
      final dx = math.sin(t * math.pi * 6) * widget.distance * (1 - t);
      return Transform.translate(offset: Offset(dx, 0), child: child);
    },
  );
}
