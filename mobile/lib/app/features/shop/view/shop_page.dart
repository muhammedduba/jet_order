import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/cart_bar.dart';
import 'package:jet_order/app/config/layouts/buttons/view_mode_toggle.dart';
import 'package:jet_order/app/config/layouts/cards/product_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/search_field.dart';
import 'package:jet_order/app/config/layouts/media/ads_carousel.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/nav/jet_tab_strip.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/shop/controller/shop_cubit.dart';
import 'package:jet_order/app/features/shop/view/widgets/shop_cover.dart';
import 'package:jet_order/app/features/shop/view/widgets/shop_info.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Shope` (all six variants: grid, list, groceries, with cart bar).
class ShopPage extends StatelessWidget {
  /// Creates the page.
  const ShopPage({required this.id, super.key});

  /// Shop id.
  final String id;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => ShopCubit(getIt<CatalogRepository>(), id)..load(),
    child: Scaffold(
      backgroundColor: context.appColors.surface,
      body: BlocBuilder<ShopCubit, DataState<Shop>>(
        builder: (context, state) => AppStateBuilder<Shop>(
          state: state,
          onRetry: context.read<ShopCubit>().load,
          loading: SafeArea(child: AppLoadingLayout(rows: 4, rowHeight: 200.h)),
          builder: (context, shop) => _ShopView(shop: shop),
        ),
      ),
    ),
  );
}

class _ShopView extends StatefulWidget {
  const _ShopView({required this.shop});

  final Shop shop;

  @override
  State<_ShopView> createState() => _ShopViewState();
}

class _ShopViewState extends State<_ShopView> {
  final ScrollController _scroll = ScrollController();
  late final List<GlobalKey> _keys = List.generate(widget.shop.sections.length, (_) => GlobalKey());
  int _tab = 0;
  bool _grid = true;
  bool _jumping = false;

  bool get _groceries => widget.shop.kind == ShopKind.groceries;

  List<String> get _tabs => widget.shop.tabs.isEmpty ? [for (final s in widget.shop.sections) s.name] : widget.shop.tabs;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_spy);
  }

  void _spy() {
    if (_jumping) return;
    final line = MediaQuery.paddingOf(context).top + 140.h;
    var active = 0;
    for (final (i, k) in _keys.indexed) {
      final box = k.currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= line) active = i;
    }
    final tab = _tabs.indexOf(widget.shop.sections[active].name);
    if (tab >= 0 && tab != _tab) setState(() => _tab = tab);
  }

  Future<void> _jump(int tab) async {
    setState(() => _tab = tab);
    final section = widget.shop.sections.indexWhere((s) => s.name == _tabs[tab]);
    final ctx = section < 0 ? null : _keys[section].currentContext;
    if (ctx == null) return;
    _jumping = true;
    await Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: AppConstants.morph,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      alignment: 0.12,
    );
    _jumping = false;
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _openProduct(Product p) => context.push(AppRoutes.productOf(p.id));

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final shop = widget.shop;
    final top = MediaQuery.paddingOf(context).top;
    return Stack(
      children: [
        CustomScrollView(
          controller: _scroll,
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.w, top + 20.h, 20.w, 0),
                child: Column(
                  children: [
                    ShopCover(shop: shop, scroll: _scroll, onShare: () => JetToast.show(context, shop.name)),
                    ShopInfo(shop: shop),
                    if (_groceries) ...[
                      SizedBox(height: 18.h),
                      StaggerIn(
                        index: 4,
                        child: SearchField(hint: t.common.searchHint, editable: false, onTap: () => context.push(AppRoutes.resultsFor(shop.name))),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabsHeader(
                top: top,
                child: JetTabStrip(
                  tabs: _tabs,
                  index: _tab,
                  onTap: _jump,
                  leading: _groceries ? null : AppSvg(AppAssets.menuIcon, color: colors.onSurface),
                ),
              ),
            ),
            for (final (i, section) in shop.sections.indexed) ...[
              SliverToBoxAdapter(
                key: _keys[i],
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.w, 18.h, 20.w, 12.h),
                  child: SectionTitle(
                    section.name,
                    trailing: _groceries
                        ? Text(t.common.seeAll.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary))
                        : (i == 0 ? ViewModeToggle(grid: _grid, onChanged: (g) => setState(() => _grid = g)) : null),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: _groceries
                    ? _Row(products: section.products, onOpen: _openProduct)
                    : _Grid(products: section.products, grid: _grid, onOpen: _openProduct),
              ),
              if (i == 0 && !_groceries)
                SliverToBoxAdapter(
                  child: Padding(padding: EdgeInsetsDirectional.fromSTEB(20.w, 15.h, 20.w, 0), child: const AdsCarousel()),
                ),
            ],
            SliverToBoxAdapter(child: SizedBox(height: 120.h)),
          ],
        ),
        const PositionedDirectional(start: 0, end: 0, bottom: 0, child: CartBar()),
      ],
    );
  }
}

class _TabsHeader extends SliverPersistentHeaderDelegate {
  _TabsHeader({required this.top, required this.child});

  final double top;
  final Widget child;

  @override
  double get maxExtent => 56.h + top;

  @override
  double get minExtent => 56.h + top;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final colors = context.appColors;
    final stuck = overlapsContent || shrinkOffset > 0;
    return AnimatedContainer(
      duration: AppConstants.normal,
      padding: EdgeInsetsDirectional.only(top: stuck ? top : 0),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surface,
        boxShadow: stuck ? [BoxShadow(color: colors.shadow.withValues(alpha: 0.07), blurRadius: 10, offset: const Offset(0, 3))] : null,
      ),
      child: child,
    );
  }

  @override
  bool shouldRebuild(covariant _TabsHeader old) => true;
}

class _Grid extends StatelessWidget {
  const _Grid({required this.products, required this.grid, required this.onOpen});

  final List<Product> products;
  final bool grid;
  final ValueChanged<Product> onOpen;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
    child: AnimatedSwitcher(
      duration: AppConstants.slow,
      switchInCurve: AppConstants.glide,
      transitionBuilder: (c, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(scale: Tween<double>(begin: 0.95, end: 1).animate(a), child: c),
      ),
      child: grid
          ? Wrap(
              key: const ValueKey('grid'),
              spacing: 18.w,
              runSpacing: 15.h,
              children: [
                for (final (i, p) in products.indexed)
                  StaggerIn(
                    index: i,
                    child: ProductCard(product: p, onTap: () => onOpen(p)),
                  ),
              ],
            )
          : Column(
              key: const ValueKey('list'),
              children: [
                for (final (i, p) in products.indexed)
                  Padding(
                    padding: EdgeInsetsDirectional.only(bottom: 15.h),
                    child: StaggerIn(
                      index: i,
                      offset: const Offset(30, 0),
                      child: ProductCard(product: p, list: true, onTap: () => onOpen(p)),
                    ),
                  ),
              ],
            ),
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.products, required this.onOpen});

  final List<Product> products;
  final ValueChanged<Product> onOpen;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 250.h,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      clipBehavior: Clip.none,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
      itemCount: products.length,
      separatorBuilder: (_, _) => SizedBox(width: 18.w),
      itemBuilder: (context, i) => Align(
        alignment: AlignmentDirectional.topStart,
        child: StaggerIn(
          index: i,
          offset: const Offset(40, 0),
          child: ProductCard(product: products[i], onTap: () => onOpen(products[i])),
        ),
      ),
    ),
  );
}
