// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.
import 'package:jet_order_dashboard/app/config/themes/app_colors_extension.dart';
import 'package:material_ui/material_ui.dart';

/// Shortcuts for reading the theme.
extension ThemeContextExtension on BuildContext {
  /// Semantic app colors from the current theme.
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>() ??
      AppColorsExtension.light;

  /// The current text theme.
  TextTheme get textTheme => Theme.of(this).textTheme;
}
