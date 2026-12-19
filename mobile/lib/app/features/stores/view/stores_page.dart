import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/place_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/stores/controller/stores_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Stores` ("Stores you follow").
class StoresPage extends StatelessWidget {
  /// Creates the page.
  const StoresPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => StoresCubit(getIt<CatalogRepository>())..load(),
    child: Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          children: [
            PageHeader(
              title: t.stores.title,
              titleStart: 35.w,
              subtitle: Text(t.stores.subtitle, style: AppTextStyle.subtitle1),
            ),
            SizedBox(height: 25.h),
            BlocBuilder<StoresCubit, DataState<List<Shop>>>(
              builder: (context, state) => AppStateBuilder<List<Shop>>(
                state: state,
                onRetry: context.read<StoresCubit>().load,
                loading: const AppLoadingLayout(rows: 2, rowHeight: 133),
                builder: (context, shops) => Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                  child: Wrap(
                    spacing: 18.w,
                    runSpacing: 15.h,
                    children: [
                      for (final (i, s) in shops.indexed)
                        SizedBox(
                          width: 166.w,
                          child: StaggerIn(
                            index: i,
                            child: PlaceCard(shop: s, onTap: () => context.push(AppRoutes.shopOf(s.id))),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
