import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Role information" from the dashboard Figma file.
class OrderMoreInfo2Modal extends StatelessWidget {
  /// Creates the modal.
  const OrderMoreInfo2Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'order_more_info_2';

  /// Title shown in the browser tab.
  static const String title = 'Role information';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
