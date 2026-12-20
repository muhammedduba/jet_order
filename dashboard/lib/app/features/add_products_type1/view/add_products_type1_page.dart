import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Add Products/Type1" from the dashboard Figma file.
class AddProductsType1Page extends StatelessWidget {
  /// Creates the page.
  const AddProductsType1Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'add_products_type1';

  /// Title shown in the browser tab.
  static const String title = 'Add Products/Type1';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
