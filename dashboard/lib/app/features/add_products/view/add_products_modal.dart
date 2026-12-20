import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add Products" from the dashboard Figma file.
class AddProductsModal extends StatelessWidget {
  /// Creates the modal.
  const AddProductsModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_products';

  /// Title shown in the browser tab.
  static const String title = 'Add Products';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
