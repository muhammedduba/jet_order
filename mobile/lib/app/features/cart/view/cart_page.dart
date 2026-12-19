import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/buttons/qty_stepper.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/app_text_field.dart';
import 'package:jet_order/app/config/layouts/lists/summary_block.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:jet_order/app/core/data/models/cart_line.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Cart`. Swipe a line to remove it; totals roll as you change
/// quantities.
class CartPage extends StatefulWidget {
  /// Creates the page.
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _code = TextEditingController();

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, cart) {
            final cubit = context.read<CartCubit>();
            final shop = cart.shopId == null ? null : getIt<CatalogRepository>().shopNow(cart.shopId!);
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageHeader(
                    title: t.cart.title,
                    titleStart: 35.w,
                    trailing: cart.isEmpty
                        ? null
                        : TextButton(
                            onPressed: () {
                              HapticFeedback.mediumImpact();
                              cubit.clear();
                            },
                            child: Text(t.cart.clearCart.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                          ),
                    subtitle: shop == null
                        ? null
                        : Text.rich(
                            TextSpan(
                              style: AppTextStyle.subtitle1,
                              children: [
                                TextSpan(text: t.cart.orderFrom),
                                TextSpan(text: '${shop.name} Food', style: AppTextStyle.subtitle1Bold),
                              ],
                            ),
                          ),
                  ),
                  SizedBox(height: 25.h),
                  AnimatedSize(
                    duration: AppConstants.slow,
                    curve: AppConstants.glide,
                    child: cart.isEmpty
                        ? AppEmptyDataLayout(
                            title: t.cart.emptyTitle,
                            body: t.cart.emptyBody,
                            action: PrimaryButton(label: t.placeOrder.backHome, onPressed: () => context.go(AppRoutes.home)),
                          )
                        : Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final (i, line) in cart.lines.indexed)
                                  Padding(
                                    key: ValueKey(line.key),
                                    padding: EdgeInsetsDirectional.only(bottom: 15.h),
                                    child: StaggerIn(
                                      index: i,
                                      child: _CartLineTile(line: line),
                                    ),
                                  ),
                                SizedBox(height: 10.h),
                                SectionTitle(t.cart.addNote),
                                SizedBox(height: 17.h),
                                AppTextField(label: '', hint: t.common.yourNotes, maxLines: 4),
                                SizedBox(height: 30.h),
                                SummaryBlock(cart: cart),
                                SizedBox(height: 30.h),
                                SectionTitle(t.cart.discountCode),
                                SizedBox(height: 17.h),
                                Stack(
                                  alignment: AlignmentDirectional.centerEnd,
                                  children: [
                                    AppTextField(label: '', hint: t.cart.discountHint, controller: _code, height: 44.h),
                                    PositionedDirectional(
                                      end: 16.w,
                                      child: GestureDetector(
                                        onTap: () {
                                          final ok = cubit.applyCode(_code.text);
                                          JetToast.show(
                                            context,
                                            ok ? '${t.cart.discount}: -${cart.discount == 0 ? 4.jod : cart.discount.jod}' : t.auth.fillAll,
                                            error: !ok,
                                          );
                                        },
                                        child: Text(t.common.apply.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 40.h),
                                PrimaryButton(
                                  label: t.cart.checkout(total: cart.total.jodCompact),
                                  onPressed: () => context.push(AppRoutes.placeOrder),
                                ),
                                SizedBox(height: 30.h),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CartLineTile extends StatefulWidget {
  const _CartLineTile({required this.line});

  final CartLine line;

  @override
  State<_CartLineTile> createState() => _CartLineTileState();
}

class _CartLineTileState extends State<_CartLineTile> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final line = widget.line;
    final cubit = context.read<CartCubit>();
    final extras = [?line.variation, ...line.additions];
    return Dismissible(
      key: ValueKey('d${line.key}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        HapticFeedback.mediumImpact();
        cubit.setQuantity(line.key, 0);
      },
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsetsDirectional.only(end: 24.w),
        decoration: BoxDecoration(color: colors.error, borderRadius: BorderRadius.circular(AppDimensions.radiusButton)),
        child: AppSvg(AppAssets.deleteIcon, color: colors.onError),
      ),
      child: JetCard(
        padding: EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 12.w, 8.h),
        child: Column(
          children: [
            Row(
              children: [
                AppImage(line.product.image, width: 66.w, height: 69.h, radius: AppDimensions.radiusMd),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(line.product.name, style: AppTextStyle.subtitle2Bold, maxLines: 1, overflow: TextOverflow.ellipsis),
                      SizedBox(height: 6.h),
                      Text(line.total.jod, style: AppTextStyle.h4.copyWith(color: colors.tertiary, height: 1)),
                      SizedBox(height: 6.h),
                      SpringPress(
                        onTap: extras.isEmpty ? null : () => setState(() => _open = !_open),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(t.cart.additions(count: extras.length), style: AppTextStyle.subtitle2),
                            AnimatedRotation(
                              duration: AppConstants.normal,
                              turns: _open ? 0.5 : 0,
                              child: AppSvg(AppAssets.arrowIcon, size: 18.r),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                QtyStepper(value: line.quantity, min: 0, onChanged: (q) => cubit.setQuantity(line.key, q)),
              ],
            ),
            AnimatedSize(
              duration: AppConstants.slow,
              curve: AppConstants.glide,
              child: _open
                  ? Padding(
                      padding: EdgeInsetsDirectional.only(top: 8.h, start: 76.w),
                      child: Column(
                        children: [
                          for (final e in extras)
                            Row(
                              children: [
                                Expanded(child: Text(e.name, style: AppTextStyle.subtitle2)),
                                Text(e.price.jod, style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                              ],
                            ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }
}
