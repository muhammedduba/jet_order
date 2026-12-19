import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `details_place`: a 24 icon and a short label (2.6 km, 25min...).
class InfoChip extends StatelessWidget {
  /// Creates the chip.
  const InfoChip({required this.icon, required this.label, super.key});

  /// Icon asset.
  final String icon;

  /// Label.
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      AppSvg(icon),
      SizedBox(width: 3.w),
      Flexible(
        child: Text(label, style: AppTextStyle.subtitle2, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    ],
  );
}
