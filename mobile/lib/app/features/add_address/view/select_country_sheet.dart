import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/selection/choice_row.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Add adress` (453:6911): "Select Address / Select Country".
class SelectCountrySheet extends StatefulWidget {
  /// Creates the sheet.
  const SelectCountrySheet({super.key, this.current});

  /// Current country.
  final String? current;

  /// Opens the sheet and returns the chosen country name.
  static Future<String?> show(BuildContext context, {String? current}) => showJetSheet<String>(context, builder: (_) => SelectCountrySheet(current: current));

  @override
  State<SelectCountrySheet> createState() => _SelectCountrySheetState();
}

class _SelectCountrySheetState extends State<SelectCountrySheet> {
  late String? _value = widget.current ?? t.address.jordan;

  @override
  Widget build(BuildContext context) {
    final countries = [(t.address.jordan, AppAssets.jordanFlagIcon), (t.address.uae, AppAssets.uaeFlagIcon), (t.address.bahrain, AppAssets.bahrainFlagIcon)];
    return SheetFrame(
      title: t.address.selectAddress,
      children: [
        Text(t.address.selectCountry, style: AppTextStyle.subtitle1Bold),
        SizedBox(height: 14.h),
        for (final (name, flag) in countries)
          Padding(
            padding: EdgeInsetsDirectional.only(bottom: 16.h),
            child: ChoiceRow(
              selected: _value == name,
              onTap: () async {
                setState(() => _value = name);
                await Future<void>.delayed(const Duration(milliseconds: 260));
                if (context.mounted) Navigator.of(context).pop(name);
              },
              child: Row(
                children: [
                  AppSvg(flag, width: 21.w, height: 17.h),
                  SizedBox(width: 10.w),
                  Text(name, style: AppTextStyle.subtitle1),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
