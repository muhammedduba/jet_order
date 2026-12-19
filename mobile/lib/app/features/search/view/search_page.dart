import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/blur_reveal_text.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/search_field.dart';
import 'package:jet_order/app/config/layouts/lists/menu_row.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/search/controller/search_cubit.dart';
import 'package:jet_order/app/features/search_filter/view/search_filter_sheet.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Search` (tab): the field and recent searches. Removing a word
/// folds its row away.
class SearchPage extends StatelessWidget {
  /// Creates the page.
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => SearchCubit(getIt<CatalogRepository>())..load(), child: const _SearchView());
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  void _go(String q) {
    context.read<SearchCubit>().remember(q);
    context.push(AppRoutes.resultsFor(q));
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    bottom: false,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: BlurRevealText(t.search.title, style: AppTextStyle.h1.copyWith(height: 1)),
        ),
        SizedBox(height: 18.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: SearchField(hint: t.common.searchHint, controller: _q, onSubmitted: _go, onFilter: () => SearchFilterSheet.show(context)),
        ),
        SizedBox(height: 25.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: SectionTitle(t.search.recent),
        ),
        SizedBox(height: 10.h),
        Expanded(
          child: BlocBuilder<SearchCubit, DataState<List<String>>>(
            builder: (context, state) => AppStateBuilder<List<String>>(
              state: state,
              loading: const AppLoadingLayout(rows: 5, rowHeight: 36),
              builder: (context, words) => ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsetsDirectional.zero,
                children: [
                  for (final (i, w) in words.indexed)
                    AnimatedSize(
                      key: ValueKey(w),
                      duration: AppConstants.normal,
                      child: StaggerIn(
                        index: i,
                        child: MenuRow(
                          icon: AppAssets.clockIcon,
                          label: w,
                          trailing: AppAssets.closeIcon,
                          onTap: () => _go(w),
                          onTrailingTap: () => context.read<SearchCubit>().remove(w),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
