import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/logo_assemble.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/media/brand_pattern.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Splash`: the logo builds itself out of its pieces over a drifting
/// pattern of faint logos, the brand stripes sweep in, then the rocket
/// launches and the app moves on to Log in.
class SplashPage extends StatefulWidget {
  /// Creates the page.
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(vsync: this, duration: const Duration(seconds: 18))..repeat();
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();
  late final AnimationController _stripes = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  bool _launch = false;
  Timer? _t1;
  Timer? _t2;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 900), () {
      if (mounted) _stripes.forward();
    });
    _t1 = Timer(AppConstants.splash - const Duration(milliseconds: 600), () => setState(() => _launch = true));
    _t2 = Timer(AppConstants.splash, () {
      if (mounted) context.go(AppRoutes.login);
    });
  }

  @override
  void dispose() {
    _t1?.cancel();
    _t2?.cancel();
    _drift.dispose();
    _spin.dispose();
    _stripes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      backgroundColor: colors.surface,
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _drift,
              builder: (context, _) => CustomPaint(painter: _LogoPatternPainter(_drift.value, colors.onSurface.withValues(alpha: 0.05))),
            ),
          ),
          PositionedDirectional(
            start: 150.w,
            top: 327.h,
            child: LogoAssemble(asset: AppAssets.logo, size: Size(89.w, 143.h), launch: _launch),
          ),
          PositionedDirectional(
            start: 183.w,
            top: 658.h,
            child: AnimatedOpacity(
              duration: AppConstants.normal,
              opacity: _launch ? 0 : 1,
              child: RotationTransition(
                turns: _spin,
                child: Container(
                  width: 24.r,
                  height: 24.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: SweepGradient(colors: [colors.tertiary, colors.tertiary.withValues(alpha: 0)]),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.all(3.r),
                    child: DecoratedBox(
                      decoration: BoxDecoration(color: colors.surface, shape: BoxShape.circle),
                    ),
                  ),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: 0,
            end: 0,
            top: 721.h,
            child: StaggerIn(
              index: 8,
              step: const Duration(milliseconds: 100),
              child: Column(
                children: [
                  AppSvg(AppAssets.wordmarkVector, width: 70.w, height: 55.h),
                  SizedBox(height: 6.h),
                  Text(t.common.version(v: '1.2'), style: AppTextStyle.caption),
                ],
              ),
            ),
          ),
          PositionedDirectional(
            start: 0,
            bottom: 0,
            child: AnimatedBuilder(
              animation: _stripes,
              builder: (context, child) => ClipRect(
                child: Align(alignment: AlignmentDirectional.centerStart, widthFactor: AppConstants.glide.transform(_stripes.value), child: child),
              ),
              child: const BrandPattern(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Faint rows of tiny rockets drifting on a diagonal.
class _LogoPatternPainter extends CustomPainter {
  _LogoPatternPainter(this.t, this.color);

  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    const gap = 64.0;
    final shift = t * gap * 2;
    for (var y = -gap; y < size.height + gap; y += gap) {
      for (var x = -gap * 2; x < size.width + gap; x += gap) {
        final row = (y / gap).round();
        final ox = x + (row.isEven ? 0 : gap / 2) + shift % gap;
        final oy = y + (shift / 2) % gap;
        canvas
          ..save()
          ..translate(ox, oy)
          ..rotate(-math.pi / 10);
        final body = RRect.fromRectAndRadius(const Rect.fromLTWH(-9, -14, 18, 22), const Radius.circular(4));
        canvas
          ..drawRRect(body, paint)
          ..drawPath(
            Path()
              ..moveTo(-5, 9)
              ..lineTo(0, 18)
              ..lineTo(5, 9)
              ..close(),
            paint,
          )
          ..restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LogoPatternPainter old) => old.t != t;
}
