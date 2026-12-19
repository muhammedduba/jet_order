import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// A radio (round) or checkbox (square) mark that morphs when selected:
/// the inner dot grows with a pop, the check box fills and draws its tick.
class ChoiceMark extends StatelessWidget {
  /// Creates the mark.
  const ChoiceMark({required this.selected, super.key, this.square = false});

  /// Selected state.
  final bool selected;

  /// Checkbox instead of radio.
  final bool square;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final s = 20.r;
    return AnimatedContainer(
      duration: AppConstants.normal,
      curve: AppConstants.glide,
      width: s,
      height: s,
      decoration: BoxDecoration(
        color: square && selected ? c.secondary : c.surface,
        borderRadius: BorderRadius.circular(square ? AppDimensions.radiusSm : s),
        border: Border.all(color: selected ? c.secondary : c.onSurfaceMuted, width: 2),
      ),
      alignment: Alignment.center,
      child: square
          ? TweenAnimationBuilder<double>(
              tween: Tween(end: selected ? 1 : 0),
              duration: AppConstants.normal,
              curve: AppConstants.glide,
              builder: (context, v, _) => CustomPaint(size: Size(s * 0.6, s * 0.6), painter: _TickPainter(v, c.onSecondary)),
            )
          : AnimatedScale(
              scale: selected ? 1 : 0,
              duration: AppConstants.normal,
              curve: AppConstants.pop,
              child: Container(
                width: s * 0.5,
                height: s * 0.5,
                decoration: BoxDecoration(color: c.secondary, shape: BoxShape.circle),
              ),
            ),
    );
  }
}

class _TickPainter extends CustomPainter {
  _TickPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (t == 0) return;
    final path = Path()
      ..moveTo(0, size.height * 0.55)
      ..lineTo(size.width * 0.38, size.height * 0.9)
      ..lineTo(size.width, size.height * 0.12);
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * t),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _TickPainter old) => old.t != t;
}

/// A row with a [ChoiceMark] and rich content.
class ChoiceRow extends StatelessWidget {
  /// Creates the row.
  const ChoiceRow({required this.selected, required this.child, required this.onTap, super.key, this.square = false, this.height});

  /// Selected state.
  final bool selected;

  /// Content.
  final Widget child;

  /// Tap callback.
  final VoidCallback onTap;

  /// Checkbox style.
  final bool square;

  /// Row height.
  final double? height;

  @override
  Widget build(BuildContext context) => SpringPress(
    onTap: onTap,
    scale: 0.98,
    child: SizedBox(
      height: height ?? 36.h,
      child: Row(
        children: [
          ChoiceMark(selected: selected, square: square),
          SizedBox(width: 10.w),
          Expanded(child: child),
        ],
      ),
    ),
  );
}
