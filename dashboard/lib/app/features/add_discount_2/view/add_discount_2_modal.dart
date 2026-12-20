import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add Discount" from the dashboard Figma file.
class AddDiscount2Modal extends StatelessWidget {
  /// Creates the modal.
  const AddDiscount2Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_discount_2';

  /// Title shown in the browser tab.
  static const String title = 'Add Discount';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
