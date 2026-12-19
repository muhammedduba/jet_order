// Design tokens pulled from the Figma file "JetOrder Dashboard (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order_dashboard/app/config/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shadows from the Figma effect styles.
abstract final class AppShadows {
  /// Figma effect style `Shdow`.
  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppColors.black.withValues(alpha: 0.07),
      offset: const Offset(0, 4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
}
