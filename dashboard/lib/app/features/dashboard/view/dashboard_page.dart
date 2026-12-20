import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Dashboard" from the dashboard Figma file.
class DashboardPage extends StatelessWidget {
  /// Creates the page.
  const DashboardPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'dashboard';

  /// Title shown in the browser tab.
  static const String title = 'Dashboard';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
