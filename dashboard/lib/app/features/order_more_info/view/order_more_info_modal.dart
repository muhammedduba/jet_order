import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "More information about Order" from the dashboard Figma file.
class OrderMoreInfoModal extends StatelessWidget {
  /// Creates the modal.
  const OrderMoreInfoModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'order_more_info';

  /// Title shown in the browser tab.
  static const String title = 'More information about Order';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
