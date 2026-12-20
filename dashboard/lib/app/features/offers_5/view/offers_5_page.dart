import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Offers" from the dashboard Figma file.
class Offers5Page extends StatelessWidget {
  /// Creates the page.
  const Offers5Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'offers_5';

  /// Title shown in the browser tab.
  static const String title = 'Offers';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
