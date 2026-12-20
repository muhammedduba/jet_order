import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Lables" from the dashboard Figma file.
class LablesPage extends StatelessWidget {
  /// Creates the page.
  const LablesPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'lables';

  /// Title shown in the browser tab.
  static const String title = 'Lables';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
