import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add new variations option" from the dashboard Figma file.
class AddNewOptionVariation2Modal extends StatelessWidget {
  /// Creates the modal.
  const AddNewOptionVariation2Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_new_option_variation_2';

  /// Title shown in the browser tab.
  static const String title = 'Add new variations option';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
