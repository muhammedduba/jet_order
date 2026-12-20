import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Abandoned Carts" from the dashboard Figma file.
class AbandonedCarts2Page extends StatelessWidget {
  /// Creates the page.
  const AbandonedCarts2Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'abandoned_carts_2';

  /// Title shown in the browser tab.
  static const String title = 'Abandoned Carts';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
