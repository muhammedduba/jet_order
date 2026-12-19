import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order/app.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:jet_order/app/features/login/view/login_page.dart';
import 'package:jet_order/app/features/splash/view/splash_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await configureDependencies();
  });

  testWidgets('splash builds the logo, then moves on to log in', (tester) async {
    await tester.pumpWidget(const JetOrderApp());
    await tester.pump();
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(LoginPage), findsOneWidget);
  });
}
