// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order/app/config/themes/app_colors.dart';
import 'package:jet_order/app/config/themes/app_colors_extension.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Builds [ThemeData] from [AppColors] and [AppTextStyle].
///
/// Build it inside `ScreenUtilInit` so text sizes can scale.
abstract final class AppTheme {
  /// The light theme. Only light ships for now.
  static ThemeData get light {
    const colors = AppColorsExtension.light;
    final textTheme = TextTheme(
      displayLarge: AppTextStyle.h1,
      displayMedium: AppTextStyle.h2,
      headlineMedium: AppTextStyle.h3,
      titleLarge: AppTextStyle.h4,
      titleSmall: AppTextStyle.h5,
      bodyLarge: AppTextStyle.subtitle1,
      bodyMedium: AppTextStyle.body,
      bodySmall: AppTextStyle.subtitle2,
      labelLarge: AppTextStyle.button,
      labelMedium: AppTextStyle.overline,
      labelSmall: AppTextStyle.caption,
    ).apply(bodyColor: colors.onSurface, displayColor: colors.onSurface);

    final scheme = ColorScheme(
      brightness: Brightness.light,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      error: colors.error,
      onError: colors.onError,
      surface: colors.surface,
      onSurface: colors.onSurface,
      onSurfaceVariant: colors.onSurfaceMuted,
      surfaceContainerHighest: colors.surfaceVariant,
      outline: colors.outline,
      outlineVariant: colors.outline,
      shadow: colors.shadow,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: colors.surface,
      textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: colors.onSurface)),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      textTheme: textTheme,
      fontFamily: textTheme.bodyMedium?.fontFamily,
      dividerColor: colors.outline,
      extensions: const [colors],
    );
  }
}
