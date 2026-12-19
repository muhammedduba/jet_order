import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/price_extension.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/selection/choice_row.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/features/search_filter/controller/search_filter_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Search filter`: each group folds open when its box is ticked.
class SearchFilterSheet extends StatelessWidget {
  /// Creates the sheet.
  const SearchFilterSheet({super.key});

  /// Opens the sheet.
  static Future<void> show(BuildContext context) => showJetSheet<void>(context, builder: (_) => const SearchFilterSheet());

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SearchFilterCubit(),
    child: BlocBuilder<SearchFilterCubit, SearchFilterState>(
      builder: (context, s) {
        final cubit = context.read<SearchFilterCubit>();
        final colors = context.appColors;
        Widget fold(bool open, Widget child) => AnimatedSize(
          duration: AppConstants.slow,
          curve: AppConstants.glide,
          child: AnimatedOpacity(
            duration: AppConstants.normal,
            opacity: open ? 1 : 0,
            child: open ? child : const SizedBox(width: double.infinity),
          ),
        );
        Widget box(String value, {String? unit}) => Container(
          height: 40.h,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 14.w),
          decoration: BoxDecoration(
            border: Border.all(color: colors.outline, width: 2),
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
          ),
          child: Row(
            children: [
              Expanded(child: RollingText(value, style: AppTextStyle.subtitle1)),
              if (unit != null) Text(unit, style: AppTextStyle.subtitle1),
            ],
          ),
        );
        final kinds = [
          (ShopKind.food, t.home.food, AppAssets.foodVector),
          (ShopKind.groceries, t.home.groceries, AppAssets.groceriesVector),
          (ShopKind.mobile, t.home.mobile, AppAssets.mobileVector),
          (ShopKind.clothes, t.home.clothes, AppAssets.clothVector),
        ];
        return SheetFrame(
          title: t.search.filterBy,
          children: [
            ChoiceRow(
              square: true,
              selected: s.byCategory,
              onTap: cubit.toggleCategoryFilter,
              child: Text(t.search.byCategory, style: AppTextStyle.subtitle1),
            ),
            fold(
              s.byCategory,
              Padding(
                padding: EdgeInsetsDirectional.only(top: 10.h, bottom: 6.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    for (final (k, label, vector) in kinds)
                      SpringPress(
                        onTap: () => cubit.toggleKind(k),
                        child: AnimatedContainer(
                          duration: AppConstants.normal,
                          curve: AppConstants.glide,
                          width: 72.r,
                          height: 72.r,
                          decoration: BoxDecoration(
                            color: s.categories.contains(k) ? colors.secondary : colors.surfaceVariant,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AnimatedScale(
                                duration: AppConstants.slow,
                                curve: AppConstants.pop,
                                scale: s.categories.contains(k) ? 0.9 : 0.75,
                                child: AppSvg(vector, size: 52.r),
                              ),
                              PositionedDirectional(
                                bottom: 4.h,
                                child: Text(
                                  label,
                                  style: AppTextStyle.subtitle2.copyWith(color: s.categories.contains(k) ? colors.onSecondary : colors.onSurface),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            ChoiceRow(
              square: true,
              selected: s.byClosest,
              onTap: cubit.toggleClosest,
              child: Text(t.search.byClosest, style: AppTextStyle.subtitle1),
            ),
            fold(
              s.byClosest,
              Padding(
                padding: EdgeInsetsDirectional.only(top: 10.h),
                child: Row(
                  children: [
                    Expanded(child: box(t.search.farAway)),
                    SizedBox(width: 12.w),
                    Expanded(child: box('+${s.meters}', unit: t.search.meter)),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            ChoiceRow(
              square: true,
              selected: s.byPrice,
              onTap: cubit.togglePrice,
              child: Text(t.search.byPrice, style: AppTextStyle.subtitle1),
            ),
            fold(
              s.byPrice,
              Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: colors.secondary,
                      inactiveTrackColor: colors.outline,
                      thumbColor: colors.secondary,
                      overlayColor: colors.secondary.withValues(alpha: 0.12),
                      trackHeight: 3,
                      rangeThumbShape: const RoundRangeSliderThumbShape(enabledThumbRadius: 9, elevation: 3),
                    ),
                    child: RangeSlider(
                      values: RangeValues(s.min, s.max),
                      max: 50,
                      onChanged: (v) => cubit.range(double.parse(v.start.toStringAsFixed(2)), double.parse(v.end.toStringAsFixed(2))),
                    ),
                  ),
                  Row(
                    children: [
                      Text(t.search.startFrom, style: AppTextStyle.subtitle1),
                      const Spacer(),
                      Text(t.search.to, style: AppTextStyle.subtitle1),
                      SizedBox(width: 120.w),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(child: box(s.min.amount, unit: t.common.jod)),
                      SizedBox(width: 12.w),
                      Expanded(child: box(s.max.amount, unit: t.common.jod)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 26.h),
            PrimaryButton(label: t.search.applyFilter, onPressed: () => Navigator.of(context).pop()),
          ],
        );
      },
    ),
  );
}
