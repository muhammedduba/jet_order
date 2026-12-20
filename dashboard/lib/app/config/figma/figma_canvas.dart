import 'dart:math' as math;

import 'package:jet_order_dashboard/app/config/figma/figma_charts.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_components.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_icon.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_images.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scope.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:material_ui/material_ui.dart';

/// Draws an exported Figma screen at [scale], placing every node where the
/// designer put it. Components become live widgets (buttons, fields, menus,
/// tables) and blocks rise in as a soft top-to-bottom wave.
class FigmaCanvas extends StatefulWidget {
  /// Creates the canvas.
  const FigmaCanvas({required this.screen, required this.scale, required this.onAction, super.key, this.animate = true});

  /// The screen.
  final FScreen screen;

  /// Design pixel to logical pixel.
  final double scale;

  /// Taps.
  final ValueChanged<FAction> onAction;

  /// Plays the entrance wave.
  final bool animate;

  @override
  State<FigmaCanvas> createState() => _FigmaCanvasState();
}

class _FigmaCanvasState extends State<FigmaCanvas> {
  final Map<String, ValueNotifier<int>> _tabs = {};
  final ValueNotifier<double?> _hover = ValueNotifier(null);

  @override
  void dispose() {
    for (final t in _tabs.values) {
      t.dispose();
    }
    _hover.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sc = widget.screen;
    final s = widget.scale;
    final children = <Widget>[];
    for (final (i, n) in sc.nodes.indexed) {
      final layer = <Widget>[];
      _emit(n, layer, null, null);
      if (layer.isEmpty) continue;
      final box = _FBox(left: (n.x - sc.left) * s, top: (n.y - sc.top) * s, width: math.max(n.w, 1) * s, height: math.max(n.h, 1) * s);
      children.add(
        _Enter(
          key: ValueKey('${sc.slug}$i'),
          enabled: widget.animate,
          delay: Duration(milliseconds: (((n.y - sc.top) / 1400) * 520 + i * 18).clamp(0, 900).round()),
          box: box,
          child: Stack(clipBehavior: Clip.none, children: [for (final l in layer) _relative(l, n, s)]),
        ),
      );
    }
    return FigmaScope(
      scale: s,
      origin: Offset(sc.left, sc.top),
      onAction: widget.onAction,
      tabs: _tabs,
      hoverRow: _hover,
      child: SizedBox(
        width: sc.width * s,
        height: sc.height * s,
        child: Stack(clipBehavior: Clip.none, children: children),
      ),
    );
  }

  /// Positions [w] (built for absolute design coords) inside a block whose
  /// origin is [block].
  Widget _relative(Widget w, FNode block, double s) {
    if (w is _Placed) {
      final r = w.rect ?? Rect.fromLTWH(w.node.x, w.node.y, w.node.w, w.node.h);
      return Positioned(
        left: (r.left - block.x) * s,
        top: (r.top - block.y) * s,
        width: math.max(r.width, 1) * s,
        height: math.max(r.height, 1) * s,
        child: w.child,
      );
    }
    return w;
  }

  /// [clip] is the area of the nearest frame: Figma frames clip what is
  /// inside them, so photos that hang out of a frame are cut to it.
  void _emit(FNode n, List<Widget> out, FNode? parent, Rect? clip) {
    if (n.opacity == 0) return;
    if (n.comp != null || n.icon != null) {
      if (n.name == 'header-bar') {
        out.add(_Placed(n, FHeaderBar(node: n)));
        return;
      }
      if (n.icon != null) {
        out.add(_Placed(n, FIcon(name: n.icon!, color: null)));
        return;
      }
      out.add(_Placed(n, FComponent(node: n, parent: parent)));
      return;
    }
    if (n.text != null) {
      out.add(_Placed(n, FText(node: n)));
      return;
    }
    if (n.vector) {
      final chart = FigmaCharts.forNode(n);
      if (chart != null) out.add(_Placed(n, chart));
      return;
    }
    final deco = _decoration(n);
    final own = Rect.fromLTWH(n.x, n.y, n.w, n.h);
    if (deco != null) {
      final cut = n.image != null && clip != null && !_inside(own, clip) ? own.intersect(clip) : null;
      if (cut == null) {
        out.add(_Placed(n, Opacity(opacity: n.opacity.clamp(0, 1), child: deco)));
      } else if (cut.width > 0 && cut.height > 0) {
        final s = widget.scale;
        out.add(
          _Placed(
            n,
            ClipRect(
              child: OverflowBox(
                alignment: Alignment.topLeft,
                minWidth: 0,
                minHeight: 0,
                maxWidth: double.infinity,
                maxHeight: double.infinity,
                child: Transform.translate(
                  offset: Offset((n.x - cut.left) * s, (n.y - cut.top) * s),
                  child: SizedBox(width: n.w * s, height: n.h * s, child: deco),
                ),
              ),
            ),
            rect: cut,
          ),
        );
      }
    }
    final next = n.kind == 'Fram' || n.name == 'Mask group' ? (clip == null ? own : clip.intersect(own)) : clip;
    for (final c in n.children) {
      _emit(c, out, n, next);
    }
  }

  bool _inside(Rect a, Rect b) => a.left >= b.left - 1 && a.top >= b.top - 1 && a.right <= b.right + 1 && a.bottom <= b.bottom + 1;

  Widget? _decoration(FNode n) {
    final s = widget.scale;
    if (n.image != null) {
      return ClipRRect(
        borderRadius: _radius(n, s),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(n.name.toLowerCase().contains('map') ? FigmaImages.map : FigmaImages.byHash(n.image!), fit: BoxFit.cover),
            if (n.overlay != null) ColoredBox(color: Color(n.overlay!)),
          ],
        ),
      );
    }
    if (n.bg == null && n.border == null && n.shadow == null) return null;
    if (n.dashed) {
      return CustomPaint(
        painter: DashedBorderPainter(color: Color(n.border ?? 0xFFE2E2E5), radius: (n.radius ?? 0) * s, width: n.borderWidth),
        child: ColoredBox(color: Color(n.bg ?? 0x00000000)),
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: n.bg == null ? null : Color(n.bg!),
        borderRadius: _radius(n, s),
        border: n.border == null
            ? null
            : (n.bottomOnly
                  ? Border(
                      bottom: BorderSide(color: Color(n.border!), width: n.borderWidth),
                    )
                  : Border.all(color: Color(n.border!), width: n.borderWidth)),
        boxShadow: n.shadow == null
            ? null
            : [
                BoxShadow(
                  color: Color(int.parse(n.shadow![3] as String, radix: 16)),
                  offset: Offset((n.shadow![0] as num) * s, (n.shadow![1] as num) * s),
                  blurRadius: (n.shadow![2] as num) * s,
                ),
              ],
      ),
    );
  }

  BorderRadius _radius(FNode n, double s) {
    if (n.radii != null && n.radii!.length == 4) {
      final r = n.radii!;
      return BorderRadius.only(
        topLeft: Radius.circular(r[0] * s),
        topRight: Radius.circular(r[1] * s),
        bottomRight: Radius.circular(r[2] * s),
        bottomLeft: Radius.circular(r[3] * s),
      );
    }
    return BorderRadius.circular((n.radius ?? 0) * s);
  }
}

class _FBox {
  const _FBox({required this.left, required this.top, required this.width, required this.height});

  final double left;
  final double top;
  final double width;
  final double height;
}

/// A widget built for a design node, positioned later.
class _Placed extends StatelessWidget {
  const _Placed(this.node, this.child, {this.rect});

  final FNode node;
  final Widget child;

  /// Area to place it in, when it is not the node's own (a cut photo).
  final Rect? rect;

  @override
  Widget build(BuildContext context) => child;
}

/// Places a top level block and plays its entrance: it rises 18 px and
/// sharpens in, after a delay that grows down the page.
class _Enter extends StatelessWidget {
  const _Enter({required this.enabled, required this.delay, required this.box, required this.child, super.key});

  final bool enabled;
  final Duration delay;
  final _FBox box;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final placed = SizedBox(width: box.width, height: box.height, child: child);
    final total = delay + const Duration(milliseconds: 620);
    return Positioned(
      left: box.left,
      top: box.top,
      width: box.width,
      height: box.height,
      child: !enabled
          ? placed
          : TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: total,
              curve: Interval(delay.inMilliseconds / total.inMilliseconds, 1, curve: const Cubic(0.16, 1, 0.3, 1)),
              child: placed,
              builder: (context, t, c) => Opacity(
                opacity: t.clamp(0, 1),
                child: Transform.translate(offset: Offset(0, 18 * (1 - t)), child: c),
              ),
            ),
    );
  }
}

/// A rounded dashed outline (upload boxes).
class DashedBorderPainter extends CustomPainter {
  DashedBorderPainter({required this.color, required this.radius, this.width = 1.5});

  final Color color;
  final double radius;
  final double width;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 6), paint);
        d += 11;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter old) => old.color != color;
}

/// Text node.
class FText extends StatelessWidget {
  /// Creates the text.
  const FText({required this.node, super.key});

  /// The node.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final st = node.style ?? const {};
    final size = ((st['s'] as num?)?.toDouble() ?? 14) * scope.scale;
    final color = Color(node.bg ?? 0xFF212138);
    final style = FigmaStyle.of(st['w'] as String?, size, color, height: (st['lh'] as num?)?.toDouble());
    final align = switch (st['a']) {
      'C' => TextAlign.center,
      'R' => TextAlign.right,
      _ => TextAlign.left,
    };
    final text = node.text!.trimRight();
    final single = !text.contains('\n') && node.h * scope.scale <= size * 1.9;
    final number = RegExp(r'^[\d,.]+( ?(JOD|\$|%))?$').hasMatch(text.trim()) && (st['w'] == 'Black');
    Widget w = number
        ? FCountText(text: text, style: style, align: align)
        : Text(text, style: style, textAlign: align, softWrap: !single, maxLines: single ? 1 : null, overflow: TextOverflow.visible);
    if (single) {
      w = OverflowBox(
        maxWidth: double.infinity,
        alignment: switch (align) {
          TextAlign.center => Alignment.center,
          TextAlign.right => Alignment.centerRight,
          _ => Alignment.centerLeft,
        },
        child: w,
      );
    }
    return Opacity(opacity: node.opacity.clamp(0, 1), child: w);
  }
}
