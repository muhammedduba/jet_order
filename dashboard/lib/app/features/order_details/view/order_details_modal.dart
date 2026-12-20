import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Order details" from the dashboard Figma file.
class OrderDetailsModal extends StatelessWidget {
  /// Creates the modal.
  const OrderDetailsModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'order_details';

  /// Title shown in the browser tab.
  static const String title = 'Order details';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
