import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit lables" from the dashboard Figma file.
class EditLablesPage extends StatelessWidget {
  /// Creates the page.
  const EditLablesPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_lables';

  /// Title shown in the browser tab.
  static const String title = 'Edit lables';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
