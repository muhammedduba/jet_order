import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/fly_to_cart.dart';
import 'package:jet_order/app/config/animations/pop_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// The cart icon button: the target products fly into, with a count badge
/// that pops when something lands.
class CartButton extends StatelessWidget {
  /// Creates the button.
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cart) => FlyToCartTarget(
        child: CartLandingBump(
          pulse: cart.pulse,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SquareIconButton(icon: cart.isEmpty ? AppAssets.cartOffIcon : AppAssets.cartIcon, onTap: () => context.push(AppRoutes.cart)),
              if (!cart.isEmpty)
                PositionedDirectional(
                  top: -5.r,
                  end: -5.r,
                  child: PopOnChange(
                    trigger: cart.count,
                    child: Container(
                      constraints: BoxConstraints(minWidth: 16.r),
                      height: 16.r,
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.tertiary,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: colors.surface, width: 1.5),
                      ),
                      child: Text('${cart.count}', style: AppTextStyle.caption.copyWith(color: colors.onTertiary, height: 1)),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
