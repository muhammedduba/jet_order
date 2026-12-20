import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit Tags" from the dashboard Figma file.
class EditTagsPage extends StatelessWidget {
  /// Creates the page.
  const EditTagsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_tags';

  /// Title shown in the browser tab.
  static const String title = 'Edit Tags';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
