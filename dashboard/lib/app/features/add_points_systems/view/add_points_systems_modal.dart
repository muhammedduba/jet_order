import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add Points Systems" from the dashboard Figma file.
class AddPointsSystemsModal extends StatelessWidget {
  /// Creates the modal.
  const AddPointsSystemsModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_points_systems';

  /// Title shown in the browser tab.
  static const String title = 'Add Points Systems';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
