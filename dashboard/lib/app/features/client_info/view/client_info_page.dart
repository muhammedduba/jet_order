import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Client Info" from the dashboard Figma file.
class ClientInfoPage extends StatelessWidget {
  /// Creates the page.
  const ClientInfoPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'client_info';

  /// Title shown in the browser tab.
  static const String title = 'Client Info';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
