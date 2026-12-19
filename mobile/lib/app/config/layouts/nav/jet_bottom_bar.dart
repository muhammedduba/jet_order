import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/worm_indicator.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `bar`: four tabs. The chosen icon morphs from stroke to fill,
/// rises to make room for its label, and the pink dash worms over to it.
class JetBottomBar extends StatelessWidget {
  /// Creates the bar.
  const JetBottomBar({required this.index, required this.onTap, super.key});

  /// Selected tab.
  final int index;

  /// Tab tap.
  final ValueChanged<int> onTap;

  static const List<(String, String)> _icons = [
    (AppAssets.homeStrokeIcon, AppAssets.homeFillIcon),
    (AppAssets.searchStrokeIcon, AppAssets.searchFillIcon),
    (AppAssets.wishlistStrokeIcon, AppAssets.wishlistFillIcon),
    (AppAssets.profileStrokeIcon, AppAssets.profileFillIcon),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final labels = [t.nav.home, t.nav.search, t.nav.wishlist, t.nav.profile];
    final slot = 88.w;
    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        boxShadow: [BoxShadow(color: colors.shadow.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 62.h,
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 4; i++)
                    _Tab(
                      width: slot,
                      selected: i == index,
                      label: labels[i],
                      stroke: _icons[i].$1,
                      fill: _icons[i].$2,
                      onTap: () {
                        if (i != index) HapticFeedback.selectionClick();
                        onTap(i);
                      },
                    ),
                ],
              ),
              PositionedDirectional(
                bottom: 0,
                start: (390.w - slot * 4) / 2 + slot / 2 - 4.5.w,
                child: AnimatedWorm(index: index, count: 4, slotWidth: slot, dotSize: Size(9.w, 4.h), color: colors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({required this.width, required this.selected, required this.label, required this.stroke, required this.fill, required this.onTap});

  final double width;
  final bool selected;
  final String label;
  final String stroke;
  final String fill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: width,
        height: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedPositioned(
              duration: AppConstants.slow,
              curve: AppConstants.pop,
              top: selected ? 12.h : 19.h,
              child: AnimatedSwitcher(
                duration: AppConstants.normal,
                transitionBuilder: (c, a) => ScaleTransition(
                  scale: Tween<double>(begin: 0.4, end: 1).animate(CurvedAnimation(parent: a, curve: AppConstants.pop)),
                  child: FadeTransition(opacity: a, child: c),
                ),
                child: AppSvg(selected ? fill : stroke, key: ValueKey(selected)),
              ),
            ),
            AnimatedPositioned(
              duration: AppConstants.slow,
              curve: AppConstants.glide,
              top: selected ? 36.h : 44.h,
              child: AnimatedOpacity(
                duration: AppConstants.normal,
                opacity: selected ? 1 : 0,
                child: Text(label, style: AppTextStyle.subtitle2Bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
