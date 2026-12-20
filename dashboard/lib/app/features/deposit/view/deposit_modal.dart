import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Deposit" from the dashboard Figma file.
class DepositModal extends StatelessWidget {
  /// Creates the modal.
  const DepositModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'deposit';

  /// Title shown in the browser tab.
  static const String title = 'Deposit';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
