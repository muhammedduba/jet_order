import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Add Products/Type2" from the dashboard Figma file.
class AddProductsType2Page extends StatelessWidget {
  /// Creates the page.
  const AddProductsType2Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'add_products_type2';

  /// Title shown in the browser tab.
  static const String title = 'Add Products/Type2';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
