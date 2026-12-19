import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:material_ui/material_ui.dart';

/// A rounded asset photo that fades and un-zooms in when decoded.
class AppImage extends StatelessWidget {
  /// Creates the image.
  const AppImage(this.asset, {super.key, this.width, this.height, this.radius = 0, this.fit = BoxFit.cover, this.border});

  /// Asset path.
  final String asset;

  /// Width.
  final double? width;

  /// Height.
  final double? height;

  /// Corner radius.
  final double radius;

  /// Fit.
  final BoxFit fit;

  /// Optional border.
  final BoxBorder? border;

  @override
  Widget build(BuildContext context) {
    final img = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        asset,
        width: width,
        height: height,
        fit: fit,
        frameBuilder: (context, child, frame, sync) {
          if (sync) return child;
          return AnimatedOpacity(
            opacity: frame == null ? 0 : 1,
            duration: AppConstants.slow,
            curve: AppConstants.glide,
            child: AnimatedScale(scale: frame == null ? 1.06 : 1, duration: AppConstants.slow, curve: AppConstants.glide, child: child),
          );
        },
        errorBuilder: (context, _, _) => ColoredBox(
          color: context.appColors.surfaceVariant,
          child: SizedBox(width: width, height: height),
        ),
      ),
    );
    if (border == null) return img;
    return Container(
      decoration: BoxDecoration(border: border, borderRadius: BorderRadius.circular(radius)),
      child: img,
    );
  }
}

/// A circular shop logo with an optional green "online" dot.
class ShopAvatar extends StatelessWidget {
  /// Creates the avatar.
  const ShopAvatar(this.asset, {required this.size, super.key, this.online = true, this.heroTag});

  /// Logo asset.
  final String asset;

  /// Diameter.
  final double size;

  /// Shows the online dot.
  final bool online;

  /// Hero tag for shared transitions.
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    Widget logo = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: colors.outline, width: size > 52 ? 2 : 1.5),
        image: DecorationImage(image: AssetImage(asset), fit: BoxFit.cover),
      ),
    );
    if (heroTag != null) logo = Hero(tag: heroTag!, child: logo);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          logo,
          if (online)
            PositionedDirectional(
              end: size * 0.06,
              bottom: size * 0.06,
              child: Container(
                width: size * 0.17,
                height: size * 0.17,
                decoration: BoxDecoration(
                  color: colors.success,
                  shape: BoxShape.circle,
                  border: Border.all(color: colors.surface, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
