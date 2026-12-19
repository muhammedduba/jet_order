import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:material_ui/material_ui.dart';

/// The list / grid switch: the dark square slides under the chosen icon.
class ViewModeToggle extends StatelessWidget {
  /// Creates the switch.
  const ViewModeToggle({required this.grid, required this.onChanged, super.key});

  /// Grid is on.
  final bool grid;

  /// Called with the new value.
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final s = 32.r;
    return SizedBox(
      width: s * 2 + 2.w,
      height: s,
      child: Stack(
        children: [
          AnimatedPositionedDirectional(
            duration: AppConstants.slow,
            curve: AppConstants.pop,
            start: grid ? s + 2.w : 0,
            top: 0,
            child: Container(
              width: s,
              height: s,
              decoration: BoxDecoration(color: colors.secondary, borderRadius: BorderRadius.circular(AppDimensions.radiusSm)),
            ),
          ),
          Row(
            children: [
              SpringPress(
                onTap: () => onChanged(false),
                scale: 0.85,
                child: SizedBox(
                  width: s,
                  height: s,
                  child: Center(child: AppSvg(AppAssets.listIcon, color: grid ? colors.onSurface : colors.onSecondary)),
                ),
              ),
              SizedBox(width: 2.w),
              SpringPress(
                onTap: () => onChanged(true),
                scale: 0.85,
                child: SizedBox(
                  width: s,
                  height: s,
                  child: Center(
                    child: AppSvg(AppAssets.gridIcon, size: 18.r, color: grid ? colors.onSecondary : colors.onSurface),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
