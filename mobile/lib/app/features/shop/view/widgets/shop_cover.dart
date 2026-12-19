import 'dart:ui' as ui;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:material_ui/material_ui.dart';

/// The shop photo. Pull down and it stretches; scroll up and it drifts
/// slower than the page while softly blurring away.
class ShopCover extends StatelessWidget {
  /// Creates the cover.
  const ShopCover({required this.shop, required this.scroll, super.key, this.onShare});

  /// The shop.
  final Shop shop;

  /// The page scroll controller.
  final ScrollController scroll;

  /// Share action.
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final h = 215.h;
    return SizedBox(
      height: h,
      child: AnimatedBuilder(
        animation: scroll,
        builder: (context, child) {
          final o = scroll.hasClients ? scroll.offset : 0.0;
          final pull = o < 0 ? -o : 0.0;
          final up = o > 0 ? o : 0.0;
          final blur = (up / 60).clamp(0.0, 6.0);
          Widget img = child!;
          if (blur > 0.2) {
            img = ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
              child: img,
            );
          }
          return Transform.translate(
            offset: Offset(0, up * 0.45 - pull),
            child: Transform.scale(scale: 1 + pull / h, alignment: Alignment.bottomCenter, child: img),
          );
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: AppHeroTags.shopCover(shop.id),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                child: Image.asset(shop.cover ?? AppAssets.chineseCoverImage, fit: BoxFit.cover),
              ),
            ),
            PositionedDirectional(start: 10.w, top: 10.h, child: const JetBackButton()),
            PositionedDirectional(
              end: 10.w,
              top: 10.h,
              child: SquareIconButton(icon: AppAssets.shareIcon, background: colors.secondary, iconColor: colors.onSecondary, onTap: onShare),
            ),
          ],
        ),
      ),
    );
  }
}
