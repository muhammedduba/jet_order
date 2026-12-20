import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Edit shop working day" from the dashboard Figma file.
class EditShopWorkingDaysModal extends StatelessWidget {
  /// Creates the modal.
  const EditShopWorkingDaysModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'edit_shop_working_days';

  /// Title shown in the browser tab.
  static const String title = 'Edit shop working day';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
