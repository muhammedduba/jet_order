import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Categories" from the dashboard Figma file.
class CategoriesPage extends StatelessWidget {
  /// Creates the page.
  const CategoriesPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'categories';

  /// Title shown in the browser tab.
  static const String title = 'Categories';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
