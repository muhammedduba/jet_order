import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit store/Delivery" from the dashboard Figma file.
class EditStoreDeliveryPage extends StatelessWidget {
  /// Creates the page.
  const EditStoreDeliveryPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_store_delivery';

  /// Title shown in the browser tab.
  static const String title = 'Edit store/Delivery';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
