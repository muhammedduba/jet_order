import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// The `- 1 +` box of Cart and Product. The number rolls when it changes.
class QtyStepper extends StatelessWidget {
  /// Creates the stepper.
  const QtyStepper({required this.value, required this.onChanged, super.key, this.min = 1});

  /// Current quantity.
  final int value;

  /// Called with the new quantity.
  final ValueChanged<int> onChanged;

  /// Lowest value.
  final int min;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      height: 32.h,
      padding: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        border: Border.all(color: colors.outline),
        color: colors.surface,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SpringPress(
            onTap: value > min ? () => onChanged(value - 1) : null,
            scale: 0.8,
            child: AppSvg(AppAssets.minusIcon, size: 20.r, color: value > min ? colors.onSurface : colors.onSurfaceMuted),
          ),
          SizedBox(
            width: 34.w,
            child: Center(child: RollingText('$value', style: AppTextStyle.subtitle1Bold)),
          ),
          SpringPress(
            onTap: () => onChanged(value + 1),
            scale: 0.8,
            child: AppSvg(AppAssets.plusIcon, size: 20.r, color: colors.onSurface),
          ),
        ],
      ),
    );
  }
}
