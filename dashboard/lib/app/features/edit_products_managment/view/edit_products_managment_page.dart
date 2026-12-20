import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit Products/Managment" from the dashboard Figma file.
class EditProductsManagmentPage extends StatelessWidget {
  /// Creates the page.
  const EditProductsManagmentPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_products_managment';

  /// Title shown in the browser tab.
  static const String title = 'Edit Products/Managment';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
