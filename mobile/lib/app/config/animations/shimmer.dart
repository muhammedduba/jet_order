import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Sweeps a soft light band across its child. Wrap skeleton boxes in it.
///
/// ```dart
/// Shimmer(child: Container(height: 80, color: Colors.grey))
/// ```
class Shimmer extends StatefulWidget {
  /// Creates the shimmer.
  const Shimmer({required this.child, super.key, this.base, this.highlight});

  /// Skeleton content.
  final Widget child;

  /// Base color.
  final Color? base;

  /// Highlight color.
  final Color? highlight;

  @override
  State<Shimmer> createState() => _ShimmerState();
}

class _ShimmerState extends State<Shimmer> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppConstants.ambient)..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.base ?? Theme.of(context).colorScheme.surfaceContainerHighest;
    final hi = widget.highlight ?? Theme.of(context).colorScheme.surface;
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) => ShaderMask(
        blendMode: BlendMode.srcATop,
        shaderCallback: (rect) {
          final x = -1.5 + 3 * _c.value;
          return LinearGradient(
            begin: Alignment(x - 0.6, -0.3),
            end: Alignment(x + 0.6, 0.3),
            colors: [base, hi, base],
            stops: const [0.2, 0.5, 0.8],
          ).createShader(rect);
        },
        child: child,
      ),
    );
  }
}
