import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "My Clients" from the dashboard Figma file.
class MyClientsPage extends StatelessWidget {
  /// Creates the page.
  const MyClientsPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'my_clients';

  /// Title shown in the browser tab.
  static const String title = 'My Clients';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
