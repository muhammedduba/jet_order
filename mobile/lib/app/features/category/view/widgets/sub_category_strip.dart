import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/cards/jet_card.dart';
import 'package:jet_order/app/config/layouts/media/app_image.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:material_ui/material_ui.dart';

/// The row of sub categories under a category title. [progress] goes from
/// 0 (big cards / photo badges) to 1 (the compact chips of the scrolled
/// state) and the two looks melt into each other.
class SubCategoryStrip extends StatelessWidget {
  /// Creates the strip.
  const SubCategoryStrip({required this.subs, required this.selected, required this.onSelect, required this.progress, required this.badges, super.key});

  /// Sub categories.
  final List<SubCategory> subs;

  /// Selected id or null.
  final String? selected;

  /// Select callback.
  final ValueChanged<String?> onSelect;

  /// Collapse progress.
  final double progress;

  /// Photo badges (Groceries) instead of cards (Food).
  final bool badges;

  @override
  Widget build(BuildContext context) {
    final big = badges ? 86.h : 70.h;
    final small = 30.h;
    final h = big + (small - big) * progress;
    return SizedBox(
      height: h + 12.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        clipBehavior: Clip.none,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w, vertical: 6.h),
        itemCount: subs.length,
        separatorBuilder: (_, _) => progress > 0.5
            ? Center(
                child: Container(
                  width: 1,
                  height: small * 0.7,
                  margin: EdgeInsetsDirectional.symmetric(horizontal: 6.w),
                  color: context.appColors.outline,
                ),
              )
            : SizedBox(width: badges ? 15.w : 15.w),
        itemBuilder: (context, i) {
          final s = subs[i];
          final isSel = selected == s.id;
          return SpringPress(
            onTap: () => onSelect(isSel ? null : s.id),
            child: progress > 0.5
                ? _Compact(sub: s, selected: isSel, opacity: (progress - 0.5) * 2)
                : (badges
                      ? _Badge(sub: s, selected: isSel, height: h, opacity: 1 - progress * 2)
                      : _Card(sub: s, selected: isSel, height: h, opacity: 1 - progress * 2)),
          );
        },
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.sub, required this.selected, required this.height, required this.opacity});

  final SubCategory sub;
  final bool selected;
  final double height;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: AnimatedContainer(
        duration: AppConstants.normal,
        child: JetCard(
          width: 155.w,
          height: height,
          border: Border.all(color: selected ? colors.primary : Colors.transparent, width: 1.5),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              PositionedDirectional(
                start: 10.w,
                top: 0,
                bottom: 0,
                child: Center(
                  child: Text(
                    sub.name,
                    style: AppTextStyle.subtitle1.copyWith(color: colors.onSurface.withValues(alpha: selected ? 1 : 0.6)),
                  ),
                ),
              ),
              PositionedDirectional(
                end: -15.w,
                top: -10.h,
                child: AnimatedRotation(
                  duration: AppConstants.slow,
                  curve: AppConstants.pop,
                  turns: selected ? -0.03 : 0,
                  child: AnimatedScale(
                    duration: AppConstants.slow,
                    curve: AppConstants.pop,
                    scale: selected ? 1.12 : 1,
                    child: AppImage(sub.image ?? AppAssets.placeholderImage, width: 70.r, height: 70.r, fit: BoxFit.contain),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.sub, required this.selected, required this.height, required this.opacity});

  final SubCategory sub;
  final bool selected;
  final double height;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: AnimatedContainer(
        duration: AppConstants.slow,
        curve: AppConstants.pop,
        width: selected ? 124.w : 88.w,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.r),
          border: Border.all(color: selected ? colors.primary : colors.outline, width: 2),
          image: DecorationImage(image: AssetImage(sub.image ?? AppAssets.placeholderImage), fit: BoxFit.cover),
        ),
        child: AnimatedContainer(
          duration: AppConstants.slow,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: (selected ? colors.primary : colors.shadow).withValues(alpha: selected ? 0.7 : 0.55),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(sub.name, style: (selected ? AppTextStyle.subtitle2Bold : AppTextStyle.subtitle2).copyWith(color: colors.onPrimary)),
              if (selected) ...[SizedBox(width: 10.w), AppSvg(AppAssets.closeIcon, color: colors.onPrimary)],
            ],
          ),
        ),
      ),
    );
  }
}

class _Compact extends StatelessWidget {
  const _Compact({required this.sub, required this.selected, required this.opacity});

  final SubCategory sub;
  final bool selected;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Opacity(
      opacity: opacity.clamp(0, 1),
      child: Row(
        children: [
          Text(
            sub.name,
            style: (selected ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1).copyWith(color: colors.onSurface.withValues(alpha: selected ? 1 : 0.6)),
          ),
          SizedBox(width: 6.w),
          AppImage(sub.image ?? AppAssets.placeholderImage, width: 26.r, height: 26.r, fit: BoxFit.contain),
        ],
      ),
    );
  }
}
