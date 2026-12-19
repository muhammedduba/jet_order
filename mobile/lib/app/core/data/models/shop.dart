import 'package:equatable/equatable.dart';
import 'package:jet_order/app/core/data/models/product.dart';

/// The top level kind a shop belongs to (Home "What you want?").
enum ShopKind { food, groceries, mobile, clothes, flowers, perfumes, toys }

/// A sub category shown as a chip or a badge inside a category page.
class SubCategory extends Equatable {
  const SubCategory({required this.id, required this.name, this.image});

  final String id;
  final String name;
  final String? image;

  @override
  List<Object?> get props => [id, name, image];
}

/// A section of products inside a shop (Drinks, Cheeses...).
class ShopSection extends Equatable {
  const ShopSection({required this.name, required this.products});

  final String name;
  final List<Product> products;

  @override
  List<Object?> get props => [name, products];
}

/// A place the user can order from.
class Shop extends Equatable {
  const Shop({
    required this.id,
    required this.name,
    required this.kindLabel,
    required this.tags,
    required this.kind,
    required this.logo,
    this.cover,
    this.distanceKm = 2.6,
    this.rateLabel = 'Amazing',
    this.reviews = 50,
    this.minutes = 25,
    this.deliveryCost = 0.6,
    this.minimumOrder = 1,
    this.rating = 2.3,
    this.shopDeliveryCost = 1.1,
    this.online = true,
    this.featured = false,
    this.tabs = const [],
    this.sections = const [],
  });

  final String id;
  final String name;

  /// `(Food)` next to the name on popular cards.
  final String kindLabel;
  final String tags;
  final ShopKind kind;
  final String logo;
  final String? cover;
  final double distanceKm;
  final String rateLabel;
  final int reviews;
  final int minutes;
  final double deliveryCost;
  final double minimumOrder;
  final double rating;
  final double shopDeliveryCost;
  final bool online;

  /// Shows the little lightning badge on category grids.
  final bool featured;
  final List<String> tabs;
  final List<ShopSection> sections;

  /// Every product of the shop.
  List<Product> get products => [for (final s in sections) ...s.products];

  @override
  List<Object?> get props => [id];
}
