import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/cards/order_ticket_card.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/mock/mock_catalog.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `My order details`.
class OrderDetailsPage extends StatelessWidget {
  /// Creates the page.
  const OrderDetailsPage({required this.id, super.key});

  /// Order id.
  final String id;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final order = MockCatalog.orders.firstWhere((o) => o.id == id, orElse: () => MockCatalog.orders.first);
    final shop = getIt<CatalogRepository>().shopNow(order.shopId);
    final accent = order.state.color(colors);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          children: [
            PageHeader(title: t.orders.detailsTitle, titleStart: 35.w),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: StaggerIn(
                index: 2,
                child: Container(
                  height: 70.h,
                  decoration: ShapeDecoration(
                    color: colors.surface,
                    shape: const TicketBorder(),
                    shadows: [BoxShadow(color: colors.shadow.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4))],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 5.w,
                        height: 36.h,
                        decoration: BoxDecoration(
                          color: accent,
                          borderRadius: BorderRadiusDirectional.horizontal(end: Radius.circular(AppDimensions.radiusSm)),
                        ),
                      ),
                      SizedBox(width: 10.w),
                      ShopAvatar(shop.logo, size: 40.r),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(shop.name, style: AppTextStyle.h4.copyWith(height: 1.1)),
                            SizedBox(height: 3.h),
                            Text(shop.tags, style: AppTextStyle.caption),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(t.orders.orderNoShort, style: AppTextStyle.subtitle2),
                          Row(
                            children: [
                              Text(order.number, style: AppTextStyle.h4.copyWith(height: 1.2)),
                              SizedBox(width: 3.w),
                              Text('(${order.state.label})', style: AppTextStyle.subtitle2Bold.copyWith(color: accent)),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(width: 26.w),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 28.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: SectionTitle(
                t.orders.orderItems,
                trailing: Text(t.common.items(count: order.items.length), style: AppTextStyle.subtitle2),
              ),
            ),
            SizedBox(height: 17.h),
            for (final (i, p) in order.items.indexed)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.w, 0, 20.w, 15.h),
                child: StaggerIn(
                  index: i + 3,
                  child: OrderItemTile(product: p),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A compact product row (photo, name, price) used by orders and wallet.
class OrderItemTile extends StatelessWidget {
  /// Creates the row.
  const OrderItemTile({required this.product, super.key});

  /// The product.
  final Product product;

  @override
  Widget build(BuildContext context) => JetCard(
    height: 85.h,
    padding: EdgeInsetsDirectional.all(8.r),
    child: Row(
      children: [
        AppImage(product.image, width: 66.w, height: 69.h, radius: AppDimensions.radiusMd),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(product.name, style: AppTextStyle.subtitle2Bold, maxLines: 1, overflow: TextOverflow.ellipsis),
              SizedBox(height: 12.h),
              Text(product.price.jod, style: AppTextStyle.h4.copyWith(color: context.appColors.tertiary, height: 1)),
            ],
          ),
        ),
      ],
    ),
  );
}
