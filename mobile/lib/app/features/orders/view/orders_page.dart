import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/jet_refresh.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/order_ticket_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/states/app_state_builder.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:jet_order/app/core/data/models/order.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/orders/controller/orders_cubit.dart';
import 'package:jet_order/app/features/orders/view/ticket_print_in.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `My orders`: the tickets slide out one after another as if
/// printed, and pulling down launches the refresh rocket.
class OrdersPage extends StatelessWidget {
  /// Creates the page.
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = getIt<CatalogRepository>();
    return BlocProvider(
      create: (_) => OrdersCubit(repo)..load(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<OrdersCubit>();
          return Scaffold(
            body: SafeArea(
              child: JetRefresh(
                rocket: AppAssets.logo,
                top: 150.h,
                onRefresh: cubit.load,
                child: ListView(
                  physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
                  children: [
                    PageHeader(
                      title: t.orders.title,
                      titleStart: 35.w,
                      subtitle: Text.rich(
                        TextSpan(
                          style: AppTextStyle.subtitle1,
                          children: [
                            TextSpan(text: t.orders.subtitleStart),
                            TextSpan(text: t.orders.subtitleBrand, style: AppTextStyle.subtitle1Bold),
                            TextSpan(text: t.orders.subtitleEnd),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    BlocBuilder<OrdersCubit, DataState<List<Order>>>(
                      builder: (context, state) => AppStateBuilder<List<Order>>(
                        state: state,
                        onRetry: cubit.load,
                        builder: (context, orders) => Padding(
                          padding: EdgeInsetsDirectional.only(start: 20.w, end: 22.w),
                          child: Column(
                            children: [
                              for (final (i, o) in orders.indexed)
                                Padding(
                                  padding: EdgeInsetsDirectional.only(bottom: 15.h),
                                  child: TicketPrintIn(
                                    index: i,
                                    child: OrderTicketCard(order: o, shopName: repo.shopNow(o.shopId).name, onTap: () => context.push(AppRoutes.orderOf(o.id))),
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
        },
      ),
    );
  }
}
