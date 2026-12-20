import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "More information about Abandoned Carts" from the dashboard Figma file.
class AbandonedCartsMoreInfoModal extends StatelessWidget {
  /// Creates the modal.
  const AbandonedCartsMoreInfoModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'abandoned_carts_more_info';

  /// Title shown in the browser tab.
  static const String title = 'More information about Abandoned Carts';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
