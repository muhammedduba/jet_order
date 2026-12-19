// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:material_ui/material_ui.dart';

/// Text styles of JetOrder Mobile.
///
/// The Figma styles use the paid fonts Symbio AR+LT (headings) and
/// DIN Next LT W23 (body). The app ships the free, close alternatives
/// Cairo and Tajawal. Sizes scale with flutter_screenutil (`.sp`),
/// design size 390x844. Colors are not set here: they come from the theme.
abstract final class AppTextStyle {
  /// Figma `H1`: Symbio AR+LT 36/90%. Flutter: Cairo w900.
  static TextStyle get h1 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 36.sp,
    fontWeight: FontWeight.w900,
    height: 0.9,
    letterSpacing: 0,
  );

  /// Figma `H2`: Symbio AR+LT 32/130%. Flutter: Cairo w900.
  static TextStyle get h2 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 32.sp,
    fontWeight: FontWeight.w900,
    height: 1.3,
    letterSpacing: 0,
  );

  /// Figma `H3`: Symbio AR+LT 24/100%. Flutter: Cairo w900.
  static TextStyle get h3 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 24.sp,
    fontWeight: FontWeight.w900,
    height: 1,
    letterSpacing: 0,
  );

  /// Figma `H4`: Symbio AR+LT 18/80%. Flutter: Cairo w900.
  static TextStyle get h4 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w900,
    height: 0.8,
    letterSpacing: 0,
  );

  /// Figma `H5`: Symbio AR+LT 12/130%. Flutter: Cairo w900.
  static TextStyle get h5 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w900,
    height: 1.3,
    letterSpacing: 0,
  );

  /// Figma `Body`: DIN Next LT W23 14/130%. Flutter: Tajawal w400.
  static TextStyle get body => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.3,
    letterSpacing: 0,
  );

  /// Figma `Subtitle 1`: DIN Next LT W23 14/120%. Flutter: Tajawal w400.
  static TextStyle get subtitle1 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Subtitle 2`: DIN Next LT W23 12/120%. Flutter: Tajawal w400.
  static TextStyle get subtitle2 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Button`: DIN Next LT W23 12/120%. Flutter: Tajawal w700.
  static TextStyle get button => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Caption`: DIN Next LT W23 10/120%. Flutter: Tajawal w400.
  static TextStyle get caption => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Overline`: DIN Next LT W23 10/120%. Flutter: Tajawal w500.
  static TextStyle get overline => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Link`: DIN Next LT W23 14/120%. Flutter: Tajawal w400.
  static TextStyle get link => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Subtitle 1 Bold`: DIN Next LT W23 14/120%. Flutter: Tajawal w700.
  static TextStyle get subtitle1Bold => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Subtitle 2 bold`: DIN Next LT W23 12/120%. Flutter: Tajawal w700.
  static TextStyle get subtitle2Bold => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Button smal`: DIN Next LT W23 12/120%. Flutter: Tajawal w700.
  static TextStyle get buttonSmall => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );
}
