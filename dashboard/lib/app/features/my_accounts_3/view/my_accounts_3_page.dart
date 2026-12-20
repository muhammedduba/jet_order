import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "My Accounts" from the dashboard Figma file.
class MyAccounts3Page extends StatelessWidget {
  /// Creates the page.
  const MyAccounts3Page({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'my_accounts_3';

  /// Title shown in the browser tab.
  static const String title = 'My Accounts';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
