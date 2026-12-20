import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit store/Basic settings" from the dashboard Figma file.
class EditStoreBasicSettingsPage extends StatelessWidget {
  /// Creates the page.
  const EditStoreBasicSettingsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_store_basic_settings';

  /// Title shown in the browser tab.
  static const String title = 'Edit store/Basic settings';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
