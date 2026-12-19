// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order_dashboard/app/config/constants/app_assets.dart';
import 'package:material_ui/material_ui.dart';

/// Text styles of JetOrder Dashboard.
///
/// The Figma styles use the paid fonts Symbio AR+LT (headings) and
/// DIN Next LT W23 (body). The app ships the free, close alternatives
/// Cairo and Tajawal. Sizes scale with flutter_screenutil (`.sp`),
/// design size 1280x832. Colors are not set here: they come from the theme.
abstract final class AppTextStyle {
  /// Figma `Regular/H1 Headline`: Symbio AR+LT 42/120%. Flutter: Cairo w400.
  static TextStyle get regularH1 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 42.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/H2 Headline`: Symbio AR+LT 36/120%. Flutter: Cairo w400.
  static TextStyle get regularH2 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 36.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/H3 Headline`: Symbio AR+LT 32/120%. Flutter: Cairo w400.
  static TextStyle get regularH3 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 32.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/H4 Headline`: Symbio AR+LT 28/120%. Flutter: Cairo w400.
  static TextStyle get regularH4 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/H5 Headline`: Symbio AR+LT 25/120%. Flutter: Cairo w400.
  static TextStyle get regularH5 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 25.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/H6 Headline`: Symbio AR+LT 22/120%. Flutter: Cairo w400.
  static TextStyle get regularH6 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 22.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Subtitle 1`: DIN Next LT W23 20/120%. Flutter: Tajawal w400.
  static TextStyle get regularSubtitle1 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Subtitle 2`: DIN Next LT W23 18/120%. Flutter: Tajawal w400.
  static TextStyle get regularSubtitle2 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Body 1`: DIN Next LT W23 16/120%. Flutter: Tajawal w400.
  static TextStyle get regularBody1 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Body 2`: DIN Next LT W23 14/120%. Flutter: Tajawal w400.
  static TextStyle get regularBody2 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Overline`: DIN Next LT W23 12/120%. Flutter: Tajawal w400.
  static TextStyle get regularOverline => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Regular/Caption`: DIN Next LT W23 11/120%. Flutter: Tajawal w400.
  static TextStyle get regularCaption => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H1 Headline`: Symbio AR+LT 42/120%. Flutter: Cairo w900.
  static TextStyle get boldH1 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 42.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H2 Headline`: Symbio AR+LT 36/120%. Flutter: Cairo w900.
  static TextStyle get boldH2 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 36.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H3 Headline`: Symbio AR+LT 32/120%. Flutter: Cairo w900.
  static TextStyle get boldH3 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 32.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H4 Headline`: Symbio AR+LT 28/120%. Flutter: Cairo w900.
  static TextStyle get boldH4 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 28.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H5 Headline`: Symbio AR+LT 25/120%. Flutter: Cairo w900.
  static TextStyle get boldH5 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 25.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/H6 Headline`: Symbio AR+LT 22/120%. Flutter: Cairo w900.
  static TextStyle get boldH6 => TextStyle(
    fontFamily: AppAssets.headingFontFamily,
    fontSize: 22.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Subtitle 3`: DIN Next LT W23 20/120%. Flutter: Tajawal w700.
  static TextStyle get boldSubtitle3 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Subtitle 4`: DIN Next LT W23 18/120%. Flutter: Tajawal w700.
  static TextStyle get boldSubtitle4 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Body 1`: DIN Next LT W23 16/120%. Flutter: Tajawal w700.
  static TextStyle get boldBody1 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Body 2`: DIN Next LT W23 14/120%. Flutter: Tajawal w700.
  static TextStyle get boldBody2 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Overline`: DIN Next LT W23 12/120%. Flutter: Tajawal w700.
  static TextStyle get boldOverline => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `Bold/Caption`: DIN Next LT W23 11/120%. Flutter: Tajawal w700.
  static TextStyle get boldCaption => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 11.sp,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Subtitle 3`: DIN Next LT W23 20/120%. Flutter: Tajawal w900.
  static TextStyle get heavySubtitle3 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 20.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Subtitle 4`: DIN Next LT W23 18/120%. Flutter: Tajawal w900.
  static TextStyle get heavySubtitle4 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 18.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Body 1`: DIN Next LT W23 16/120%. Flutter: Tajawal w900.
  static TextStyle get heavyBody1 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 16.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Body 2`: DIN Next LT W23 14/120%. Flutter: Tajawal w900.
  static TextStyle get heavyBody2 => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 14.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Overline`: DIN Next LT W23 12/120%. Flutter: Tajawal w900.
  static TextStyle get heavyOverline => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 12.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );

  /// Figma `heavy/Caption`: DIN Next LT W23 11/120%. Flutter: Tajawal w900.
  static TextStyle get heavyCaption => TextStyle(
    fontFamily: AppAssets.bodyFontFamily,
    fontSize: 11.sp,
    fontWeight: FontWeight.w900,
    height: 1.2,
    letterSpacing: 0,
  );
}
