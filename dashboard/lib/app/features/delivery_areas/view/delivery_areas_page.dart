import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Delivery Areas" from the dashboard Figma file (rebuilt: this frame was not in the export).
class DeliveryAreasPage extends StatelessWidget {
  /// Creates the page.
  const DeliveryAreasPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'delivery_areas';

  /// Title shown in the browser tab.
  static const String title = 'Delivery Areas';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
