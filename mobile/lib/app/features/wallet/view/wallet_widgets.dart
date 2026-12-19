import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/wallet_transaction.dart';
import 'package:jet_order/app/features/order_details/view/order_details_page.dart';
import 'package:material_ui/material_ui.dart';

/// The donut of the Statistics card: both arcs draw on from the top, then
/// breathe slightly apart.
class WalletDonut extends StatelessWidget {
  /// Creates the chart.
  const WalletDonut({required this.share, super.key});

  /// Share of the first (orange) arc, 0..1.
  final double share;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1400),
      curve: AppConstants.glide,
      builder: (context, v, _) => SizedBox(
        width: 72.r,
        height: 72.r,
        child: CustomPaint(
          painter: _DonutPainter(v, share, colors.tertiary, colors.secondary),
          child: Center(
            child: Opacity(
              opacity: v,
              child: Text(
                '${(share * 100 * v).round()}%\n${((1 - share) * 100 * v).round()}%',
                textAlign: TextAlign.center,
                style: AppTextStyle.subtitle2Bold.copyWith(height: 1.1),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.t, this.share, this.a, this.b);

  final double t;
  final double share;
  final Color a;
  final Color b;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final stroke = size.width * 0.12;
    final r = rect.deflate(stroke / 2);
    final gap = 0.08 * t;
    final total = math.pi * 2 * t;
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, -math.pi / 2 + gap, total * share - gap * 2, false, p..color = a);
    canvas.drawArc(r, -math.pi / 2 + total * share + gap, total * (1 - share) - gap * 2, false, p..color = b);
  }

  @override
  bool shouldRepaint(covariant _DonutPainter old) => old.t != t;
}

/// The gray amount box of a transaction (also the sheet header).
class TransactionBox extends StatelessWidget {
  /// Creates the box.
  const TransactionBox({required this.tx, super.key});

  /// Transaction.
  final WalletTransaction tx;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.symmetric(vertical: 10.h),
      decoration: BoxDecoration(color: colors.secondary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
      child: Column(
        children: [
          Text(tx.amount.jod, style: AppTextStyle.h3.copyWith(height: 1.1)),
          SizedBox(height: 6.h),
          Text(t.wallet.withdrawAt(time: tx.time), style: AppTextStyle.subtitle2Bold),
          SizedBox(height: 4.h),
          Text(t.wallet.id(id: tx.id), style: AppTextStyle.subtitle2),
        ],
      ),
    );
  }
}

/// A card of the Transaction table.
class TransactionCard extends StatelessWidget {
  /// Creates the card.
  const TransactionCard({required this.tx, super.key});

  /// Transaction.
  final WalletTransaction tx;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SpringPress(
      onTap: () => TransactionSheet.show(context, tx),
      child: JetCard(
        padding: EdgeInsetsDirectional.all(10.r),
        child: Column(
          children: [
            TransactionBox(tx: tx),
            SizedBox(height: 12.h),
            Row(
              children: [
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      style: AppTextStyle.subtitle2,
                      children: [
                        TextSpan(text: t.wallet.itemsFromStart(count: tx.items.length)),
                        TextSpan(text: tx.shopName, style: AppTextStyle.subtitle2Bold),
                      ],
                    ),
                  ),
                ),
                AppSvg(AppAssets.infoIcon, color: colors.error),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Figma `Add adress` (475:6622): the transaction details sheet.
class TransactionSheet extends StatelessWidget {
  /// Creates the sheet.
  const TransactionSheet({required this.tx, super.key});

  /// Transaction.
  final WalletTransaction tx;

  /// Opens it.
  static Future<void> show(BuildContext context, WalletTransaction tx) => showJetSheet<void>(context, builder: (_) => TransactionSheet(tx: tx));

  @override
  Widget build(BuildContext context) => SheetFrame(
    title: t.wallet.transactionTitle,
    children: [
      TransactionBox(tx: tx),
      SizedBox(height: 10.h),
      for (final p in tx.items)
        Padding(
          padding: EdgeInsetsDirectional.only(bottom: 10.h),
          child: OrderItemTile(product: p),
        ),
    ],
  );
}
