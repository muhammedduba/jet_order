import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Taxes" from the dashboard Figma file (rebuilt: this frame was not in the export).
class TaxesPage extends StatelessWidget {
  /// Creates the page.
  const TaxesPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'taxes';

  /// Title shown in the browser tab.
  static const String title = 'Taxes';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
