import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:material_ui/material_ui.dart';

/// The rainbow brand stripes at the bottom of the splash.
class BrandPattern extends StatelessWidget {
  /// Creates the stripes.
  const BrandPattern({super.key});

  @override
  Widget build(BuildContext context) => AppSvg(AppAssets.patternVector, width: 390.w, height: 24.w, fit: BoxFit.fill);
}
