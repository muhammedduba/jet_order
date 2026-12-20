import 'package:jet_order_dashboard/app/config/figma/figma_screen_view.dart';
import 'package:material_ui/material_ui.dart';

/// Modal "Add Coupon code" from the dashboard Figma file.
class AddCouponCodeModal extends StatelessWidget {
  /// Creates the modal.
  const AddCouponCodeModal({super.key});

  /// Design file of this modal in `assets/screens`.
  static const String slug = 'add_coupon_code';

  /// Title shown in the browser tab.
  static const String title = 'Add Coupon code';

  @override
  Widget build(BuildContext context) => const FigmaScreenView(slug: slug, modal: true);
}
