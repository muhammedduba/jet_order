import 'package:jet_order/app/core/data/mock/mock_catalog.dart';
import 'package:jet_order/app/core/data/models/shop.dart';

/// Groups the liked product ids into the Figma `Wishlist` sections.
abstract final class WishlistSections {
  /// Sections for [liked].
  static List<ShopSection> build(Set<String> liked) {
    final drinks = [...MockCatalog.wishDrinks, ...MockCatalog.chineseDrinks].where((p) => liked.contains(p.id)).toList();
    final fruits = MockCatalog.fruits.where((p) => liked.contains(p.id)).toList();
    final used = {...drinks.map((p) => p.id), ...fruits.map((p) => p.id)};
    final others = MockCatalog.allProducts.where((p) => liked.contains(p.id) && !used.contains(p.id)).toList();
    return [
      if (drinks.isNotEmpty) ShopSection(name: 'Drinks', products: drinks),
      if (fruits.isNotEmpty) ShopSection(name: 'fruits', products: fruits),
      if (others.isNotEmpty) ShopSection(name: 'Pork ribs', products: others),
    ];
  }
}
