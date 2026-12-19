import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/heart_burst.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/core/bloc/wishlist/wishlist_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `wishlist_button`: pink square with a white heart that fills and
/// bursts when liked.
class WishlistButton extends StatelessWidget {
  /// Creates the button.
  const WishlistButton({required this.productId, super.key});

  /// The product to like.
  final String productId;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final liked = context.select<WishlistCubit, bool>((c) => c.state.contains(productId));
    return SpringPress(
      onTap: () => context.read<WishlistCubit>().toggle(productId),
      scale: 0.85,
      child: HeartBurst(
        liked: liked,
        child: AnimatedContainer(
          duration: AppConstants.normal,
          width: 32.r,
          height: 32.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: colors.primary, borderRadius: BorderRadius.circular(AppDimensions.radiusButton)),
          child: AnimatedSwitcher(
            duration: AppConstants.fast,
            child: AppSvg(liked ? AppAssets.wishlistFillIcon : AppAssets.wishlistStrokeIcon, key: ValueKey(liked), color: colors.onPrimary),
          ),
        ),
      ),
    );
  }
}
