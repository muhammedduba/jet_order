import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:material_ui/material_ui.dart';

/// The "Summary" block of Cart and Complete order; every amount rolls.
class SummaryBlock extends StatelessWidget {
  /// Creates the block.
  const SummaryBlock({required this.cart, super.key, this.showDiscount = false});

  /// The cart.
  final CartState cart;

  /// Shows the discount line.
  final bool showDiscount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    Widget row(String label, double value, {bool negative = false}) => Padding(
      padding: EdgeInsetsDirectional.only(bottom: 10.h),
      child: Row(
        children: [
          Expanded(child: Text(label, style: AppTextStyle.subtitle1)),
          RollingText(negative && value > 0 ? '-${value.jod}' : value.jod, style: AppTextStyle.subtitle1Bold.copyWith(color: colors.tertiary)),
        ],
      ),
    );
    final empty = cart.isEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(t.cart.summary),
        SizedBox(height: 18.h),
        row(t.cart.subtotal, cart.subtotal),
        row(t.cart.deliveryFee, empty ? 0 : CartState.deliveryFee),
        row(t.cart.serviceFee, empty ? 0 : CartState.serviceFee),
        if (showDiscount) row(t.cart.discount, cart.discount, negative: true),
        Divider(height: 10.h, thickness: 1, color: colors.outline),
        SizedBox(height: 8.h),
        row(t.cart.total, cart.total),
      ],
    );
  }
}
