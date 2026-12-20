import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Wish Lists" from the dashboard Figma file.
class WishListsPage extends StatelessWidget {
  /// Creates the page.
  const WishListsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'wish_lists';

  /// Title shown in the browser tab.
  static const String title = 'Wish Lists';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
