// Design tokens pulled from the Figma file "Jetorder/Mobile App (Copy)" (page "🎨 Flutter Styles").
// Regenerate from Figma instead of editing values by hand.

import 'package:jet_order/app/config/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shadows from the Figma effect styles.
abstract final class AppShadows {
  /// Figma effect style `Shadow`.
  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppColors.black.withValues(alpha: 0.1),
      offset: const Offset(0, 4),
      blurRadius: 10,
      spreadRadius: 2,
    ),
  ];

  /// Figma effect style `orange shadow`.
  static List<BoxShadow> get orange => [
    BoxShadow(
      color: AppColors.orange.withValues(alpha: 0.1),
      offset: const Offset(0, 4),
      blurRadius: 10,
      spreadRadius: 2,
    ),
  ];
}
