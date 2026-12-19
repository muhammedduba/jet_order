import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/brand_confetti.dart';
import 'package:jet_order/app/config/animations/logo_assemble.dart';
import 'package:jet_order/app/config/animations/pop_in.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/lists/summary_block.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_colors.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/features/add_address/view/add_address_sheet.dart';
import 'package:jet_order/app/features/place_order/controller/place_order_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `place order` ("Complete order"). Placing the order melts the
/// button into a check, fires brand-stripe confetti and shows the rocket
/// assembling itself before it launches.
class PlaceOrderPage extends StatelessWidget {
  /// Creates the page.
  const PlaceOrderPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => PlaceOrderCubit(), child: const _PlaceOrderView());
}

class _PlaceOrderView extends StatelessWidget {
  const _PlaceOrderView();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocConsumer<PlaceOrderCubit, PlaceOrderState>(
      listenWhen: (a, b) => a.placed != b.placed,
      listener: (context, s) => HapticFeedback.heavyImpact(),
      builder: (context, s) {
        final cubit = context.read<PlaceOrderCubit>();
        final cart = context.watch<CartCubit>().state;
        return Scaffold(
          body: Stack(
            children: [
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PageHeader(
                        title: t.placeOrder.title,
                        titleStart: 35.w,
                        subtitle: Text(t.placeOrder.subtitle, style: AppTextStyle.subtitle1),
                      ),
                      SizedBox(height: 30.h),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                        child: SectionTitle(
                          t.placeOrder.selectAddress,
                          trailing: SquareIconButton(icon: AppAssets.currentLocationIcon, background: colors.surface, onTap: () => context.push(AppRoutes.map)),
                        ),
                      ),
                      SizedBox(height: 17.h),
                      const _AddressStrip(),
                      SizedBox(height: 25.h),
                      Padding(
                        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SectionTitle(t.placeOrder.paymentMethod),
                            SizedBox(height: 17.h),
                            Wrap(
                              spacing: 18.w,
                              runSpacing: 15.h,
                              children: [
                                for (final (i, (m, icon, label)) in [
                                  (PaymentMethod.cash, AppAssets.cashIcon, t.placeOrder.cash),
                                  (PaymentMethod.visa, AppAssets.visaIcon, t.placeOrder.visa),
                                  (PaymentMethod.zain, AppAssets.zainCashIcon, t.placeOrder.zain),
                                  (PaymentMethod.wallet, AppAssets.walletIcon, t.placeOrder.wallet),
                                ].indexed)
                                  StaggerIn(
                                    index: i + 3,
                                    child: _OptionCard(icon: icon, label: label, selected: s.method == m, onTap: () => cubit.pick(m)),
                                  ),
                              ],
                            ),
                            SizedBox(height: 30.h),
                            SummaryBlock(cart: cart, showDiscount: true),
                            SizedBox(height: 40.h),
                            PrimaryButton(
                              label: t.placeOrder.placeOrder(total: cart.total.jodCompact),
                              phase: s.phase,
                              onPressed: cart.isEmpty ? null : cubit.place,
                            ),
                            SizedBox(height: 30.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (s.placed > 0) _Placed(cart: cart),
              Positioned.fill(
                child: BrandConfetti(
                  trigger: s.placed,
                  colors: const [AppColors.pink, AppColors.orange, AppColors.yellow, AppColors.green, AppColors.lightblue, AppColors.darkblue],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AddressStrip extends StatelessWidget {
  const _AddressStrip();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocBuilder<AddressBookCubit, (List<Address>, String)>(
      builder: (context, book) {
        final list = [...book.$1.reversed];
        return SizedBox(
          height: 74.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            children: [
              SpringPress(
                onTap: () => AddAddressSheet.show(context),
                child: Container(
                  width: 34.w,
                  alignment: Alignment.center,
                  child: AppSvg(AppAssets.plusIcon, color: colors.onSurface),
                ),
              ),
              SizedBox(width: 12.w),
              for (final (i, a) in list.indexed) ...[
                StaggerIn(
                  index: i,
                  offset: const Offset(30, 0),
                  child: SpringPress(
                    onTap: () => context.read<AddressBookCubit>().select(a.id),
                    child: AnimatedContainer(
                      duration: AppConstants.normal,
                      curve: AppConstants.glide,
                      width: 140.w,
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 8.h),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                        border: Border.all(color: a.id == book.$2 ? colors.tertiary : colors.outline, width: a.id == book.$2 ? 1.5 : 1),
                        boxShadow: a.id == book.$2
                            ? [BoxShadow(color: colors.tertiary.withValues(alpha: 0.18), blurRadius: 12, offset: const Offset(0, 4))]
                            : null,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(a.label, style: a.id == book.$2 ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1, maxLines: 1),
                          SizedBox(height: 2.h),
                          Text(a.line, style: AppTextStyle.subtitle2, maxLines: 2, overflow: TextOverflow.ellipsis),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({required this.icon, required this.label, required this.selected, required this.onTap});

  final String icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SpringPress(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.normal,
        curve: AppConstants.glide,
        width: 166.w,
        height: 52.h,
        child: JetCard(
          border: Border.all(color: selected ? colors.tertiary : Colors.transparent, width: 1.5),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 10.w),
          child: Row(
            children: [
              AnimatedScale(duration: AppConstants.slow, curve: AppConstants.pop, scale: selected ? 1.15 : 1, child: AppSvg(icon)),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(label, style: selected ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Placed extends StatefulWidget {
  const _Placed({required this.cart});

  final CartState cart;

  @override
  State<_Placed> createState() => _PlacedState();
}

class _PlacedState extends State<_Placed> {
  bool _launch = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Positioned.fill(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: AppConstants.slow,
        curve: AppConstants.glide,
        builder: (context, v, child) => Opacity(opacity: v, child: child),
        child: ColoredBox(
          color: colors.surface.withValues(alpha: 0.96),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 30.w),
              child: Column(
                children: [
                  const Spacer(),
                  LogoAssemble(asset: AppAssets.logo, size: Size(89.w, 143.h), launch: _launch, duration: const Duration(milliseconds: 1100)),
                  SizedBox(height: 30.h),
                  PopIn(
                    delay: const Duration(milliseconds: 500),
                    child: Text(t.placeOrder.placed, style: AppTextStyle.h2.copyWith(height: 1.1), textAlign: TextAlign.center),
                  ),
                  SizedBox(height: 10.h),
                  PopIn(
                    delay: const Duration(milliseconds: 650),
                    child: Text(t.placeOrder.placedBody, style: AppTextStyle.body, textAlign: TextAlign.center),
                  ),
                  const Spacer(),
                  PrimaryButton(
                    label: t.placeOrder.backHome,
                    onPressed: () async {
                      setState(() => _launch = true);
                      await Future<void>.delayed(const Duration(milliseconds: 520));
                      if (!context.mounted) return;
                      context.read<CartCubit>().clear();
                      context.go(AppRoutes.home);
                    },
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
