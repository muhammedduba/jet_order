import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add store" from the dashboard Figma file.
class AddStoreModal extends StatelessWidget {
  /// Creates the modal.
  const AddStoreModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_store';

  /// Title shown in the browser tab.
  static const String title = 'Add store';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
