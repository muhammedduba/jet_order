import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add abandoned Cart Offer" from the dashboard Figma file.
class AddAbandonedCartOfferModal extends StatelessWidget {
  /// Creates the modal.
  const AddAbandonedCartOfferModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_abandoned_cart_offer';

  /// Title shown in the browser tab.
  static const String title = 'Add abandoned Cart Offer';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
