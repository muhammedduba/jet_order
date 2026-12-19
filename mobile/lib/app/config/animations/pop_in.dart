import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Plays a small elastic "pop" every time [trigger] changes. Use it on
/// badges, counters and toggled icons.
///
/// ```dart
/// PopOnChange(trigger: cart.count, child: Badge(...))
/// ```
class PopOnChange extends StatefulWidget {
  /// Creates the effect.
  const PopOnChange({required this.trigger, required this.child, super.key, this.scale = 1.28});

  /// Any value; a change plays the pop.
  final Object? trigger;

  /// The content.
  final Widget child;

  /// Peak scale.
  final double scale;

  @override
  State<PopOnChange> createState() => _PopOnChangeState();
}

class _PopOnChangeState extends State<PopOnChange> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppConstants.slow);

  @override
  void didUpdateWidget(covariant PopOnChange oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger) _c.forward(from: 0);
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
      final s = v < 0.3
          ? 1 + (widget.scale - 1) * Curves.easeOut.transform(v / 0.3)
          : 1 + (widget.scale - 1) * (1 - Curves.elasticOut.transform((v - 0.3) / 0.7));
      return Transform.scale(scale: s, child: child);
    },
  );
}

/// Scales and fades its child in once, with a slight overshoot.
///
/// ```dart
/// PopIn(delay: Duration(milliseconds: 200), child: Icon(...))
/// ```
class PopIn extends StatelessWidget {
  /// Creates the entrance.
  const PopIn({required this.child, super.key, this.delay = Duration.zero});

  /// Content.
  final Widget child;

  /// Delay before it pops.
  final Duration delay;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppConstants.slow + delay,
    curve: Interval(delay.inMilliseconds / (AppConstants.slow + delay).inMilliseconds, 1, curve: AppConstants.pop),
    child: child,
    builder: (context, t, child) => Opacity(
      opacity: t.clamp(0, 1),
      child: Transform.scale(scale: 0.6 + 0.4 * t, child: child),
    ),
  );
}
