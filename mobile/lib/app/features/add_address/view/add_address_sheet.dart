import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/inputs/app_text_field.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/features/add_address/controller/add_address_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Add adress` (400:11110): the new address form.
class AddAddressSheet extends StatefulWidget {
  /// Creates the sheet.
  const AddAddressSheet({super.key, this.initial});

  /// Address being edited.
  final Address? initial;

  /// Opens the sheet.
  static Future<Address?> show(BuildContext context, {Address? initial}) => showJetSheet<Address>(context, builder: (_) => AddAddressSheet(initial: initial));

  @override
  State<AddAddressSheet> createState() => _AddAddressSheetState();
}

class _AddAddressSheetState extends State<AddAddressSheet> {
  late final _address = TextEditingController(text: widget.initial?.line);
  final _city = TextEditingController();
  final _area = TextEditingController();
  late final _label = TextEditingController(text: widget.initial?.label);

  @override
  void dispose() {
    for (final c in [_address, _city, _area, _label]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocProvider(
      create: (_) => AddAddressCubit(),
      child: BlocBuilder<AddAddressCubit, ButtonPhase>(
        builder: (context, phase) => SheetFrame(
          title: t.address.addNew,
          children: [
            SpringPress(
              onTap: () {
                Navigator.of(context).pop();
                context.push(AppRoutes.map);
              },
              child: Row(
                children: [
                  AppSvg(AppAssets.locationIcon, color: colors.tertiary),
                  SizedBox(width: 4.w),
                  Text(t.common.useCurrentLocation.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            AppTextField(label: t.address.address, hint: t.address.addressHint, controller: _address, height: 44.h),
            SizedBox(height: 12.h),
            AppTextField(label: t.address.city, hint: t.address.cityHint, controller: _city, height: 44.h),
            SizedBox(height: 12.h),
            AppTextField(label: t.address.area, hint: t.address.areaHint, controller: _area, height: 44.h),
            SizedBox(height: 12.h),
            AppTextField(label: t.address.label, hint: t.address.labelHint, controller: _label, height: 44.h),
            SizedBox(height: 26.h),
            PrimaryButton(
              label: t.common.add,
              phase: phase,
              onPressed: () async {
                final address = await context.read<AddAddressCubit>().save(
                  id: widget.initial?.id,
                  label: _label.text,
                  line: [_address.text, _area.text, _city.text].where((s) => s.trim().isNotEmpty).join(', '),
                );
                if (!context.mounted || address == null) return;
                context.read<AddressBookCubit>().save(address);
                Navigator.of(context).pop(address);
              },
            ),
          ],
        ),
      ),
    );
  }
}
