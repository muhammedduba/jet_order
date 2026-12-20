import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add social media" from the dashboard Figma file.
class AddSocialMediaModal extends StatelessWidget {
  /// Creates the modal.
  const AddSocialMediaModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_social_media';

  /// Title shown in the browser tab.
  static const String title = 'Add social media';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
