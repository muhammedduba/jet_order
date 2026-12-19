import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Text tabs (Drinks, Cheeses, Pork ribs...). The active label turns bold
/// and the small pink dash under it stretches like a worm to the next tab.
class JetTabStrip extends StatefulWidget {
  /// Creates the strip.
  const JetTabStrip({required this.tabs, required this.index, required this.onTap, super.key, this.gap, this.leading, this.padding});

  /// Labels.
  final List<String> tabs;

  /// Active tab.
  final int index;

  /// Tab tap.
  final ValueChanged<int> onTap;

  /// Space between labels.
  final double? gap;

  /// Widget before the labels (menu icon).
  final Widget? leading;

  /// Outer padding.
  final EdgeInsetsGeometry? padding;

  @override
  State<JetTabStrip> createState() => _JetTabStripState();
}

class _JetTabStripState extends State<JetTabStrip> {
  final ScrollController _scroll = ScrollController();

  List<double> _widths(BuildContext context) => [
    for (final (i, label) in widget.tabs.indexed)
      (TextPainter(
        text: TextSpan(text: label, style: i == widget.index ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout()).width,
  ];

  @override
  void didUpdateWidget(covariant JetTabStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index && _scroll.hasClients) {
      final w = _widths(context);
      final gap = widget.gap ?? 20.w;
      var x = 0.0;
      for (var i = 0; i < widget.index; i++) {
        x += w[i] + gap;
      }
      final target = (x - 80.w).clamp(0.0, _scroll.position.maxScrollExtent);
      _scroll.animateTo(target, duration: const Duration(milliseconds: 500), curve: Curves.easeOutCubic);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final gap = widget.gap ?? 20.w;
    final widths = _widths(context);
    final starts = <double>[];
    var x = 0.0;
    for (final w in widths) {
      starts.add(x);
      x += w + gap;
    }
    double center(double pos) {
      final i = pos.floor().clamp(0, widths.length - 1);
      final j = (i + 1).clamp(0, widths.length - 1);
      final f = pos - i;
      final ci = starts[i] + widths[i] / 2;
      final cj = starts[j] + widths[j] / 2;
      return ci + (cj - ci) * f;
    }

    return Padding(
      padding: widget.padding ?? EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          if (widget.leading != null) ...[widget.leading!, SizedBox(width: 15.w)],
          Expanded(
            child: SingleChildScrollView(
              controller: _scroll,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: SizedBox(
                width: x - gap,
                height: 32.h,
                child: Stack(
                  children: [
                    Row(
                      children: [
                        for (final (i, label) in widget.tabs.indexed) ...[
                          if (i > 0) SizedBox(width: gap),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              widget.onTap(i);
                            },
                            child: SizedBox(
                              width: widths[i],
                              child: AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 260),
                                style: (i == widget.index ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1).copyWith(
                                  color: colors.onSurface.withValues(alpha: i == widget.index ? 1 : 0.6),
                                ),
                                child: Text(label, maxLines: 1, softWrap: false),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    TweenAnimationBuilder<double>(
                      tween: Tween(end: widget.index.toDouble()),
                      duration: const Duration(milliseconds: 520),
                      curve: const Cubic(0.2, 0.9, 0.25, 1),
                      builder: (context, pos, _) {
                        final from = pos.floorToDouble();
                        final f = pos - from;
                        final lead = center(from + Curves.easeOutCubic.transform((f * 1.6).clamp(0, 1)));
                        final tail = center(from + Curves.easeInCubic.transform(((f - 0.25) / 0.75).clamp(0, 1)));
                        final a = lead < tail ? lead : tail;
                        final b = lead < tail ? tail : lead;
                        return PositionedDirectional(
                          start: a - 4.5.w,
                          bottom: 2.h,
                          child: Container(
                            width: (b - a) + 9.w,
                            height: 4.h,
                            decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(20)),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
