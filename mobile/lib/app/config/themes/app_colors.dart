// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:material_ui/material_ui.dart';

/// Brand colors of JetOrder Mobile.
///
/// Palette values mirror the Figma variable collection `Colors`; semantic
/// values mirror the collection `Theme` (mode Light). Widgets should read
/// colors through `Theme.of(context)` or `context.appColors`, never directly.
abstract final class AppColors {
  // Palette (Figma collection "Colors").
  /// Figma: Darkblue [Primary].
  static const Color darkblue = Color(0xFF36365B);

  /// Figma: Yellow [Primary].
  static const Color yellow = Color(0xFFFBE822);

  /// Figma: Orange [Primary].
  static const Color orange = Color(0xFFFF6700);

  /// Figma: Orange.
  static const Color orangeLight = Color(0xFFFF9D00);

  /// Figma: Pink [Primary].
  static const Color pink = Color(0xFFEF227F);

  /// Figma: Pink.
  static const Color pinkDark = Color(0xFFBA1E6C);

  /// Figma: Green [Primary].
  static const Color green = Color(0xFF51CC23);

  /// Figma: Green.
  static const Color greenDark = Color(0xFF3D9618);

  /// Figma: Lightblue [Primary].
  static const Color lightblue = Color(0xFF38A1D6);

  /// Figma: Lightblue.
  static const Color lightblueLight = Color(0xFF67C4E8);

  /// Figma: White.
  static const Color white = Color(0xFFFFFFFF);

  /// Figma: Gray.
  static const Color gray = Color(0xFFBABABA);

  /// Figma: Offwhite.
  static const Color offwhite = Color(0xFFD9D9D9);

  /// Figma: whitegray.
  static const Color whitegray = Color(0xFFF7F7F7);

  /// Figma: red.
  static const Color red = Color(0xFFFF2626);

  /// Figma: #EFEFEF.
  static const Color lightgray = Color(0xFFEFEFEF);

  /// Figma: (colour sheet, used in illustrations).
  static const Color yellowSheet = Color(0xFFFFEA11);

  /// Figma: (no style, status bar and overlays).
  static const Color black = Color(0xFF000000);

  // Semantic tokens (Figma collection "Theme", mode Light).
  /// Aliases palette `pink`.
  static const Color primary = pink;

  /// Aliases palette `white`.
  static const Color onPrimary = white;

  /// Aliases palette `pinkDark`.
  static const Color primaryDark = pinkDark;

  /// Aliases palette `darkblue`.
  static const Color secondary = darkblue;

  /// Aliases palette `white`.
  static const Color onSecondary = white;

  /// Aliases palette `orange`.
  static const Color tertiary = orange;

  /// Aliases palette `orangeLight`.
  static const Color tertiaryLight = orangeLight;

  /// Aliases palette `white`.
  static const Color onTertiary = white;

  /// Aliases palette `whitegray`.
  static const Color background = whitegray;

  /// Aliases palette `white`.
  static const Color surface = white;

  /// Aliases palette `lightgray`.
  static const Color surfaceVariant = lightgray;

  /// Aliases palette `darkblue`.
  static const Color onSurface = darkblue;

  /// Aliases palette `gray`.
  static const Color onSurfaceMuted = gray;

  /// Aliases palette `offwhite`.
  static const Color outline = offwhite;

  /// Aliases palette `red`.
  static const Color error = red;

  /// Aliases palette `white`.
  static const Color onError = white;

  /// Aliases palette `green`.
  static const Color success = green;

  /// Aliases palette `greenDark`.
  static const Color successDark = greenDark;

  /// Aliases palette `yellow`.
  static const Color warning = yellow;

  /// Aliases palette `darkblue`.
  static const Color onWarning = darkblue;

  /// Aliases palette `lightblue`.
  static const Color info = lightblue;

  /// Aliases palette `lightblueLight`.
  static const Color infoLight = lightblueLight;

  /// Aliases palette `black`.
  static const Color shadow = black;
}
