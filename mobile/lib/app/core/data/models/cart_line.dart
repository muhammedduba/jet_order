import 'package:equatable/equatable.dart';
import 'package:jet_order/app/core/data/models/product.dart';

/// One product in the cart with its chosen options.
class CartLine extends Equatable {
  const CartLine({required this.product, this.quantity = 1, this.variation, this.additions = const []});

  final Product product;
  final int quantity;
  final ProductOption? variation;
  final List<ProductOption> additions;

  /// Price of one unit with its options.
  double get unitPrice => (variation?.price ?? product.price) + additions.fold<double>(0, (sum, a) => sum + a.price);

  /// Price of the whole line.
  double get total => unitPrice * quantity;

  /// A key that tells two lines with different options apart.
  String get key => '${product.id}|${variation?.id}|${additions.map((a) => a.id).join(',')}';

  /// Returns a copy with a new quantity.
  CartLine withQuantity(int value) => CartLine(product: product, quantity: value, variation: variation, additions: additions);

  @override
  List<Object?> get props => [key, quantity];
}
