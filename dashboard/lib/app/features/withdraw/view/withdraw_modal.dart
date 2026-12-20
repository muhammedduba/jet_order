import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Withdraw" from the dashboard Figma file.
class WithdrawModal extends StatelessWidget {
  /// Creates the modal.
  const WithdrawModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'withdraw';

  /// Title shown in the browser tab.
  static const String title = 'Withdraw';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
