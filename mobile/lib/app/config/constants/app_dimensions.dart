// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Sizes from the design, scaled with flutter_screenutil.
abstract final class AppDimensions {
  /// Width of the Figma frames.
  static const double designWidth = 390;

  /// Height of the Figma frames.
  static const double designHeight = 844;

  /// Standard icon size in the design.
  static double get icon => 24.r;

  /// Corner radius 3 (seen in the design).
  static double get radiusXs => 3.r;

  /// Corner radius 5 (seen in the design).
  static double get radiusSm => 5.r;

  /// Corner radius 8 (seen in the design).
  static double get radiusMd => 8.r;

  /// Corner radius 10 (seen in the design).
  static double get radiusButton => 10.r;

  /// Corner radius 14 (seen in the design).
  static double get radiusLg => 14.r;

  /// Corner radius 20 (seen in the design).
  static double get radiusXl => 20.r;

  /// Corner radius 25 (seen in the design).
  static double get radiusXxl => 25.r;

  /// Spacing 3.
  static double get spaceXxs => 3.w;

  /// Spacing 5.
  static double get spaceXs => 5.w;

  /// Spacing 10.
  static double get spaceSm => 10.w;

  /// Spacing 15.
  static double get spaceMd => 15.w;

  /// Spacing 20.
  static double get spaceLg => 20.w;
}
