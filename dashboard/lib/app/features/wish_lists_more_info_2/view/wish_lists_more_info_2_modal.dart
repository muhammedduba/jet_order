import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "More information about Wish List" from the dashboard Figma file.
class WishListsMoreInfo2Modal extends StatelessWidget {
  /// Creates the modal.
  const WishListsMoreInfo2Modal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'wish_lists_more_info_2';

  /// Title shown in the browser tab.
  static const String title = 'More information about Wish List';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
