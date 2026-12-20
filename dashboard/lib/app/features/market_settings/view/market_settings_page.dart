import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Market Settings" from the dashboard Figma file.
class MarketSettingsPage extends StatelessWidget {
  /// Creates the page.
  const MarketSettingsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'market_settings';

  /// Title shown in the browser tab.
  static const String title = 'Market Settings';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
