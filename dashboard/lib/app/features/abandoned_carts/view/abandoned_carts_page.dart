import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Abandoned Carts" from the dashboard Figma file.
class AbandonedCartsPage extends StatelessWidget {
  /// Creates the page.
  const AbandonedCartsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'abandoned_carts';

  /// Title shown in the browser tab.
  static const String title = 'Abandoned Carts';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
