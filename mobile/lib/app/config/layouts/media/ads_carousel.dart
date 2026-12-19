import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/worm_indicator.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:material_ui/material_ui.dart';

/// The "You want it. We get it." banner. With [pages] above 1 it becomes a
/// carousel: banners turn like the faces of a cube and the dots worm along.
class AdsCarousel extends StatefulWidget {
  /// Creates the banner.
  const AdsCarousel({super.key, this.pages = 1});

  /// Number of banners.
  final int pages;

  @override
  State<AdsCarousel> createState() => _AdsCarouselState();
}

class _AdsCarouselState extends State<AdsCarousel> {
  late final PageController _pc = PageController(initialPage: widget.pages > 1 ? 1 : 0);
  Timer? _timer;
  double _page = 1;

  @override
  void initState() {
    super.initState();
    _page = _pc.initialPage.toDouble();
    _pc.addListener(() => setState(() => _page = _pc.page ?? _page));
    if (widget.pages > 1) {
      _timer = Timer.periodic(AppConstants.adsAutoPlay, (_) {
        if (!_pc.hasClients) return;
        final next = ((_pc.page ?? 0).round() + 1) % widget.pages;
        _pc.animateToPage(next, duration: const Duration(milliseconds: 900), curve: AppConstants.morph);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pc.dispose();
    super.dispose();
  }

  Widget _banner() => ClipRRect(
    borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
    child: AppSvg(AppAssets.adsVector, width: 350.w, height: 150.h, fit: BoxFit.cover),
  );

  @override
  Widget build(BuildContext context) {
    if (widget.pages <= 1) return SizedBox(height: 150.h, child: _banner());
    final colors = context.appColors;
    return Column(
      children: [
        SizedBox(
          height: 150.h,
          child: PageView.builder(
            controller: _pc,
            itemCount: widget.pages,
            itemBuilder: (context, i) {
              final d = (i - _page).clamp(-1.0, 1.0);
              return Transform(
                alignment: d > 0 ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.0012)
                  ..rotateY(d * math.pi / 3.2),
                child: Opacity(opacity: (1 - d.abs() * 0.5).clamp(0, 1), child: _banner()),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        WormIndicator(
          position: _page.clamp(0, widget.pages - 1).toDouble(),
          count: widget.pages,
          slotWidth: 10.5.r,
          dotSize: Size(7.r, 7.r),
          color: colors.secondary,
          trackColor: colors.outline,
        ),
      ],
    );
  }
}
