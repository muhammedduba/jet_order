import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/cards/info_chip.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `place_card`. [wide] is the Home swipe version (258x133, 50 logo,
/// kind label); otherwise the 166x133 grid version (40 logo).
class PlaceCard extends StatelessWidget {
  /// Creates the card.
  const PlaceCard({required this.shop, super.key, this.wide = false, this.onTap});

  /// The shop.
  final Shop shop;

  /// Wide (Home) variant.
  final bool wide;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final logo = wide ? 50.r : 40.r;
    return SpringPress(
      onTap: onTap,
      child: JetCard(
        width: wide ? 258.w : null,
        height: 133.h,
        padding: EdgeInsetsDirectional.fromSTEB(10.w, 10.h, 10.w, 10.h),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ShopAvatar(shop.logo, size: logo, online: shop.online, heroTag: AppHeroTags.shopLogo('${shop.id}${wide ? 'w' : ''}')),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(shop.name, style: AppTextStyle.h4.copyWith(height: 1.05), maxLines: 1),
                                ),
                              ),
                              if (wide) ...[SizedBox(width: 3.w), Text(shop.kindLabel, style: AppTextStyle.caption)],
                            ],
                          ),
                          SizedBox(height: 2.h),
                          Text(shop.tags, style: AppTextStyle.caption, maxLines: 1, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: wide ? 0 : 10.h),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: wide ? logo + 10.w : 0),
                  child: Divider(height: 1, thickness: 1, color: colors.outline),
                ),
                const Spacer(),
                _Infos(shop: shop),
              ],
            ),
            if (shop.featured && !wide)
              PositionedDirectional(
                top: -20.h,
                end: -6.w,
                child: Transform.rotate(
                  angle: 0.35,
                  child: Icon(
                    Icons.bolt_rounded,
                    color: colors.warning,
                    size: 22.r,
                    shadows: [Shadow(color: colors.onSurface, blurRadius: 1)],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Infos extends StatelessWidget {
  const _Infos({required this.shop});

  final Shop shop;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(
        children: [
          Expanded(
            child: InfoChip(icon: AppAssets.distanceIcon, label: '${shop.distanceKm} km'),
          ),
          Expanded(
            child: InfoChip(icon: AppAssets.rateIcon, label: shop.rateLabel),
          ),
        ],
      ),
      SizedBox(height: 5.h),
      Row(
        children: [
          Expanded(
            child: InfoChip(icon: AppAssets.deliveryTimeIcon, label: '${shop.minutes}min'),
          ),
          Expanded(
            child: InfoChip(icon: AppAssets.deliveryCostIcon, label: shop.deliveryCost.jod),
          ),
        ],
      ),
    ],
  );
}
