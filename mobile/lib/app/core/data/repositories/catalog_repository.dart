import 'package:jet_order/app/config/utils/mock_delay.dart';
import 'package:jet_order/app/core/data/mock/mock_catalog.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/core/data/models/order.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/models/wallet_transaction.dart';

/// Fake repository over [MockCatalog]. Swap for the API later.
class CatalogRepository {
  /// Shops shown on Home's "Find popular place near you".
  Future<List<Shop>> popularShops() =>
      MockDelay.run(() => MockCatalog.shops.where((s) => ['chinese', 'adidas', 'apple', 'organic', 'kfc'].contains(s.id)).toList());

  /// Shops of one kind.
  Future<List<Shop>> shopsOf(ShopKind kind) => MockDelay.run(() {
    final list = MockCatalog.shops.where((s) => s.kind == kind).toList();
    return list.isEmpty ? MockCatalog.shops.take(4).toList() : list;
  });

  /// One shop by id.
  Future<Shop> shop(String id) => MockDelay.run(() => MockCatalog.shops.firstWhere((s) => s.id == id, orElse: () => MockCatalog.shops.first));

  /// Synchronous lookup, used by widgets that already have the data.
  Shop shopNow(String id) => MockCatalog.shops.firstWhere((s) => s.id == id, orElse: () => MockCatalog.shops.first);

  /// One product by id.
  Future<Product> product(String id) => MockDelay.run(() => productNow(id));

  /// Synchronous product lookup.
  Product productNow(String id) => MockCatalog.allProducts.firstWhere((p) => p.id == id, orElse: () => MockCatalog.chineseDrinks[1]);

  /// Free text search across products and shops.
  Future<(List<Product>, List<Shop>)> search(String query) => MockDelay.run(() {
    final q = query.trim().toLowerCase();
    bool hit(String s) => q.isEmpty || s.toLowerCase().contains(q) || q.split(' ').any((w) => w.length > 2 && s.toLowerCase().contains(w));
    final products = MockCatalog.allProducts.where((p) => hit(p.name)).toList();
    final shops = MockCatalog.shops.where((s) => hit(s.name) || hit(s.tags)).toList();
    if (q.contains('mac') || q.contains('laptop')) {
      return (MockCatalog.appleProducts, MockCatalog.shops.where((s) => s.kind == ShopKind.mobile).toList());
    }
    return (products, shops);
  });

  /// The recent search words.
  Future<List<String>> recentSearches() => MockDelay.run(() => MockCatalog.recentSearches);

  /// Orders of the user.
  Future<List<Order>> orders() => MockDelay.run(() => MockCatalog.orders);

  /// Saved addresses.
  Future<List<Address>> addresses() => MockDelay.run(() => MockCatalog.addresses);

  /// Wallet movements.
  Future<List<WalletTransaction>> transactions() => MockDelay.run(() => MockCatalog.transactions);

  /// Followed shops.
  Future<List<Shop>> followedShops() => MockDelay.run(() => MockCatalog.shops.where((s) => ['street', 'apple', 'itech', 'burger'].contains(s.id)).toList());
}
