import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit Products/Ordering form" from the dashboard Figma file.
class EditProductsOrderingFormPage extends StatelessWidget {
  /// Creates the page.
  const EditProductsOrderingFormPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_products_ordering_form';

  /// Title shown in the browser tab.
  static const String title = 'Edit Products/Ordering form';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
