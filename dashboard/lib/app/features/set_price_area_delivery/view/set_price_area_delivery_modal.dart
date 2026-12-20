import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Set price area delivery" from the dashboard Figma file.
class SetPriceAreaDeliveryModal extends StatelessWidget {
  /// Creates the modal.
  const SetPriceAreaDeliveryModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'set_price_area_delivery';

  /// Title shown in the browser tab.
  static const String title = 'Set price area delivery';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
