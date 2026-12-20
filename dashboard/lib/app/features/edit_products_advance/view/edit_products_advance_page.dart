import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit Products/Advance" from the dashboard Figma file.
class EditProductsAdvancePage extends StatelessWidget {
  /// Creates the page.
  const EditProductsAdvancePage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_products_advance';

  /// Title shown in the browser tab.
  static const String title = 'Edit Products/Advance';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
