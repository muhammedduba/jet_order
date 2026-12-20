import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Action information" from the dashboard Figma file.
class OrderMoreInfo3Modal extends StatelessWidget {
  /// Creates the modal.
  const OrderMoreInfo3Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'order_more_info_3';

  /// Title shown in the browser tab.
  static const String title = 'Action information';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
