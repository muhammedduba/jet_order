// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order/app/config/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic colors carried by the theme, so a dark palette can be added
/// later by supplying a second instance (see the constitution, principle VI).
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  /// Creates the extension from explicit colors.
  const AppColorsExtension({
    required this.primary,
    required this.onPrimary,
    required this.primaryDark,
    required this.secondary,
    required this.onSecondary,
    required this.tertiary,
    required this.tertiaryLight,
    required this.onTertiary,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.onSurface,
    required this.onSurfaceMuted,
    required this.outline,
    required this.error,
    required this.onError,
    required this.success,
    required this.successDark,
    required this.warning,
    required this.onWarning,
    required this.info,
    required this.infoLight,
    required this.shadow,
  });

  /// Light palette taken from the Figma `Theme` collection.
  static const AppColorsExtension light = AppColorsExtension(
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryDark: AppColors.primaryDark,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    tertiary: AppColors.tertiary,
    tertiaryLight: AppColors.tertiaryLight,
    onTertiary: AppColors.onTertiary,
    background: AppColors.background,
    surface: AppColors.surface,
    surfaceVariant: AppColors.surfaceVariant,
    onSurface: AppColors.onSurface,
    onSurfaceMuted: AppColors.onSurfaceMuted,
    outline: AppColors.outline,
    error: AppColors.error,
    onError: AppColors.onError,
    success: AppColors.success,
    successDark: AppColors.successDark,
    warning: AppColors.warning,
    onWarning: AppColors.onWarning,
    info: AppColors.info,
    infoLight: AppColors.infoLight,
    shadow: AppColors.shadow,
  );

  /// Semantic color `primary`.
  final Color primary;

  /// Semantic color `onPrimary`.
  final Color onPrimary;

  /// Semantic color `primaryDark`.
  final Color primaryDark;

  /// Semantic color `secondary`.
  final Color secondary;

  /// Semantic color `onSecondary`.
  final Color onSecondary;

  /// Semantic color `tertiary`.
  final Color tertiary;

  /// Semantic color `tertiaryLight`.
  final Color tertiaryLight;

  /// Semantic color `onTertiary`.
  final Color onTertiary;

  /// Semantic color `background`.
  final Color background;

  /// Semantic color `surface`.
  final Color surface;

  /// Semantic color `surfaceVariant`.
  final Color surfaceVariant;

  /// Semantic color `onSurface`.
  final Color onSurface;

  /// Semantic color `onSurfaceMuted`.
  final Color onSurfaceMuted;

  /// Semantic color `outline`.
  final Color outline;

  /// Semantic color `error`.
  final Color error;

  /// Semantic color `onError`.
  final Color onError;

  /// Semantic color `success`.
  final Color success;

  /// Semantic color `successDark`.
  final Color successDark;

  /// Semantic color `warning`.
  final Color warning;

  /// Semantic color `onWarning`.
  final Color onWarning;

  /// Semantic color `info`.
  final Color info;

  /// Semantic color `infoLight`.
  final Color infoLight;

  /// Semantic color `shadow`.
  final Color shadow;

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryDark,
    Color? secondary,
    Color? onSecondary,
    Color? tertiary,
    Color? tertiaryLight,
    Color? onTertiary,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? onSurface,
    Color? onSurfaceMuted,
    Color? outline,
    Color? error,
    Color? onError,
    Color? success,
    Color? successDark,
    Color? warning,
    Color? onWarning,
    Color? info,
    Color? infoLight,
    Color? shadow,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryDark: primaryDark ?? this.primaryDark,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      tertiary: tertiary ?? this.tertiary,
      tertiaryLight: tertiaryLight ?? this.tertiaryLight,
      onTertiary: onTertiary ?? this.onTertiary,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceMuted: onSurfaceMuted ?? this.onSurfaceMuted,
      outline: outline ?? this.outline,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      success: success ?? this.success,
      successDark: successDark ?? this.successDark,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      info: info ?? this.info,
      infoLight: infoLight ?? this.infoLight,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppColorsExtension lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      tertiaryLight: Color.lerp(tertiaryLight, other.tertiaryLight, t)!,
      onTertiary: Color.lerp(onTertiary, other.onTertiary, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceMuted: Color.lerp(onSurfaceMuted, other.onSurfaceMuted, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      success: Color.lerp(success, other.success, t)!,
      successDark: Color.lerp(successDark, other.successDark, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoLight: Color.lerp(infoLight, other.infoLight, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
