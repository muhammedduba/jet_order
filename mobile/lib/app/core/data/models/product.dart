import 'package:equatable/equatable.dart';

/// One choice of a variation or addition group.
class ProductOption extends Equatable {
  const ProductOption({required this.id, required this.name, required this.price});

  final String id;
  final String name;
  final double price;

  @override
  List<Object?> get props => [id, name, price];
}

/// Something that can be added to the cart.
class Product extends Equatable {
  const Product({
    required this.id,
    required this.shopId,
    required this.name,
    required this.image,
    this.price = 2.01,
    this.oldPrice,
    this.discountPercent,
    this.description = '',
    this.variations = const [],
    this.additions = const [],
  });

  final String id;
  final String shopId;
  final String name;
  final String image;
  final double price;
  final double? oldPrice;
  final int? discountPercent;
  final String description;
  final List<ProductOption> variations;
  final List<ProductOption> additions;

  @override
  List<Object?> get props => [id];
}
