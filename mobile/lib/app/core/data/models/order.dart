import 'package:equatable/equatable.dart';
import 'package:jet_order/app/config/enums/order_state.dart';
import 'package:jet_order/app/core/data/models/product.dart';

/// A past or running order.
class Order extends Equatable {
  const Order({
    required this.id,
    required this.number,
    required this.shopId,
    required this.state,
    required this.day,
    required this.month,
    required this.total,
    required this.items,
  });

  final String id;
  final String number;
  final String shopId;
  final OrderState state;
  final int day;
  final String month;
  final double total;
  final List<Product> items;

  @override
  List<Object?> get props => [id, state];
}
