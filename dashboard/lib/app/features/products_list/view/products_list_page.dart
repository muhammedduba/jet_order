import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Products List" from the dashboard Figma file.
class ProductsListPage extends StatelessWidget {
  /// Creates the page.
  const ProductsListPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'products_list';

  /// Title shown in the browser tab.
  static const String title = 'Products List';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
