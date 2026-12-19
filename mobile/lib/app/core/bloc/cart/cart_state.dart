import 'package:equatable/equatable.dart';
import 'package:jet_order/app/core/data/models/cart_line.dart';

/// The cart: lines, note and discount.
class CartState extends Equatable {
  const CartState({this.lines = const [], this.discount = 0, this.pulse = 0});

  final List<CartLine> lines;
  final double discount;

  /// Increases each time something is added, so widgets can play a bump.
  final int pulse;

  static const double deliveryFee = 1.01;
  static const double serviceFee = 0.4;

  int get count => lines.fold(0, (s, l) => s + l.quantity);
  double get subtotal => lines.fold(0, (s, l) => s + l.total);
  double get total => lines.isEmpty ? 0 : subtotal + deliveryFee + serviceFee - discount;
  bool get isEmpty => lines.isEmpty;

  /// The shop of the first line, cart is per shop.
  String? get shopId => lines.isEmpty ? null : lines.first.product.shopId;

  CartState copyWith({List<CartLine>? lines, double? discount, int? pulse}) =>
      CartState(lines: lines ?? this.lines, discount: discount ?? this.discount, pulse: pulse ?? this.pulse);

  @override
  List<Object?> get props => [lines, discount, pulse];
}
