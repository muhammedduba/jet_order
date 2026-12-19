// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Sizes from the design, scaled with flutter_screenutil.
abstract final class AppDimensions {
  /// Width of the Figma frames.
  static const double designWidth = 1280;

  /// Height of the Figma frames.
  static const double designHeight = 832;

  /// Standard icon size in the design.
  static double get icon => 24.r;

  /// Corner radius 4 (seen in the design).
  static double get radiusXs => 4.r;

  /// Corner radius 5 (seen in the design).
  static double get radiusSm => 5.r;

  /// Corner radius 8 (seen in the design).
  static double get radiusMd => 8.r;

  /// Corner radius 12 (seen in the design).
  static double get radiusLg => 12.r;

  /// Corner radius 16 (seen in the design).
  static double get radiusXl => 16.r;

  /// Corner radius 20 (seen in the design).
  static double get radiusXxl => 20.r;

  /// Spacing 4.
  static double get spaceXxs => 4.w;

  /// Spacing 8.
  static double get spaceXs => 8.w;

  /// Spacing 12.
  static double get spaceSm => 12.w;

  /// Spacing 16.
  static double get spaceMd => 16.w;

  /// Spacing 24.
  static double get spaceLg => 24.w;

  /// Spacing 32.
  static double get spaceXl => 32.w;

  /// Spacing 64.
  static double get spaceXxl => 64.w;

  /// Spacing 72.
  static double get spaceXxxl => 72.w;

  /// Spacing 128.
  static double get spaceHuge => 128.w;
}
