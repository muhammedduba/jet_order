import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Points Systems" from the dashboard Figma file.
class PointsSystemsPage extends StatelessWidget {
  /// Creates the page.
  const PointsSystemsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'points_systems';

  /// Title shown in the browser tab.
  static const String title = 'Points Systems';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
