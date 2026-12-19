import 'dart:math' as math;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/buttons/view_mode_toggle.dart';
import 'package:jet_order/app/config/layouts/cards/place_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/search_field.dart';
import 'package:jet_order/app/config/layouts/media/ads_carousel.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/mock/mock_catalog.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/category/controller/category_cubit.dart';
import 'package:jet_order/app/features/category/view/widgets/sub_category_strip.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Category` (Food, Groceries) and `Category_scroll`: the header
/// folds into a compact bar as the places scroll up.
class CategoryPage extends StatelessWidget {
  /// Creates the page.
  const CategoryPage({required this.kind, super.key});

  /// Which category.
  final ShopKind kind;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => CategoryCubit(getIt<CatalogRepository>(), kind)..load(),
    child: _CategoryView(kind: kind),
  );
}

class _CategoryView extends StatefulWidget {
  const _CategoryView({required this.kind});

  final ShopKind kind;

  @override
  State<_CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<_CategoryView> {
  bool _grid = true;
  String? _sub;

  (String, String, String) get _info => switch (widget.kind) {
    ShopKind.food => (t.home.food, t.home.foodSub, AppAssets.foodVector),
    ShopKind.groceries => (t.home.groceries, t.home.groceriesSub, AppAssets.groceriesVector),
    ShopKind.mobile => (t.home.mobile, t.home.mobileSub, AppAssets.mobileVector),
    ShopKind.clothes => (t.home.clothes, t.home.clothesSub, AppAssets.clothVector),
    ShopKind.flowers => (t.home.flowers, '', AppAssets.flowersVector),
    ShopKind.perfumes => (t.home.perfumes, '', AppAssets.perfumeVector),
    ShopKind.toys => (t.home.toys, '', AppAssets.toysVector),
  };

  @override
  Widget build(BuildContext context) {
    final (title, sub, vector) = _info;
    final groceries = widget.kind == ShopKind.groceries;
    final subs = groceries ? MockCatalog.grocerySubs : MockCatalog.foodSubs;
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _CategoryHeader(
              top: top,
              kind: widget.kind,
              title: title,
              subtitle: sub,
              vector: vector,
              subs: subs,
              badges: groceries,
              selected: _sub,
              onSelect: (s) => setState(() => _sub = s),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.w, 10.h, 20.w, 12.h),
              child: SectionTitle(
                t.category.findPlace(name: title),
                trailing: ViewModeToggle(grid: _grid, onChanged: (g) => setState(() => _grid = g)),
              ),
            ),
          ),
          BlocBuilder<CategoryCubit, DataState<List<Shop>>>(
            builder: (context, state) => SliverToBoxAdapter(
              child: AppStateBuilder<List<Shop>>(
                state: state,
                onRetry: context.read<CategoryCubit>().load,
                loading: const AppLoadingLayout(rows: 4, rowHeight: 133),
                builder: (context, shops) => AnimatedSwitcher(
                  duration: AppConstants.slow,
                  switchInCurve: AppConstants.glide,
                  transitionBuilder: (c, a) => FadeTransition(
                    opacity: a,
                    child: ScaleTransition(scale: Tween<double>(begin: 0.96, end: 1).animate(a), child: c),
                  ),
                  child: _Places(key: ValueKey('$_grid$_sub'), shops: _sub == null ? shops : [...shops.reversed], grid: _grid),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 40.h)),
        ],
      ),
    );
  }
}

class _Places extends StatelessWidget {
  const _Places({required this.shops, required this.grid, super.key});

  final List<Shop> shops;
  final bool grid;

  @override
  Widget build(BuildContext context) {
    void open(Shop s) => context.push(AppRoutes.shopOf(s.id));
    final first = shops.take(4).toList();
    final rest = shops.length > 4 ? shops.sublist(4) : <Shop>[];
    final more = [...rest, ...first.reversed];
    Widget block(List<Shop> list, int offset) {
      if (!grid) {
        return Column(
          children: [
            for (final (i, s) in list.indexed)
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 15.h),
                child: StaggerIn(
                  index: offset + i,
                  child: PlaceCard(shop: s, wide: true, onTap: () => open(s)),
                ),
              ),
          ],
        );
      }
      return Wrap(
        spacing: 18.w,
        runSpacing: 15.h,
        children: [
          for (final (i, s) in list.indexed)
            SizedBox(
              width: 166.w,
              child: StaggerIn(
                index: offset + i,
                child: PlaceCard(shop: s, onTap: () => open(s)),
              ),
            ),
        ],
      );
    }

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          block(first, 0),
          SizedBox(height: 15.h),
          StaggerIn(index: 4, child: const AdsCarousel()),
          SizedBox(height: 15.h),
          block(more, 5),
        ],
      ),
    );
  }
}

class _CategoryHeader extends SliverPersistentHeaderDelegate {
  _CategoryHeader({
    required this.top,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.vector,
    required this.subs,
    required this.badges,
    required this.selected,
    required this.onSelect,
  });

  final double top;
  final ShopKind kind;
  final String title;
  final String subtitle;
  final String vector;
  final List<SubCategory> subs;
  final bool badges;
  final String? selected;
  final ValueChanged<String?> onSelect;

  @override
  double get maxExtent => top + (badges ? 312.h : 296.h);

  @override
  double get minExtent => top + 150.h;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.appColors;
    final p = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final e = AppConstants.morph.transform(p);
    double lerp(double a, double b) => a + (b - a) * e;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final titleScale = lerp(1, 0.62);
    final stripTop = top + lerp(badges ? 150.h : 140.h, 66.h);
    final searchTop = stripTop + lerp(badges ? 104.h : 90.h, 44.h);
    return Material(
      color: colors.surface,
      elevation: 0,
      child: Stack(
        children: [
          PositionedDirectional(start: 20.w, top: top + 26.h, child: const JetBackButton()),
          PositionedDirectional(
            start: lerp(35.w, 62.w),
            top: top + lerp(68.h, 26.h),
            child: Transform.scale(
              scale: titleScale,
              alignment: rtl ? AlignmentDirectional.topEnd.resolve(TextDirection.rtl) : Alignment.topLeft,
              child: Text(title, style: AppTextStyle.h1.copyWith(height: 1)),
            ),
          ),
          PositionedDirectional(
            start: 35.w,
            top: top + 104.h,
            child: Opacity(
              opacity: (1 - p * 2.5).clamp(0, 1),
              child: StaggerIn(index: 2, child: Text(subtitle, style: AppTextStyle.subtitle2)),
            ),
          ),
          PositionedDirectional(
            end: lerp(35.w, 20.w),
            top: top + lerp(58.h, 22.h),
            child: Transform.rotate(
              angle: -0.25 * e,
              child: Hero(
                tag: AppHeroTags.category(kind.name),
                child: AppSvg(vector, size: lerp(80.r, 36.r)),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: stripTop,
            child: SubCategoryStrip(subs: subs, selected: selected, onSelect: onSelect, progress: p, badges: badges),
          ),
          PositionedDirectional(
            start: 20.w,
            end: 20.w,
            top: searchTop,
            child: SearchField(hint: t.common.searchHint, editable: false, onTap: () => context.push(AppRoutes.resultsFor(''))),
          ),
          if (p > 0.95)
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Container(
                height: 1,
                decoration: BoxDecoration(
                  boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.08), blurRadius: 8, offset: Offset(0, math.max(1, 3 * p)))],
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _CategoryHeader old) => old.selected != selected || old.top != top || old.title != title;
}
