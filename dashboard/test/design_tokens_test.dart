import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jet_order_dashboard/app/config/constants/app_assets.dart';
import 'package:jet_order_dashboard/app/config/constants/app_dimensions.dart';
import 'package:jet_order_dashboard/app/config/themes/app_colors.dart';
import 'package:jet_order_dashboard/app/config/themes/app_colors_extension.dart';
import 'package:jet_order_dashboard/app/config/themes/app_theme.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Widget child) => ScreenUtilInit(
  designSize: const Size(AppDimensions.designWidth, AppDimensions.designHeight),
  builder: (context, _) => MaterialApp(
    theme: AppTheme.light,
    home: Scaffold(body: child),
  ),
);

void main() {
  testWidgets('theme carries the design tokens', (tester) async {
    late ThemeData theme;
    await tester.pumpWidget(
      _host(
        Builder(
          builder: (context) {
            theme = Theme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );
    expect(theme.colorScheme.primary, AppColors.primary);
    expect(theme.colorScheme.secondary, AppColors.secondary);
    expect(theme.extension<AppColorsExtension>(), isNotNull);
    expect(theme.textTheme.bodyMedium?.fontFamily, AppAssets.bodyFontFamily);
    expect(
      theme.textTheme.displayLarge?.fontFamily,
      AppAssets.headingFontFamily,
    );
  });

  testWidgets('every icon and vector parses', (tester) async {
    final paths = [...AppAssets.icons, ...AppAssets.vectors];
    for (final path in paths) {
      final loader = SvgAssetLoader(path);
      final bytes = await tester.runAsync(() => vg.loadPicture(loader, null));
      expect(bytes, isNotNull, reason: path);
      bytes!.picture.dispose();
    }
    expect(paths, isNotEmpty);
  });
}
