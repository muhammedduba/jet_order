import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Reports" from the dashboard Figma file.
class ReportsPage extends StatelessWidget {
  /// Creates the page.
  const ReportsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'reports';

  /// Title shown in the browser tab.
  static const String title = 'Reports';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
