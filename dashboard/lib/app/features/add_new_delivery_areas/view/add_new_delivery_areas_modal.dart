import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add new delivery areas" from the dashboard Figma file.
class AddNewDeliveryAreasModal extends StatelessWidget {
  /// Creates the modal.
  const AddNewDeliveryAreasModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_new_delivery_areas';

  /// Title shown in the browser tab.
  static const String title = 'Add new delivery areas';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
