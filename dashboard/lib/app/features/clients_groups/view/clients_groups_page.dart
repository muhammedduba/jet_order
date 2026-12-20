import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Clients Groups" from the dashboard Figma file.
class ClientsGroupsPage extends StatelessWidget {
  /// Creates the page.
  const ClientsGroupsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'clients_groups';

  /// Title shown in the browser tab.
  static const String title = 'Clients Groups';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
