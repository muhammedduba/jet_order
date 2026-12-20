import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order_dashboard/app/app.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/features/shell/view/dash_shell.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('opens on the dashboard inside the shell', (tester) async {
    tester.view.physicalSize = const Size(1280, 832);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.runAsync(() => FScreen.load('dashboard'));
    await tester.pumpWidget(const JetOrderDashboardApp());
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(DashShell), findsOneWidget);
    expect(find.text('Orders'), findsWidgets);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
