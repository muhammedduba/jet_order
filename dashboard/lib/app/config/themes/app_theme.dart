// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order_dashboard/app/config/themes/app_colors.dart';
import 'package:jet_order_dashboard/app/config/themes/app_colors_extension.dart';
import 'package:jet_order_dashboard/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Builds [ThemeData] from [AppColors] and [AppTextStyle].
///
/// Build it inside `ScreenUtilInit` so text sizes can scale.
abstract final class AppTheme {
  /// The light theme. Only light ships for now.
  static ThemeData get light {
    const colors = AppColorsExtension.light;
    final textTheme = TextTheme(
      displayLarge: AppTextStyle.boldH1,
      displayMedium: AppTextStyle.boldH2,
      displaySmall: AppTextStyle.boldH3,
      headlineLarge: AppTextStyle.boldH4,
      headlineMedium: AppTextStyle.boldH5,
      headlineSmall: AppTextStyle.boldH6,
      titleLarge: AppTextStyle.boldSubtitle3,
      titleMedium: AppTextStyle.boldSubtitle4,
      titleSmall: AppTextStyle.boldBody1,
      bodyLarge: AppTextStyle.regularBody1,
      bodyMedium: AppTextStyle.regularBody2,
      bodySmall: AppTextStyle.regularCaption,
      labelLarge: AppTextStyle.boldBody2,
      labelMedium: AppTextStyle.boldOverline,
      labelSmall: AppTextStyle.regularOverline,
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
      scaffoldBackgroundColor: colors.background,
      textTheme: textTheme,
      fontFamily: textTheme.bodyMedium?.fontFamily,
      dividerColor: colors.outline,
      extensions: const [colors],
    );
  }
}
