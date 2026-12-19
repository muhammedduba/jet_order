/// Hero tags shared between screens.
abstract final class AppHeroTags {
  /// The brand logo (splash -> auth).
  static const String logo = 'hero-logo';

  /// A shop logo.
  static String shopLogo(String id) => 'hero-shop-logo-$id';

  /// A shop cover image.
  static String shopCover(String id) => 'hero-shop-cover-$id';

  /// A product image.
  static String productImage(String id) => 'hero-product-image-$id';

  /// A category illustration.
  static String category(String id) => 'hero-category-$id';

  /// The search bar.
  static const String searchBar = 'hero-search-bar';

  /// A page title that morphs between screens.
  static String title(String id) => 'hero-title-$id';
}
