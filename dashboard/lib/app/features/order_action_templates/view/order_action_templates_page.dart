import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Order Action Templates" from the dashboard Figma file (rebuilt: this frame was not in the export).
class OrderActionTemplatesPage extends StatelessWidget {
  /// Creates the page.
  const OrderActionTemplatesPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'order_action_templates';

  /// Title shown in the browser tab.
  static const String title = 'Order Action Templates';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
