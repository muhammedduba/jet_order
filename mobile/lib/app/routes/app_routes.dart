/// Every route path of the app.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String phone = '/phone';
  static const String verification = '/verification';
  static const String home = '/home';
  static const String search = '/search';
  static const String wishlist = '/wishlist';
  static const String profile = '/profile';
  static const String searchResults = '/search-results';
  static const String category = '/category';
  static const String shop = '/shop';
  static const String product = '/product';
  static const String cart = '/cart';
  static const String placeOrder = '/place-order';
  static const String orders = '/orders';
  static const String orderDetails = '/order-details';
  static const String wallet = '/wallet';
  static const String stores = '/stores';
  static const String addresses = '/addresses';
  static const String map = '/map';
  static const String settings = '/settings';

  /// `/category/food`.
  static String categoryOf(String kind) => '$category/$kind';

  /// `/shop/chinese`.
  static String shopOf(String id) => '$shop/$id';

  /// `/product/jiuniang`.
  static String productOf(String id) => '$product/$id';

  /// `/order-details/o1`.
  static String orderOf(String id) => '$orderDetails/$id';

  /// `/search-results?q=mac`.
  static String resultsFor(String q) => '$searchResults?q=${Uri.encodeQueryComponent(q)}';
}
