import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Edit Images" from the dashboard Figma file.
class ImgsModal extends StatelessWidget {
  /// Creates the modal.
  const ImgsModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'imgs';

  /// Title shown in the browser tab.
  static const String title = 'Edit Images';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
