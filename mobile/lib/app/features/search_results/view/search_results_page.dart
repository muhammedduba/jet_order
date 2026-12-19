import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/place_card.dart';
import 'package:jet_order/app/config/layouts/cards/product_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/search_field.dart';
import 'package:jet_order/app/config/layouts/nav/jet_tab_strip.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/search_filter/view/search_filter_sheet.dart';
import 'package:jet_order/app/features/search_results/controller/search_results_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Search results - 1` (products) and `- 2` (stores). Swipe or tap
/// the tabs; the pages slide like a native pager.
class SearchResultsPage extends StatelessWidget {
  /// Creates the page.
  const SearchResultsPage({required this.query, super.key});

  /// The search words.
  final String query;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SearchResultsCubit(getIt<CatalogRepository>(), query.isEmpty ? 'Mac Laptop' : query)..load(),
    child: _ResultsView(query: query.isEmpty ? 'Mac Laptop' : query),
  );
}

class _ResultsView extends StatefulWidget {
  const _ResultsView({required this.query});

  final String query;

  @override
  State<_ResultsView> createState() => _ResultsViewState();
}

class _ResultsViewState extends State<_ResultsView> {
  late final _q = TextEditingController(text: widget.query);
  final _pager = PageController();
  int _tab = 0;

  @override
  void dispose() {
    _q.dispose();
    _pager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SearchResultsCubit>();
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<SearchResultsCubit, DataState<(List<Product>, List<Shop>)>>(
          builder: (context, state) {
            final count = (state.data?.$1.length ?? 0) + (state.data?.$2.length ?? 0);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PageHeader(
                  title: t.search.title,
                  titleStart: 35.w,
                  subtitle: AnimatedSwitcher(
                    duration: AppConstants.normal,
                    child: Text.rich(
                      key: ValueKey('$count${cubit.query}'),
                      TextSpan(
                        style: AppTextStyle.subtitle1,
                        children: [
                          TextSpan(text: t.search.resultsStart(count: count)),
                          TextSpan(text: cubit.query, style: AppTextStyle.subtitle1Bold),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                  child: SearchField(
                    hint: t.common.searchHint,
                    controller: _q,
                    bold: true,
                    onSubmitted: cubit.searchFor,
                    onFilter: () => SearchFilterSheet.show(context),
                  ),
                ),
                SizedBox(height: 20.h),
                Center(
                  child: JetTabStrip(
                    tabs: [t.search.products, t.search.stores],
                    index: _tab,
                    gap: 120.w,
                    onTap: (i) => _pager.animateToPage(i, duration: AppConstants.slow, curve: AppConstants.morph),
                  ),
                ),
                SizedBox(height: 14.h),
                Expanded(
                  child: AppStateBuilder<(List<Product>, List<Shop>)>(
                    state: state,
                    onRetry: cubit.load,
                    loading: const AppLoadingLayout(rows: 3, rowHeight: 235),
                    builder: (context, data) => PageView(
                      controller: _pager,
                      onPageChanged: (i) => setState(() => _tab = i),
                      children: [
                        ListView(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsetsDirectional.fromSTEB(20.w, 4.h, 20.w, 30.h),
                          children: [
                            Wrap(
                              spacing: 18.w,
                              runSpacing: 15.h,
                              children: [
                                for (final (i, p) in data.$1.indexed)
                                  StaggerIn(
                                    index: i,
                                    child: ProductCard(product: p, heroPrefix: 's', onTap: () => context.push(AppRoutes.productOf(p.id))),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        ListView(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsetsDirectional.fromSTEB(20.w, 4.h, 20.w, 30.h),
                          children: [
                            Wrap(
                              spacing: 18.w,
                              runSpacing: 15.h,
                              children: [
                                for (final (i, s) in data.$2.indexed)
                                  SizedBox(
                                    width: 166.w,
                                    child: StaggerIn(
                                      index: i,
                                      child: PlaceCard(shop: s, onTap: () => context.push(AppRoutes.shopOf(s.id))),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
