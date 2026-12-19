import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/fly_to_cart.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// The floating "1 item in cart · 4.89 JOD · View cart" bar of Figma `Shope`.
/// It springs up when the cart gets its first item; the total rolls.
class CartBar extends StatelessWidget {
  /// Creates the bar.
  const CartBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cart) => AnimatedSlide(
        duration: AppConstants.slow,
        curve: cart.isEmpty ? Curves.easeInCubic : AppConstants.pop,
        offset: cart.isEmpty ? const Offset(0, 1.6) : Offset.zero,
        child: AnimatedOpacity(
          duration: AppConstants.normal,
          opacity: cart.isEmpty ? 0 : 1,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.w, 0, 20.w, 16.h),
              child: FlyToCartTarget(
                child: CartLandingBump(
                  pulse: cart.pulse,
                  child: SpringPress(
                    onTap: () => context.push(AppRoutes.cart),
                    child: JetCard(
                      height: 52.h,
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
                      child: Row(
                        children: [
                          Text(t.shop.itemsInCart(count: cart.count), style: AppTextStyle.subtitle2),
                          const Spacer(),
                          RollingText(cart.subtotal.jod, style: AppTextStyle.h3.copyWith(height: 1)),
                          const Spacer(),
                          Text(t.shop.viewCart.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
