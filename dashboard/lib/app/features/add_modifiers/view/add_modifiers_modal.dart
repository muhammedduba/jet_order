import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add modifiers" from the dashboard Figma file.
class AddModifiersModal extends StatelessWidget {
  /// Creates the modal.
  const AddModifiersModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_modifiers';

  /// Title shown in the browser tab.
  static const String title = 'Add modifiers';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
