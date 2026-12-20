// Renders dashboard screens to PNG for a quick visual check.
//
//   flutter test test/preview --dart-define=PREVIEW=true --update-goldens
//
// The images land in test/preview/out/. Skipped in normal test runs.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order_dashboard/app/app.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/routes/app_pages.dart';
import 'package:jet_order_dashboard/app/routes/screen_links.g.dart';
import 'package:jet_order_dashboard/app/routes/screen_registry.g.dart';
import 'package:material_ui/material_ui.dart';

const bool _run = bool.fromEnvironment('PREVIEW');
const String _only = String.fromEnvironment('ONLY');

Future<void> _loadFonts() async {
  final fonts = {
    'Cairo': ['assets/fonts/Cairo-Regular.ttf', 'assets/fonts/Cairo-Black.ttf'],
    'Tajawal': ['assets/fonts/Tajawal-Regular.ttf', 'assets/fonts/Tajawal-Bold.ttf', 'assets/fonts/Tajawal-Black.ttf'],
  };
  for (final e in fonts.entries) {
    final loader = FontLoader(e.key);
    for (final f in e.value) {
      loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }
}

Future<void> _precache(WidgetTester tester) => tester.runAsync(() async {
  for (final el in find.byType(Image).evaluate()) {
    await precacheImage((el.widget as Image).image, el);
  }
});

void main() {
  setUpAll(_loadFonts);
  final slugs = _only.isEmpty ? kScreenBuilders.keys.toList() : _only.split(',');

  for (final slug in slugs) {
    testWidgets('preview $slug', skip: !_run, (tester) async {
      final screen = (await tester.runAsync(() => FScreen.load(slug)))!;
      final page = kPageSlugs.contains(slug);
      final h = page ? screen.height + 72 : screen.height + 60;
      tester.view.physicalSize = Size(1280, h < 832 ? 832 : h);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      if (page) {
        AppPages.router.go('/$slug');
        await tester.pumpWidget(const JetOrderDashboardApp());
      } else {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(backgroundColor: const Color(0xFF8A8AA0), body: kScreenBuilders[slug]!()),
          ),
        );
      }
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await _precache(tester);
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await expectLater(find.byType(page ? JetOrderDashboardApp : MaterialApp), matchesGoldenFile('out/$slug.png'));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }
}
