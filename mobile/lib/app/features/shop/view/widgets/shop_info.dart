import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/info_chip.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:material_ui/material_ui.dart';

/// Logo, name, follow button, the two info rows and the offers.
class ShopInfo extends StatefulWidget {
  /// Creates the block.
  const ShopInfo({required this.shop, super.key});

  /// The shop.
  final Shop shop;

  @override
  State<ShopInfo> createState() => _ShopInfoState();
}

class _ShopInfoState extends State<ShopInfo> {
  bool _following = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final s = widget.shop;
    final divider = Divider(height: 1, thickness: 1, color: colors.outline);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        StaggerIn(
          index: 1,
          child: Row(
            children: [
              ShopAvatar(s.logo, size: 56.r, online: s.online, heroTag: AppHeroTags.shopLogo(s.id)),
              SizedBox(width: 15.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.name, style: AppTextStyle.h3.copyWith(height: 1.1)),
                    SizedBox(height: 5.h),
                    Text(s.tags, style: AppTextStyle.subtitle2),
                  ],
                ),
              ),
              SpringPress(
                onTap: () => setState(() => _following = !_following),
                child: AnimatedContainer(
                  duration: AppConstants.slow,
                  curve: AppConstants.pop,
                  padding: EdgeInsetsDirectional.symmetric(horizontal: _following ? 10.w : 0, vertical: 4.h),
                  decoration: BoxDecoration(color: _following ? colors.primary : Colors.transparent, borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    children: [
                      AnimatedRotation(
                        duration: AppConstants.slow,
                        curve: AppConstants.pop,
                        turns: _following ? 0.125 : 0,
                        child: AppSvg(
                          _following ? AppAssets.checkIcon : AppAssets.plusIcon,
                          color: _following ? colors.onPrimary : colors.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                      AnimatedSwitcher(
                        duration: AppConstants.normal,
                        child: Text(
                          (_following ? t.shop.following : t.shop.follow).toUpperCase(),
                          key: ValueKey(_following),
                          style: AppTextStyle.subtitle2Bold.copyWith(color: _following ? colors.onPrimary : colors.onSurface.withValues(alpha: 0.6)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 15.h),
        divider,
        SizedBox(height: 15.h),
        StaggerIn(
          index: 2,
          child: Column(
            children: [
              Row(
                children: [
                  InfoChip(icon: AppAssets.distanceIcon, label: '${s.distanceKm} km'),
                  const Spacer(),
                  InfoChip(icon: AppAssets.rateIcon, label: '${s.rateLabel.toUpperCase()} (${s.reviews})'),
                  const Spacer(),
                  InfoChip(
                    icon: AppAssets.orderIcon,
                    label: '${t.shop.minimumOrder(value: s.minimumOrder.toStringAsFixed(1))} ${t.common.jod}',
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  InfoChip(icon: AppAssets.deliveryTimeIcon, label: '${s.minutes}m'),
                  const Spacer(),
                  InfoChip(icon: AppAssets.deliveryRatingIcon, label: '${s.rating}'),
                  const Spacer(),
                  InfoChip(icon: AppAssets.deliveryCostIcon, label: s.shopDeliveryCost.jod),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: 15.h),
        divider,
        SizedBox(height: 18.h),
        StaggerIn(
          index: 3,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Offer(
                      color: colors.warning,
                      child: Text(t.shop.points, style: AppTextStyle.subtitle2),
                    ),
                    _Offer(
                      color: colors.success,
                      child: Text.rich(
                        TextSpan(
                          style: AppTextStyle.subtitle2,
                          children: [
                            TextSpan(text: t.shop.freeDeliveryStart, style: AppTextStyle.subtitle2Bold),
                            TextSpan(text: t.shop.freeDeliveryEnd),
                          ],
                        ),
                      ),
                    ),
                    _Offer(
                      color: colors.tertiary,
                      child: Text.rich(
                        TextSpan(
                          style: AppTextStyle.subtitle2,
                          children: [
                            TextSpan(text: t.shop.discountStart),
                            TextSpan(text: t.shop.discountEnd, style: AppTextStyle.subtitle2Bold),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              AppSvg(AppAssets.infoIcon, color: colors.error),
            ],
          ),
        ),
      ],
    );
  }
}

class _Offer extends StatelessWidget {
  const _Offer({required this.color, required this.child});

  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(bottom: 10.h),
    child: Row(
      children: [
        Container(
          width: 12.w,
          height: 4.h,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
        ),
        SizedBox(width: 10.w),
        Flexible(child: child),
      ],
    ),
  );
}
