import 'package:material_ui/material_ui.dart';

/// The whole dashboard is drawn from a 1280 px wide design and scaled to
/// the window, so a laptop and a large monitor see the same layout.
abstract final class FigmaScale {
  /// Width of the design frames.
  static const double designWidth = 1280;

  /// Design pixel to logical pixel for this window.
  static double of(BuildContext context) => (MediaQuery.sizeOf(context).width / designWidth).clamp(0.7, 1.6);
}
