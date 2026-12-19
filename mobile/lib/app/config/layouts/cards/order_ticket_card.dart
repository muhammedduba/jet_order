import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/enums/order_state.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/themes/app_colors_extension.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/order.dart';
import 'package:material_ui/material_ui.dart';

/// Color and label of an [OrderState].
extension OrderStateStyle on OrderState {
  /// Accent color from the Figma `order_bill` variants.
  Color color(AppColorsExtension c) => switch (this) {
    OrderState.active => c.success,
    OrderState.delivered => c.tertiary,
    OrderState.pending => c.warning,
    OrderState.canceled => c.error,
    OrderState.refunded => c.primary,
  };

  /// Translated label.
  String get label => switch (this) {
    OrderState.active => t.orders.active,
    OrderState.delivered => t.orders.delivered,
    OrderState.pending => t.orders.pending,
    OrderState.canceled => t.orders.canceled,
    OrderState.refunded => t.orders.refunded,
  };
}

/// The wavy-edged ticket shape of Figma `order_bill` (348x86).
class TicketBorder extends ShapeBorder {
  /// Creates the shape.
  const TicketBorder({this.radius = 10, this.wave = 11.5, this.period = 26});

  /// Left corners radius.
  final double radius;

  /// Depth of the wavy edge.
  final double wave;

  /// Length of one wave.
  final double period;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final rtl = textDirection == TextDirection.rtl;
    final w = rect.width;
    final h = rect.height;
    final p = Path()
      ..moveTo(radius, 0)
      ..lineTo(w - 8, 0)
      ..quadraticBezierTo(w, 0, w, 6);
    final waves = ((h - 12) / period).floor().clamp(1, 20);
    final step = (h - 12) / waves;
    var y = 6.0;
    for (var i = 0; i < waves; i++) {
      p.cubicTo(w, y + step * 0.35, w - wave, y + step * 0.15, w - wave, y + step / 2);
      p.cubicTo(w - wave, y + step * 0.85, w, y + step * 0.65, w, y + step);
      y += step;
    }
    p
      ..quadraticBezierTo(w, h, w - 8, h)
      ..lineTo(radius, h)
      ..arcToPoint(Offset(0, h - radius), radius: Radius.circular(radius))
      ..lineTo(0, radius)
      ..arcToPoint(Offset(radius, 0), radius: Radius.circular(radius))
      ..close();
    final m = Matrix4.translationValues(rect.left, rect.top, 0);
    if (rtl) {
      m
        ..translateByDouble(w, 0, 0, 1)
        ..scaleByDouble(-1, 1, 1, 1);
    }
    return p.transform(m.storage);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => this;
}

/// One order in "My orders".
class OrderTicketCard extends StatelessWidget {
  /// Creates the card.
  const OrderTicketCard({required this.order, required this.shopName, super.key, this.onTap});

  /// The order.
  final Order order;

  /// Place name.
  final String shopName;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final accent = order.state.color(colors);
    final regular = AppTextStyle.subtitle2;
    final bold = AppTextStyle.subtitle2Bold;
    return SpringPress(
      onTap: onTap,
      scale: 0.97,
      child: Container(
        height: 86.h,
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
            SizedBox(width: 5.w),
            Container(
              width: 64.w,
              height: 66.h,
              decoration: BoxDecoration(color: accent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('${order.day}', style: AppTextStyle.h3.copyWith(height: 1)),
                  Text(order.month, style: regular),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: t.orders.orderNo, style: regular),
                        TextSpan(text: order.number, style: bold),
                      ],
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: t.orders.placeName, style: regular),
                        TextSpan(text: shopName, style: bold),
                      ],
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: t.orders.orderState, style: regular),
                        TextSpan(
                          text: order.state.label,
                          style: bold.copyWith(color: accent),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(t.common.items(count: order.items.length), style: regular),
                SizedBox(height: 8.h),
                Text(order.total.jod, style: AppTextStyle.h4.copyWith(height: 1)),
              ],
            ),
            SizedBox(width: 30.w),
          ],
        ),
      ),
    );
  }
}
