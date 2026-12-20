import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Add order" from the dashboard Figma file.
class AddOrderPage extends StatelessWidget {
  /// Creates the page.
  const AddOrderPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'add_order';

  /// Title shown in the browser tab.
  static const String title = 'Add order';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
