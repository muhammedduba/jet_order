import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/jet_refresh.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/category_tile.dart';
import 'package:jet_order/app/config/layouts/cards/place_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/media/ads_carousel.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/home/controller/home_cubit.dart';
import 'package:jet_order/app/features/home/view/widgets/home_header.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Home`.
class HomePage extends StatelessWidget {
  /// Creates the page.
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => HomeCubit(getIt<CatalogRepository>())..load(), child: const _HomeView());
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  void _open(BuildContext context, ShopKind kind) => context.push(AppRoutes.categoryOf(kind.name));

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final gap = 15.h;
    return SafeArea(
      bottom: false,
      child: JetRefresh(
        rocket: AppAssets.logo,
        onRefresh: cubit.load,
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          padding: EdgeInsetsDirectional.only(bottom: 28.h),
          children: [
            const HomeHeader(),
            SizedBox(height: 15.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: const StaggerIn(index: 2, child: AdsCarousel(pages: 3)),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  StaggerIn(index: 3, child: SectionTitle(t.home.whatYouWant)),
                  SizedBox(height: 17.h),
                  StaggerIn(
                    index: 4,
                    child: CategoryTile(
                      id: ShopKind.food.name,
                      title: t.home.food,
                      subtitle: t.home.foodSub,
                      vector: AppAssets.foodVector,
                      size: CategoryTileSize.wide,
                      onTap: () => _open(context, ShopKind.food),
                    ),
                  ),
                  SizedBox(height: gap),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: StaggerIn(
                          index: 5,
                          child: CategoryTile(
                            id: ShopKind.groceries.name,
                            title: t.home.groceries,
                            subtitle: t.home.groceriesSub,
                            vector: AppAssets.groceriesVector,
                            size: CategoryTileSize.tall,
                            onTap: () => _open(context, ShopKind.groceries),
                          ),
                        ),
                      ),
                      SizedBox(width: 18.w),
                      Expanded(
                        child: Column(
                          children: [
                            StaggerIn(
                              index: 6,
                              child: CategoryTile(
                                id: ShopKind.mobile.name,
                                title: t.home.mobile,
                                subtitle: t.home.mobileSub,
                                vector: AppAssets.mobileVector,
                                size: CategoryTileSize.short,
                                onTap: () => _open(context, ShopKind.mobile),
                              ),
                            ),
                            SizedBox(height: gap),
                            StaggerIn(
                              index: 7,
                              child: CategoryTile(
                                id: ShopKind.clothes.name,
                                title: t.home.clothes,
                                subtitle: t.home.clothesSub,
                                vector: AppAssets.clothVector,
                                size: CategoryTileSize.short,
                                onTap: () => _open(context, ShopKind.clothes),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: gap),
                  Row(
                    children: [
                      for (final (i, (kind, title, vector)) in [
                        (ShopKind.flowers, t.home.flowers, AppAssets.flowersVector),
                        (ShopKind.perfumes, t.home.perfumes, AppAssets.perfumeVector),
                        (ShopKind.toys, t.home.toys, AppAssets.toysVector),
                      ].indexed) ...[
                        if (i > 0) SizedBox(width: 20.w),
                        Expanded(
                          child: StaggerIn(
                            index: 8 + i,
                            child: CategoryTile(id: kind.name, title: title, vector: vector, size: CategoryTileSize.small, onTap: () => _open(context, kind)),
                          ),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 25.h),
                  StaggerIn(index: 11, child: SectionTitle(t.home.popularNear)),
                ],
              ),
            ),
            SizedBox(height: 17.h),
            SizedBox(
              height: 150.h,
              child: BlocBuilder<HomeCubit, DataState<List<Shop>>>(
                builder: (context, state) => AppStateBuilder<List<Shop>>(
                  state: state,
                  onRetry: cubit.load,
                  loading: const AppLoadingLayout(rows: 1, rowHeight: 133),
                  builder: (context, shops) => ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    clipBehavior: Clip.none,
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    itemCount: shops.length,
                    separatorBuilder: (_, _) => SizedBox(width: 18.w),
                    itemBuilder: (context, i) => Align(
                      alignment: AlignmentDirectional.topStart,
                      child: StaggerIn(
                        index: i,
                        offset: const Offset(40, 0),
                        child: PlaceCard(shop: shops[i], wide: true, onTap: () => context.push(AppRoutes.shopOf(shops[i].id))),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
