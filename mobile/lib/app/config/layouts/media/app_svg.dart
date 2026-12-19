import 'package:flutter_svg/flutter_svg.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:material_ui/material_ui.dart';

/// Renders an SVG asset. Icons default to 24 and keep their own colors
/// unless [color] is given. Arrows flip in RTL when [mirror] is true.
class AppSvg extends StatelessWidget {
  /// Creates the image.
  const AppSvg(this.asset, {super.key, this.size, this.width, this.height, this.color, this.mirror = false, this.fit = BoxFit.contain});

  /// Asset path.
  final String asset;

  /// Square size.
  final double? size;

  /// Width.
  final double? width;

  /// Height.
  final double? height;

  /// Tint.
  final Color? color;

  /// Flip horizontally in RTL.
  final bool mirror;

  /// Fit.
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final w = width ?? size ?? AppDimensions.icon;
    final h = height ?? size ?? AppDimensions.icon;
    Widget svg = SvgPicture.asset(asset, width: w, height: h, fit: fit, colorFilter: color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn));
    if (mirror && Directionality.of(context) == TextDirection.rtl) {
      svg = Transform.flip(flipX: true, child: svg);
    }
    return svg;
  }
}
