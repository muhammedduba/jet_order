import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add new user" from the dashboard Figma file.
class AddNewUserModal extends StatelessWidget {
  /// Creates the modal.
  const AddNewUserModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_new_user';

  /// Title shown in the browser tab.
  static const String title = 'Add new user';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
