import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/fly_to_cart.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/buttons/wishlist_button.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Products_card`. Grid: 166x235 with a 146 photo; list: 350x85 row.
/// The cart button throws the photo into the cart.
class ProductCard extends StatefulWidget {
  /// Creates the card.
  const ProductCard({required this.product, super.key, this.list = false, this.onTap, this.heroPrefix = ''});

  /// The product.
  final Product product;

  /// List row variant.
  final bool list;

  /// Opens the product.
  final VoidCallback? onTap;

  /// Keeps hero tags unique when one product shows twice.
  final String heroPrefix;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  final GlobalKey _photo = GlobalKey();

  void _add() {
    final p = widget.product;
    FlyToCart.launch(context, from: _photo, image: AssetImage(p.image), onArrive: () => context.read<CartCubit>().quickAdd(p));
  }

  @override
  Widget build(BuildContext context) => widget.list ? _listCard(context) : _gridCard(context);

  Widget _photoBox(double w, double h) => Hero(
    tag: AppHeroTags.productImage('${widget.heroPrefix}${widget.product.id}'),
    child: AppImage(widget.product.image, key: _photo, width: w, height: h, radius: AppDimensions.radiusMd),
  );

  Widget _gridCard(BuildContext context) {
    final colors = context.appColors;
    final p = widget.product;
    return SpringPress(
      onTap: widget.onTap,
      scale: 0.97,
      child: JetCard(
        width: 166.w,
        height: 235.h,
        padding: EdgeInsetsDirectional.fromSTEB(10.r, 10.r, 10.r, 7.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _photoBox(146.w, 146.w),
                if (p.discountPercent != null)
                  PositionedDirectional(
                    top: 7.r,
                    start: 7.r,
                    child: Container(
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w, vertical: 4.h),
                      decoration: BoxDecoration(color: colors.surface.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
                      child: Text(t.common.off(percent: p.discountPercent!), style: AppTextStyle.caption),
                    ),
                  ),
                PositionedDirectional(
                  top: 5.r,
                  end: 5.r,
                  child: WishlistButton(productId: p.id),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 2.w),
                child: Text(p.name, style: AppTextStyle.subtitle2Bold.copyWith(height: 1.15), maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(start: 2.w, bottom: 4.h),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(p.price.jod, style: AppTextStyle.h4.copyWith(color: colors.tertiary, height: 1)),
                    ),
                  ),
                ),
                SquareIconButton(icon: AppAssets.addToCartIcon, onTap: _add),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _listCard(BuildContext context) {
    final colors = context.appColors;
    final p = widget.product;
    return SpringPress(
      onTap: widget.onTap,
      scale: 0.98,
      child: JetCard(
        height: 85.h,
        padding: EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 15.w, 8.h),
        child: Row(
          children: [
            _photoBox(66.w, 69.h),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(p.name, style: AppTextStyle.subtitle2Bold, maxLines: 1, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      Text(p.price.jod, style: AppTextStyle.h4.copyWith(color: colors.tertiary, height: 1)),
                      if (p.discountPercent != null) ...[
                        SizedBox(width: 14.w),
                        Container(
                          padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w, vertical: 3.h),
                          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
                          child: Text(
                            t.common.off(percent: p.discountPercent!),
                            style: AppTextStyle.caption.copyWith(color: colors.onPrimary),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            SquareIconButton(icon: AppAssets.addToCartIcon, onTap: _add),
            SizedBox(width: 8.w),
            WishlistButton(productId: p.id),
          ],
        ),
      ),
    );
  }
}
