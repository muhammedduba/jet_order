import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "modifiers" from the dashboard Figma file.
class ModifiersPage extends StatelessWidget {
  /// Creates the page.
  const ModifiersPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'modifiers';

  /// Title shown in the browser tab.
  static const String title = 'modifiers';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
