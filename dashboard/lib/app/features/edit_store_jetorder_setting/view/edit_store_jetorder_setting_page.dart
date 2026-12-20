import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit store/jetOrder Setting" from the dashboard Figma file.
class EditStoreJetorderSettingPage extends StatelessWidget {
  /// Creates the page.
  const EditStoreJetorderSettingPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_store_jetorder_setting';

  /// Title shown in the browser tab.
  static const String title = 'Edit store/jetOrder Setting';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
