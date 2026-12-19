import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/fly_to_cart.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/cart_bar.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/buttons/qty_stepper.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/buttons/wishlist_button.dart';
import 'package:jet_order/app/config/layouts/inputs/app_text_field.dart';
import 'package:jet_order/app/config/layouts/selection/choice_row.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_shadows.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/cart/cart_cubit.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/product/controller/product_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Product` (four variants). The photo flies in from the card, the
/// price rolls as options change and Add To Cart throws the photo into the
/// cart.
class ProductPage extends StatelessWidget {
  /// Creates the page.
  const ProductPage({required this.id, super.key});

  /// Product id.
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => ProductCubit(getIt<CatalogRepository>(), id)..load(), child: const _ProductView());
}

class _ProductView extends StatefulWidget {
  const _ProductView();

  @override
  State<_ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<_ProductView> {
  final GlobalKey _photo = GlobalKey();
  final ScrollController _scroll = ScrollController();
  bool _added = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _add(ProductState s) {
    final line = s.line!;
    FlyToCart.launch(
      context,
      from: _photo,
      image: AssetImage(line.product.image),
      onArrive: () {
        context.read<CartCubit>().add(line);
        setState(() => _added = true);
        JetToast.show(context, t.product.added);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      backgroundColor: colors.surface,
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, s) {
          final p = s.product;
          if (p == null) return const SizedBox.shrink();
          final cubit = context.read<ProductCubit>();
          return Stack(
            children: [
              SingleChildScrollView(
                controller: _scroll,
                physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                padding: EdgeInsetsDirectional.only(top: top + 20.h, bottom: 220.h),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        top: 162.h,
                        child: DecoratedBox(
                          decoration: BoxDecoration(color: colors.secondary.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(17.r)),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const JetBackButton(),
                              const Spacer(),
                              SquareIconButton(
                                icon: AppAssets.shareIcon,
                                background: colors.secondary,
                                iconColor: colors.onSecondary,
                                onTap: () => JetToast.show(context, p.name),
                              ),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 15.w),
                            child: _Photo(product: p, photoKey: _photo, scroll: _scroll),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.symmetric(horizontal: 15.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 20.h),
                                StaggerIn(index: 2, child: Text(p.name, style: AppTextStyle.h3.copyWith(height: 1.1))),
                                SizedBox(height: 8.h),
                                StaggerIn(index: 3, child: Text(p.description, style: AppTextStyle.body)),
                                _divider(context),
                                StaggerIn(
                                  index: 4,
                                  child: _Group(
                                    title: t.product.variation,
                                    hint: t.product.var1,
                                    children: [
                                      for (final v in p.variations)
                                        ChoiceRow(
                                          selected: s.variation?.id == v.id,
                                          onTap: () => cubit.pick(v),
                                          child: _OptionText(option: v, bold: s.variation?.id == v.id),
                                        ),
                                    ],
                                  ),
                                ),
                                _divider(context),
                                StaggerIn(
                                  index: 5,
                                  child: _Group(
                                    title: t.product.addition,
                                    hint: t.product.add1,
                                    children: [
                                      for (final a in p.additions)
                                        ChoiceRow(
                                          square: true,
                                          selected: s.additions.contains(a.id),
                                          onTap: () => cubit.toggle(a),
                                          child: _OptionText(option: a, bold: s.additions.contains(a.id)),
                                        ),
                                    ],
                                  ),
                                ),
                                _divider(context),
                                StaggerIn(index: 6, child: Text(t.product.specialInstructions, style: AppTextStyle.h3.copyWith(height: 1))),
                                SizedBox(height: 17.h),
                                StaggerIn(
                                  index: 7,
                                  child: AppTextField(label: '', hint: t.common.yourNotes, maxLines: 4),
                                ),
                                SizedBox(height: 20.h),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                start: 0,
                end: 0,
                bottom: 0,
                child: _BottomPanel(state: s, added: _added, onAdd: () => _add(s)),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _divider(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.symmetric(vertical: 20.h),
    child: Divider(height: 1, thickness: 1, color: context.appColors.outline),
  );
}

class _Photo extends StatelessWidget {
  const _Photo({required this.product, required this.photoKey, required this.scroll});

  final Product product;
  final GlobalKey photoKey;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      height: 254.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppDimensions.radiusXl), boxShadow: AppShadows.card),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedBuilder(
              animation: scroll,
              builder: (context, child) {
                final o = scroll.hasClients ? scroll.offset : 0.0;
                return Transform.translate(
                  offset: Offset(0, o.clamp(-200, 300) * 0.25),
                  child: Transform.scale(scale: 1.08 + (o < 0 ? -o / 600 : 0), child: child),
                );
              },
              child: Hero(
                tag: AppHeroTags.productImage(product.id),
                child: Image.asset(product.image, key: photoKey, fit: BoxFit.cover),
              ),
            ),
            if (product.discountPercent != null)
              PositionedDirectional(
                top: 10.h,
                end: 10.w,
                child: Container(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 6.h),
                  decoration: BoxDecoration(color: colors.surface.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
                  child: Text(t.common.off(percent: product.discountPercent!), style: AppTextStyle.subtitle1),
                ),
              ),
            PositionedDirectional(
              bottom: 10.h,
              end: 10.w,
              child: WishlistButton(productId: product.id),
            ),
          ],
        ),
      ),
    );
  }
}

class _Group extends StatelessWidget {
  const _Group({required this.title, required this.hint, required this.children});

  final String title;
  final String hint;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: EdgeInsetsDirectional.only(start: 4.w),
        child: Text(title, style: AppTextStyle.h3.copyWith(height: 1)),
      ),
      Padding(
        padding: EdgeInsetsDirectional.only(start: 8.w, top: 2.h, bottom: 8.h),
        child: Text(hint, style: AppTextStyle.caption),
      ),
      ...children,
    ],
  );
}

class _OptionText extends StatelessWidget {
  const _OptionText({required this.option, required this.bold});

  final ProductOption option;
  final bool bold;

  @override
  Widget build(BuildContext context) => AnimatedDefaultTextStyle(
    duration: AppConstants.normal,
    style: (bold ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1).copyWith(color: context.appColors.onSurface),
    child: Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '${option.name} - '),
          TextSpan(
            text: option.price.jod,
            style: AppTextStyle.subtitle1Bold.copyWith(color: context.appColors.tertiary),
          ),
        ],
      ),
    ),
  );
}

class _BottomPanel extends StatelessWidget {
  const _BottomPanel({required this.state, required this.added, required this.onAdd});

  final ProductState state;
  final bool added;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final p = state.product!;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSize(
          duration: AppConstants.slow,
          curve: AppConstants.glide,
          child: added ? const CartBar() : const SizedBox(width: double.infinity),
        ),
        Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadiusDirectional.vertical(top: Radius.circular(17.r)),
            boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, -4))],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.w, 18.h, 20.w, 18.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      if (p.oldPrice != null) ...[
                        Text(
                          p.oldPrice!.jodFixed,
                          style: AppTextStyle.subtitle1Bold.copyWith(decoration: TextDecoration.lineThrough, color: colors.onSurface.withValues(alpha: 0.6)),
                        ),
                        SizedBox(width: 10.w),
                      ],
                      RollingText(state.total.jodFixed, style: AppTextStyle.h2.copyWith(color: colors.tertiary, height: 1.1)),
                      const Spacer(),
                      QtyStepper(value: state.quantity, onChanged: context.read<ProductCubit>().setQuantity),
                    ],
                  ),
                  SizedBox(height: 14.h),
                  PrimaryButton(label: t.product.addToCart, onPressed: onAdd),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
