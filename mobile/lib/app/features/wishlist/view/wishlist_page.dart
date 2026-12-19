import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/blur_reveal_text.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/product_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/media/ads_carousel.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/nav/jet_tab_strip.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/wishlist/wishlist_cubit.dart';
import 'package:jet_order/app/features/wishlist/controller/wishlist_sections.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Wishlist` (tab). Unliked items shrink out of the grid.
class WishlistPage extends StatefulWidget {
  /// Creates the page.
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final tabs = ['fruits', 'Drinks', 'Pork ribs', 'Babaocai', 'Smoked plum'];
    return SafeArea(
      bottom: false,
      child: BlocBuilder<WishlistCubit, Set<String>>(
        builder: (context, liked) {
          final sections = WishlistSections.build(liked);
          return CustomScrollView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.w, 20.h, 20.w, 16.h),
                  child: BlurRevealText(t.wishlist.title, style: AppTextStyle.h1.copyWith(height: 1)),
                ),
              ),
              SliverToBoxAdapter(
                child: JetTabStrip(
                  tabs: tabs,
                  index: _tab,
                  onTap: (i) => setState(() => _tab = i),
                  leading: AppSvg(AppAssets.menuIcon, color: colors.onSurface),
                ),
              ),
              if (sections.isEmpty)
                SliverToBoxAdapter(
                  child: AppEmptyDataLayout(title: t.common.emptyTitle, body: t.common.emptyBody),
                )
              else
                for (final (si, s) in sections.indexed) ...[
                  SliverToBoxAdapter(
                    child: Padding(padding: EdgeInsetsDirectional.fromSTEB(25.w, 18.h, 20.w, 12.h), child: SectionTitle(s.name)),
                  ),
                  SliverPadding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    sliver: SliverToBoxAdapter(
                      child: Wrap(
                        spacing: 18.w,
                        runSpacing: 15.h,
                        children: [
                          for (final (i, p) in s.products.indexed)
                            AnimatedSwitcher(
                              key: ValueKey(p.id),
                              duration: AppConstants.slow,
                              child: StaggerIn(
                                index: i,
                                child: ProductCard(product: p, heroPrefix: 'w', onTap: () => context.push(AppRoutes.productOf(p.id))),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (si == 0)
                    SliverToBoxAdapter(
                      child: Padding(padding: EdgeInsetsDirectional.fromSTEB(20.w, 15.h, 20.w, 0), child: const AdsCarousel()),
                    ),
                ],
              SliverToBoxAdapter(child: SizedBox(height: 40.h)),
            ],
          );
        },
      ),
    );
  }
}
