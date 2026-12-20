import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "My Wallet" from the dashboard Figma file.
class MyWalletPage extends StatelessWidget {
  /// Creates the page.
  const MyWalletPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'my_wallet';

  /// Title shown in the browser tab.
  static const String title = 'My Wallet';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
