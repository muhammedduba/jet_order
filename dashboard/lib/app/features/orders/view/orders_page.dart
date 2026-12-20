import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Orders" from the dashboard Figma file.
class OrdersPage extends StatelessWidget {
  /// Creates the page.
  const OrdersPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'orders';

  /// Title shown in the browser tab.
  static const String title = 'Orders';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
