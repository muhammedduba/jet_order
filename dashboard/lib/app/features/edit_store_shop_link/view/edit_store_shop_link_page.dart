import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Edit store/Shop link" from the dashboard Figma file.
class EditStoreShopLinkPage extends StatelessWidget {
  /// Creates the page.
  const EditStoreShopLinkPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'edit_store_shop_link';

  /// Title shown in the browser tab.
  static const String title = 'Edit store/Shop link';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
