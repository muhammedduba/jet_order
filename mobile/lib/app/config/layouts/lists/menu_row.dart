import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `rows`: 46 tall, a leading icon, a label, an optional value and a
/// trailing icon, then a hairline.
class MenuRow extends StatelessWidget {
  /// Creates the row.
  const MenuRow({
    required this.label,
    super.key,
    this.icon,
    this.value,
    this.trailing = AppAssets.rightArrowIcon,
    this.onTap,
    this.onTrailingTap,
    this.muted = false,
    this.divider = true,
  });

  /// Leading icon.
  final String? icon;

  /// Label.
  final String label;

  /// Value before the trailing icon.
  final String? value;

  /// Trailing icon; null hides it.
  final String? trailing;

  /// Tap callback.
  final VoidCallback? onTap;

  /// Tap on the trailing icon only.
  final VoidCallback? onTrailingTap;

  /// Dimmed label (Log out).
  final bool muted;

  /// Draws the bottom hairline.
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        SpringPress(
          onTap: onTap,
          scale: 0.985,
          haptic: false,
          child: SizedBox(
            height: 46.h,
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  if (icon != null) ...[AppSvg(icon!, color: muted ? colors.onSurfaceMuted : null), SizedBox(width: 6.w)],
                  Expanded(
                    child: Text(label, style: AppTextStyle.subtitle1.copyWith(color: muted ? colors.onSurfaceMuted : null)),
                  ),
                  if (value != null) ...[Text(value!, style: AppTextStyle.subtitle1), SizedBox(width: 20.w)],
                  if (trailing != null)
                    GestureDetector(
                      onTap: onTrailingTap,
                      child: AppSvg(trailing!, mirror: trailing == AppAssets.rightArrowIcon, color: muted ? colors.onSurfaceMuted : null),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (divider)
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
            child: Divider(height: 1, thickness: 1, color: colors.outline),
          ),
      ],
    );
  }
}
