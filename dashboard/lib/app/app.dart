import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order_dashboard/app/config/constants/app_dimensions.dart';
import 'package:jet_order_dashboard/app/config/themes/app_theme.dart';
import 'package:jet_order_dashboard/app/routes/app_pages.dart';
import 'package:material_ui/material_ui.dart';

/// The JetOrder dashboard.
class JetOrderDashboardApp extends StatelessWidget {
  /// Creates the app.
  const JetOrderDashboardApp({super.key});

  @override
  Widget build(BuildContext context) => ScreenUtilInit(
    designSize: const Size(AppDimensions.designWidth, AppDimensions.designHeight),
    minTextAdapt: true,
    builder: (context, _) =>
        MaterialApp.router(title: 'JetOrder Dashboard', debugShowCheckedModeBanner: false, theme: AppTheme.light, routerConfig: AppPages.router),
  );
}
