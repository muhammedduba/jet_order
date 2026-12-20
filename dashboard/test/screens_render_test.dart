// Draws every exported page and modal once, so a broken design file or a
// layout error shows up as a failing test.
import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/routes/screen_links.g.dart';
import 'package:jet_order_dashboard/app/routes/screen_registry.g.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('every screen has a page or modal widget', () {
    expect(kScreenBuilders.keys.toSet(), {...kPageSlugs, ...kModalSlugs});
  });

  test('every link points at a known screen', () {
    final all = kScreenBuilders.keys.toSet();
    for (final m in [kButtonTargets, kTabTargets, kMoreTargets, kEditTargets]) {
      expect(all.containsAll(m.values), isTrue);
    }
  });

  for (final slug in kScreenBuilders.keys) {
    testWidgets('renders $slug', (tester) async {
      tester.view.physicalSize = const Size(1280, 832);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.runAsync(() => FScreen.load(slug));
      final page = kPageSlugs.contains(slug);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: page
                ? Align(
                    alignment: Alignment.topLeft,
                    child: SizedBox(width: 1072, child: kScreenBuilders[slug]!()),
                  )
                : kScreenBuilders[slug]!(),
          ),
        ),
      );
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 3));
    });
  }
}
