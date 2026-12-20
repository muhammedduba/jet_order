import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add Products to connect with label" from the dashboard Figma file.
class AddProductsToConnectWithTagsModal extends StatelessWidget {
  /// Creates the modal.
  const AddProductsToConnectWithTagsModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_products_to_connect_with_tags';

  /// Title shown in the browser tab.
  static const String title = 'Add Products to connect with label';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
