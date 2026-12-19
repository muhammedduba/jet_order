import 'dart:ui' as ui;

import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Reveals its child with a soft rise, fade and un-blur, delayed by
/// [index] * [step]. Put several in a column for a calm staggered entrance.
///
/// ```dart
/// Column(children: [for (var i = 0; i < items.length; i++) StaggerIn(index: i, child: Tile(items[i]))])
/// ```
class StaggerIn extends StatefulWidget {
  /// Creates the entrance.
  const StaggerIn({
    required this.child,
    super.key,
    this.index = 0,
    this.step = AppConstants.staggerStep,
    this.duration = AppConstants.slow,
    this.offset = const Offset(0, 24),
    this.blur = 6,
    this.curve = AppConstants.glide,
    this.maxDelayed = 12,
  });

  /// The content.
  final Widget child;

  /// Position in the sequence.
  final int index;

  /// Delay between two items.
  final Duration step;

  /// Length of one entrance.
  final Duration duration;

  /// Starting offset in logical pixels.
  final Offset offset;

  /// Starting blur sigma.
  final double blur;

  /// Easing.
  final Curve curve;

  /// Items after this index start together, so long lists stay quick.
  final int maxDelayed;

  @override
  State<StaggerIn> createState() => _StaggerInState();
}

class _StaggerInState extends State<StaggerIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);

  @override
  void initState() {
    super.initState();
    final i = widget.index.clamp(0, widget.maxDelayed);
    Future<void>.delayed(widget.step * i, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final t = widget.curve.transform(_c.value);
        final sigma = widget.blur * (1 - t);
        Widget w = Opacity(
          opacity: t.clamp(0, 1),
          child: Transform.translate(offset: widget.offset * (1 - t), child: child),
        );
        if (sigma > 0.05) {
          w = ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: w,
          );
        }
        return w;
      },
    );
  }
}
