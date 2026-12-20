import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit Products/General1" from the dashboard Figma file.
class EditProductsGeneral1Page extends StatelessWidget {
  /// Creates the page.
  const EditProductsGeneral1Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_products_general1';

  /// Title shown in the browser tab.
  static const String title = 'Edit Products/General1';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
