import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/selection/choice_row.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/features/add_address/view/add_address_sheet.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Add adress` (409:5949): "Choice Address".
class ChoiceAddressSheet extends StatelessWidget {
  /// Creates the sheet.
  const ChoiceAddressSheet({super.key});

  /// Opens the sheet and returns the chosen address.
  static Future<Address?> show(BuildContext context) => showJetSheet<Address>(context, builder: (_) => const ChoiceAddressSheet());

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocBuilder<AddressBookCubit, (List<Address>, String)>(
      builder: (context, book) {
        final cubit = context.read<AddressBookCubit>();
        return SheetFrame(
          title: t.address.choiceAddress,
          actions: [
            SquareIconButton(
              icon: AppAssets.settingsIcon,
              background: colors.surface,
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.addresses);
              },
            ),
          ],
          children: [
            SpringPress(
              onTap: () async {
                Navigator.of(context).pop();
                await AddAddressSheet.show(context);
              },
              child: Row(
                children: [
                  AppSvg(AppAssets.locationIcon, color: colors.tertiary),
                  SizedBox(width: 4.w),
                  Text(t.common.useCurrentLocation.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                ],
              ),
            ),
            SizedBox(height: 14.h),
            for (final a in book.$1)
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 10.h),
                child: ChoiceRow(
                  height: 44.h,
                  selected: a.id == book.$2,
                  onTap: () async {
                    cubit.select(a.id);
                    await Future<void>.delayed(const Duration(milliseconds: 260));
                    if (context.mounted) Navigator.of(context).pop(a);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(a.label, style: a.id == book.$2 ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1),
                      SizedBox(height: 3.h),
                      Text(a.line, style: AppTextStyle.subtitle1, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
