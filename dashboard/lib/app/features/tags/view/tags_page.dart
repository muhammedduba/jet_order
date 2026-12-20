import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Tags" from the dashboard Figma file.
class TagsPage extends StatelessWidget {
  /// Creates the page.
  const TagsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'tags';

  /// Title shown in the browser tab.
  static const String title = 'Tags';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
