// Renders every mobile screen to PNG for a quick visual check.
//
//   flutter test test/preview --dart-define=PREVIEW=true --update-goldens
//
// The images land in test/preview/out/. Skipped in normal test runs.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order/app.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/routes/app_pages.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bool _run = bool.fromEnvironment('PREVIEW');

Future<void> _loadFonts() async {
  final fonts = {
    'Cairo': ['assets/fonts/Cairo-Black.ttf'],
    'Tajawal': ['assets/fonts/Tajawal-Regular.ttf', 'assets/fonts/Tajawal-Medium.ttf', 'assets/fonts/Tajawal-Bold.ttf'],
  };
  for (final e in fonts.entries) {
    final loader = FontLoader(e.key);
    for (final f in e.value) {
      if (File(f).existsSync()) loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }
}

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await configureDependencies();
    await _loadFonts();
  });

  final screens = <String, String>{
    'login': AppRoutes.login,
    'sign_up': AppRoutes.signUp,
    'phone': AppRoutes.phone,
    'verification': AppRoutes.verification,
    'home': AppRoutes.home,
    'search': AppRoutes.search,
    'wishlist': AppRoutes.wishlist,
    'profile': AppRoutes.profile,
    'category_food': AppRoutes.categoryOf('food'),
    'category_groceries': AppRoutes.categoryOf('groceries'),
    'shop_chinese': AppRoutes.shopOf('chinese'),
    'shop_organic': AppRoutes.shopOf('organic'),
    'product': AppRoutes.productOf('chrysanthemum'),
    'cart': AppRoutes.cart,
    'place_order': AppRoutes.placeOrder,
    'search_results': AppRoutes.resultsFor('Mac Laptop'),
    'orders': AppRoutes.orders,
    'order_details': AppRoutes.orderOf('o0'),
    'wallet': AppRoutes.wallet,
    'stores': AppRoutes.stores,
    'addresses': AppRoutes.addresses,
    'map': AppRoutes.map,
    'settings': AppRoutes.settings,
  };

  for (final e in screens.entries) {
    testWidgets('preview ${e.key}', skip: !_run, (tester) async {
      tester.view.physicalSize = const Size(390 * 2, 844 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const JetOrderApp());
      await tester.pump();
      AppPages.router.go(e.value);
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.runAsync(() async {
        for (final el in find.byType(Image).evaluate()) {
          final w = el.widget as Image;
          await precacheImage(w.image, el);
        }
      });
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await expectLater(find.byType(JetOrderApp), matchesGoldenFile('out/${e.key}.png'));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }
}
