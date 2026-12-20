import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add account" from the dashboard Figma file.
class AddAbandonedCartOffer2Modal extends StatelessWidget {
  /// Creates the modal.
  const AddAbandonedCartOffer2Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_abandoned_cart_offer_2';

  /// Title shown in the browser tab.
  static const String title = 'Add account';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
