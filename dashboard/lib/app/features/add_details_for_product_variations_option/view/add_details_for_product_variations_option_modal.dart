import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add details for product variations option" from the dashboard Figma file.
class AddDetailsForProductVariationsOptionModal extends StatelessWidget {
  /// Creates the modal.
  const AddDetailsForProductVariationsOptionModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_details_for_product_variations_option';

  /// Title shown in the browser tab.
  static const String title = 'Add details for product variations option';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
