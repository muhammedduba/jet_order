import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add new group item modifier" from the dashboard Figma file.
class AddProductsToConnectWithLabelModal extends StatelessWidget {
  /// Creates the modal.
  const AddProductsToConnectWithLabelModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_products_to_connect_with_label';

  /// Title shown in the browser tab.
  static const String title = 'Add new group item modifier';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
