import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/themes/app_shadows.dart';
import 'package:material_ui/material_ui.dart';

/// The white, 10 radius card with the Figma drop shadow.
class JetCard extends StatelessWidget {
  /// Creates the card.
  const JetCard({required this.child, super.key, this.width, this.height, this.padding, this.color, this.border});

  /// Content.
  final Widget child;

  /// Width.
  final double? width;

  /// Height.
  final double? height;

  /// Inner padding.
  final EdgeInsetsGeometry? padding;

  /// Fill.
  final Color? color;

  /// Border.
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    padding: padding,
    decoration: BoxDecoration(
      color: color ?? context.appColors.surface,
      borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
      boxShadow: AppShadows.card,
      border: border,
    ),
    child: child,
  );
}
