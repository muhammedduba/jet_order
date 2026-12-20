import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Brand" from the dashboard Figma file.
class BrandPage extends StatelessWidget {
  /// Creates the page.
  const BrandPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'brand';

  /// Title shown in the browser tab.
  static const String title = 'Brand';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
