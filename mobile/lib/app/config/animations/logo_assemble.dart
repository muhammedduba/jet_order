import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Builds a multi-path SVG logo out of its own pieces: every path flies in
/// from its own direction, spinning and sharpening out of a blur, then the
/// flame paths flicker. When [launch] turns true the logo lifts off.
///
/// ```dart
/// LogoAssemble(asset: AppAssets.logo, size: Size(90, 143), launch: done)
/// ```
class LogoAssemble extends StatefulWidget {
  /// Creates the animation.
  const LogoAssemble({
    required this.asset,
    required this.size,
    super.key,
    this.duration = const Duration(milliseconds: 1500),
    this.flameColors = const ['#EF227F', '#BA1E6C'],
    this.launch = false,
  });

  /// SVG asset with several `<path>` elements.
  final String asset;

  /// Rendered size.
  final Size size;

  /// Time for all pieces to land.
  final Duration duration;

  /// Fills (as written in the SVG) of the paths that flicker like a flame.
  final List<String> flameColors;

  /// Lifts the logo up and away.
  final bool launch;

  @override
  State<LogoAssemble> createState() => _LogoAssembleState();
}

class _Piece {
  _Piece(this.svg, this.flame, this.from, this.spin);

  final String svg;
  final bool flame;
  final Offset from;
  final double spin;
}

class _LogoAssembleState extends State<LogoAssemble> with TickerProviderStateMixin {
  late final AnimationController _build = AnimationController(vsync: this, duration: widget.duration);
  late final AnimationController _flame = AnimationController(vsync: this, duration: const Duration(milliseconds: 260))..repeat(reverse: true);
  late final AnimationController _launch = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
  List<_Piece> _pieces = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await rootBundle.loadString(widget.asset);
    final head = RegExp('<svg[^>]*>').firstMatch(raw)?.group(0) ?? '<svg>';
    final paths = RegExp('<path[^>]*/>').allMatches(raw).map((m) => m.group(0)!).toList();
    final rnd = math.Random(7);
    final pieces = <_Piece>[];
    for (final (i, p) in paths.indexed) {
      final fill = RegExp('fill="([^"]+)"').firstMatch(p)?.group(1)?.toUpperCase() ?? '';
      final angle = (i / paths.length) * math.pi * 2 + rnd.nextDouble();
      final dist = 140 + rnd.nextDouble() * 120;
      pieces.add(
        _Piece(
          '$head$p</svg>',
          widget.flameColors.map((c) => c.toUpperCase()).contains(fill),
          Offset(math.cos(angle) * dist, math.sin(angle) * dist),
          (rnd.nextDouble() - 0.5) * 2.4,
        ),
      );
    }
    if (!mounted) return;
    setState(() => _pieces = pieces);
    await _build.forward();
    HapticFeedback.lightImpact();
  }

  @override
  void didUpdateWidget(covariant LogoAssemble oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.launch && !oldWidget.launch) _launch.forward();
  }

  @override
  void dispose() {
    _build.dispose();
    _flame.dispose();
    _launch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final n = _pieces.length;
    return SizedBox.fromSize(
      size: widget.size,
      child: AnimatedBuilder(
        animation: Listenable.merge([_build, _flame, _launch]),
        builder: (context, _) {
          final l = Curves.easeInCubic.transform(_launch.value);
          return Transform.translate(
            offset: Offset(0, -420 * l),
            child: Transform.scale(
              scaleY: 1 + 0.25 * l,
              scaleX: 1 - 0.1 * l,
              child: Stack(clipBehavior: Clip.none, children: [for (final (i, p) in _pieces.indexed) _piece(p, i, n)]),
            ),
          );
        },
      ),
    );
  }

  Widget _piece(_Piece p, int i, int n) {
    final start = (i / n) * 0.45;
    final local = ((_build.value - start) / 0.55).clamp(0.0, 1.0);
    final t = const Cubic(0.2, 1.2, 0.3, 1).transform(local);
    final blur = 6 * (1 - local);
    Widget w = SvgPicture.string(p.svg, width: widget.size.width, height: widget.size.height);
    if (blur > 0.1) {
      w = ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: w,
      );
    }
    if (p.flame && local >= 1) {
      final f = _flame.value + _launch.value * 2;
      w = Transform(alignment: const Alignment(0, 0.55), transform: Matrix4.diagonal3Values(1 - 0.06 * f, 1 + 0.14 * f, 1), child: w);
    }
    return Opacity(
      opacity: local.clamp(0, 1),
      child: Transform.translate(
        offset: p.from * (1 - t),
        child: Transform.rotate(angle: p.spin * (1 - t), child: w),
      ),
    );
  }
}
