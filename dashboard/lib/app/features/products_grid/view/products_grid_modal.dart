import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Edit Product" from the dashboard Figma file.
class ProductsGridModal extends StatelessWidget {
  /// Creates the modal.
  const ProductsGridModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'products_grid';

  /// Title shown in the browser tab.
  static const String title = 'Edit Product';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
