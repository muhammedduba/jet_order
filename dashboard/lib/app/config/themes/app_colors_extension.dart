// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order_dashboard/app/config/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic colors carried by the theme, so a dark palette can be added
/// later by supplying a second instance (see the constitution, principle VI).
@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  /// Creates the extension from explicit colors.
  const AppColorsExtension({
    required this.primary,
    required this.primaryLight,
    required this.primaryDark,
    required this.onPrimary,
    required this.secondary,
    required this.secondaryLight,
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
    required this.outlineStrong,
    required this.error,
    required this.errorContainer,
    required this.onError,
    required this.success,
    required this.successContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarning,
    required this.info,
    required this.infoContainer,
    required this.shadow,
  });

  /// Light palette taken from the Figma `Theme` collection.
  static const AppColorsExtension light = AppColorsExtension(
    primary: AppColors.primary,
    primaryLight: AppColors.primaryLight,
    primaryDark: AppColors.primaryDark,
    onPrimary: AppColors.onPrimary,
    secondary: AppColors.secondary,
    secondaryLight: AppColors.secondaryLight,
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
    outlineStrong: AppColors.outlineStrong,
    error: AppColors.error,
    errorContainer: AppColors.errorContainer,
    onError: AppColors.onError,
    success: AppColors.success,
    successContainer: AppColors.successContainer,
    warning: AppColors.warning,
    warningContainer: AppColors.warningContainer,
    onWarning: AppColors.onWarning,
    info: AppColors.info,
    infoContainer: AppColors.infoContainer,
    shadow: AppColors.shadow,
  );

  /// Semantic color `primary`.
  final Color primary;

  /// Semantic color `primaryLight`.
  final Color primaryLight;

  /// Semantic color `primaryDark`.
  final Color primaryDark;

  /// Semantic color `onPrimary`.
  final Color onPrimary;

  /// Semantic color `secondary`.
  final Color secondary;

  /// Semantic color `secondaryLight`.
  final Color secondaryLight;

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

  /// Semantic color `outlineStrong`.
  final Color outlineStrong;

  /// Semantic color `error`.
  final Color error;

  /// Semantic color `errorContainer`.
  final Color errorContainer;

  /// Semantic color `onError`.
  final Color onError;

  /// Semantic color `success`.
  final Color success;

  /// Semantic color `successContainer`.
  final Color successContainer;

  /// Semantic color `warning`.
  final Color warning;

  /// Semantic color `warningContainer`.
  final Color warningContainer;

  /// Semantic color `onWarning`.
  final Color onWarning;

  /// Semantic color `info`.
  final Color info;

  /// Semantic color `infoContainer`.
  final Color infoContainer;

  /// Semantic color `shadow`.
  final Color shadow;

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? primaryLight,
    Color? primaryDark,
    Color? onPrimary,
    Color? secondary,
    Color? secondaryLight,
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
    Color? outlineStrong,
    Color? error,
    Color? errorContainer,
    Color? onError,
    Color? success,
    Color? successContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarning,
    Color? info,
    Color? infoContainer,
    Color? shadow,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      primaryLight: primaryLight ?? this.primaryLight,
      primaryDark: primaryDark ?? this.primaryDark,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      secondaryLight: secondaryLight ?? this.secondaryLight,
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
      outlineStrong: outlineStrong ?? this.outlineStrong,
      error: error ?? this.error,
      errorContainer: errorContainer ?? this.errorContainer,
      onError: onError ?? this.onError,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarning: onWarning ?? this.onWarning,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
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
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryLight: Color.lerp(secondaryLight, other.secondaryLight, t)!,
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
      outlineStrong: Color.lerp(outlineStrong, other.outlineStrong, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer: Color.lerp(
        successContainer,
        other.successContainer,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(
        warningContainer,
        other.warningContainer,
        t,
      )!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
    );
  }
}
