import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/pop_in.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/features/add_address/view/add_address_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `My address` (both variants). Deleting a row folds it away; the
/// pink plus opens the Add New Address sheet.
class AddressesPage extends StatelessWidget {
  /// Creates the page.
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      floatingActionButton: PopIn(
        delay: const Duration(milliseconds: 400),
        child: SpringPress(
          onTap: () => AddAddressSheet.show(context),
          child: Container(
            width: 52.r,
            height: 52.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
              boxShadow: [BoxShadow(color: colors.primary.withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 4))],
            ),
            child: AppSvg(AppAssets.plusIcon, color: colors.onPrimary),
          ),
        ),
      ),
      body: SafeArea(
        child: BlocBuilder<AddressBookCubit, (List<Address>, String)>(
          builder: (context, book) => ListView(
            physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            children: [
              PageHeader(
                title: t.address.title,
                titleStart: 35.w,
                subtitle: Text(t.address.subtitle, style: AppTextStyle.subtitle1),
              ),
              SizedBox(height: 30.h),
              for (final (i, a) in book.$1.indexed)
                StaggerIn(
                  key: ValueKey(a.id),
                  index: i + 2,
                  child: _AddressRow(address: a),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddressRow extends StatefulWidget {
  const _AddressRow({required this.address});

  final Address address;

  @override
  State<_AddressRow> createState() => _AddressRowState();
}

class _AddressRowState extends State<_AddressRow> {
  bool _gone = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final a = widget.address;
    return AnimatedSize(
      duration: AppConstants.slow,
      curve: AppConstants.glide,
      child: _gone
          ? const SizedBox(width: double.infinity)
          : AnimatedOpacity(
              duration: AppConstants.normal,
              opacity: _gone ? 0 : 1,
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w, vertical: 10.h),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.label, style: AppTextStyle.h4.copyWith(height: 1.1)),
                              SizedBox(height: 4.h),
                              Text(a.line, style: AppTextStyle.subtitle1),
                            ],
                          ),
                        ),
                        SpringPress(
                          onTap: () => AddAddressSheet.show(context, initial: a),
                          scale: 0.8,
                          child: const AppSvg(AppAssets.editIcon),
                        ),
                        SizedBox(width: 10.w),
                        SpringPress(
                          scale: 0.8,
                          onTap: () async {
                            HapticFeedback.mediumImpact();
                            setState(() => _gone = true);
                            await Future<void>.delayed(AppConstants.slow);
                            if (context.mounted) context.read<AddressBookCubit>().remove(a.id);
                          },
                          child: AppSvg(AppAssets.deleteIcon, color: colors.onSurface),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: Divider(height: 1, thickness: 1, color: colors.outline),
                  ),
                ],
              ),
            ),
    );
  }
}
