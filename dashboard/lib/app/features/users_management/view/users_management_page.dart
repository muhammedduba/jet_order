import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Page "Users Management" from the dashboard Figma file.
class UsersManagementPage extends StatelessWidget {
  /// Creates the page.
  const UsersManagementPage({super.key});

  /// Design file of this page in `assets/screens`.
  static const String slug = 'users_management';

  /// Title shown in the browser tab.
  static const String title = 'Users Management';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: false);
}
