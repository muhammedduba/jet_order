import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add new modifiers" from the dashboard Figma file.
class AddNewModifiersModal extends StatelessWidget {
  /// Creates the modal.
  const AddNewModifiersModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_new_modifiers';

  /// Title shown in the browser tab.
  static const String title = 'Add new modifiers';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
