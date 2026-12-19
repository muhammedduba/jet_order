import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/jet_page_route.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/features/addresses/view/addresses_page.dart';
import 'package:jet_order/app/features/cart/view/cart_page.dart';
import 'package:jet_order/app/features/category/view/category_page.dart';
import 'package:jet_order/app/features/home/view/home_page.dart';
import 'package:jet_order/app/features/login/view/login_page.dart';
import 'package:jet_order/app/features/main_shell/view/main_shell.dart';
import 'package:jet_order/app/features/map/view/map_page.dart';
import 'package:jet_order/app/features/order_details/view/order_details_page.dart';
import 'package:jet_order/app/features/orders/view/orders_page.dart';
import 'package:jet_order/app/features/phone/view/phone_page.dart';
import 'package:jet_order/app/features/place_order/view/place_order_page.dart';
import 'package:jet_order/app/features/product/view/product_page.dart';
import 'package:jet_order/app/features/profile/view/profile_page.dart';
import 'package:jet_order/app/features/search/view/search_page.dart';
import 'package:jet_order/app/features/search_results/view/search_results_page.dart';
import 'package:jet_order/app/features/settings/view/settings_page.dart';
import 'package:jet_order/app/features/shop/view/shop_page.dart';
import 'package:jet_order/app/features/sign_up/view/sign_up_page.dart';
import 'package:jet_order/app/features/splash/view/splash_page.dart';
import 'package:jet_order/app/features/stores/view/stores_page.dart';
import 'package:jet_order/app/features/verification/view/verification_page.dart';
import 'package:jet_order/app/features/wallet/view/wallet_page.dart';
import 'package:jet_order/app/features/wishlist/view/wishlist_page.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// The router. Inner pages slide in with depth (`JetPage`), auth pages
/// fade through, tabs cross-fade inside [MainShell].
abstract final class AppPages {
  static final GlobalKey<NavigatorState> rootKey = GlobalKey<NavigatorState>();

  static GoRoute _page(String path, Widget Function(GoRouterState s) build) => GoRoute(
    path: path,
    parentNavigatorKey: rootKey,
    pageBuilder: (context, s) => JetPage<void>(key: s.pageKey, child: build(s)),
  );

  static GoRoute _fade(String path, Widget Function(GoRouterState s) build) => GoRoute(
    path: path,
    parentNavigatorKey: rootKey,
    pageBuilder: (context, s) => JetFadePage<void>(key: s.pageKey, child: build(s)),
  );

  /// The app router.
  static final GoRouter router = GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.splash,
    routes: [
      _fade(AppRoutes.splash, (_) => const SplashPage()),
      _fade(AppRoutes.login, (_) => const LoginPage()),
      _page(AppRoutes.signUp, (_) => const SignUpPage()),
      _page(AppRoutes.phone, (_) => const PhonePage()),
      _page(AppRoutes.verification, (s) => VerificationPage(phone: s.extra as String? ?? '+966 987 654 321')),
      StatefulShellRoute(
        pageBuilder: (context, s, shell) => JetFadePage<void>(key: s.pageKey, child: shell),
        navigatorContainerBuilder: (context, shell, children) => MainShell(shell: shell, children: children),
        builder: null,
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.home, builder: (_, _) => const HomePage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.search, builder: (_, _) => const SearchPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.wishlist, builder: (_, _) => const WishlistPage())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: AppRoutes.profile, builder: (_, _) => const ProfilePage())],
          ),
        ],
      ),
      _page(
        '${AppRoutes.category}/:kind',
        (s) => CategoryPage(kind: ShopKind.values.firstWhere((k) => k.name == s.pathParameters['kind'], orElse: () => ShopKind.food)),
      ),
      _page('${AppRoutes.shop}/:id', (s) => ShopPage(id: s.pathParameters['id']!)),
      _page('${AppRoutes.product}/:id', (s) => ProductPage(id: s.pathParameters['id']!)),
      _page(AppRoutes.cart, (_) => const CartPage()),
      _page(AppRoutes.placeOrder, (_) => const PlaceOrderPage()),
      _page(AppRoutes.searchResults, (s) => SearchResultsPage(query: s.uri.queryParameters['q'] ?? '')),
      _page(AppRoutes.orders, (_) => const OrdersPage()),
      _page('${AppRoutes.orderDetails}/:id', (s) => OrderDetailsPage(id: s.pathParameters['id']!)),
      _page(AppRoutes.wallet, (_) => const WalletPage()),
      _page(AppRoutes.stores, (_) => const StoresPage()),
      _page(AppRoutes.addresses, (_) => const AddressesPage()),
      _page(AppRoutes.map, (_) => const MapPage()),
      _page(AppRoutes.settings, (_) => const SettingsPage()),
    ],
  );
}
