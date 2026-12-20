import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "About Store" from the dashboard Figma file.
class AboutStoreModal extends StatelessWidget {
  /// Creates the modal.
  const AboutStoreModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'about_store';

  /// Title shown in the browser tab.
  static const String title = 'About Store';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
