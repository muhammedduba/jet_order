import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add New Product To The Up Selling" from the dashboard Figma file.
class AddNewProductToTheUpSellingModal extends StatelessWidget {
  /// Creates the modal.
  const AddNewProductToTheUpSellingModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_new_product_to_the_up_selling';

  /// Title shown in the browser tab.
  static const String title = 'Add New Product To The Up Selling';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
