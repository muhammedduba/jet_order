import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `icon_button`: a 32 square, light gray, 10 radius, 24 icon.
class SquareIconButton extends StatelessWidget {
  /// Creates the button.
  const SquareIconButton({required this.icon, super.key, this.onTap, this.background, this.iconColor, this.mirror = false, this.size});

  /// Icon asset.
  final String icon;

  /// Tap callback.
  final VoidCallback? onTap;

  /// Fill.
  final Color? background;

  /// Icon tint.
  final Color? iconColor;

  /// Flip in RTL.
  final bool mirror;

  /// Square size.
  final double? size;

  @override
  Widget build(BuildContext context) {
    final s = size ?? 32.r;
    return SpringPress(
      onTap: onTap,
      scale: 0.88,
      child: Container(
        width: s,
        height: s,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: background ?? context.appColors.background, borderRadius: BorderRadius.circular(AppDimensions.radiusButton)),
        child: AppSvg(icon, size: AppDimensions.icon, color: iconColor, mirror: mirror),
      ),
    );
  }
}

/// The back arrow used on every inner page. Flips in RTL.
class JetBackButton extends StatelessWidget {
  /// Creates the button.
  const JetBackButton({super.key, this.onTap});

  /// Custom action, pops by default.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => SquareIconButton(icon: AppAssets.arrowBackIcon, mirror: true, onTap: onTap ?? () => Navigator.of(context).maybePop());
}
