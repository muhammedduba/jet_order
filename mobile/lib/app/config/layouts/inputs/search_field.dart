import 'dart:async';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/constants/app_hero_tags.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// The rounded search bar. As a button ([onTap] set, not [editable]) its
/// hint cycles through example searches with a soft vertical roll, and it
/// flies (Hero) into the real search field.
class SearchField extends StatefulWidget {
  /// Creates the bar.
  const SearchField({
    required this.hint,
    super.key,
    this.controller,
    this.onTap,
    this.onSubmitted,
    this.onFilter,
    this.editable = true,
    this.autofocus = false,
    this.cycle = const [],
    this.bold = false,
  });

  /// Placeholder.
  final String hint;

  /// Text controller.
  final TextEditingController? controller;

  /// Tap, for the read-only version.
  final VoidCallback? onTap;

  /// Submit callback.
  final ValueChanged<String>? onSubmitted;

  /// Shows the filter icon.
  final VoidCallback? onFilter;

  /// Whether typing is allowed.
  final bool editable;

  /// Focus on open.
  final bool autofocus;

  /// Example words the hint rolls through.
  final List<String> cycle;

  /// Bold text (search results show the query in bold).
  final bool bold;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  Timer? _timer;
  int _i = -1;

  @override
  void initState() {
    super.initState();
    if (widget.cycle.isNotEmpty) {
      _timer = Timer.periodic(const Duration(milliseconds: 2600), (_) {
        if (mounted) setState(() => _i = (_i + 1) % (widget.cycle.length + 1) - 1);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final hint = _i < 0 ? widget.hint : widget.cycle[_i];
    final hintStyle = AppTextStyle.subtitle1.copyWith(color: colors.onSurface.withValues(alpha: 0.6));
    final bar = Container(
      height: 44.h,
      padding: EdgeInsetsDirectional.only(start: 16.w, end: 12.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: colors.outline, width: 2),
      ),
      child: Row(
        children: [
          AppSvg(AppAssets.searchStrokeIcon, size: 20.r, color: colors.onSurface.withValues(alpha: 0.6)),
          SizedBox(width: 8.w),
          Expanded(
            child: widget.editable
                ? Material(
                    type: MaterialType.transparency,
                    child: TextField(
                      controller: widget.controller,
                      autofocus: widget.autofocus,
                      onSubmitted: widget.onSubmitted,
                      textInputAction: TextInputAction.search,
                      cursorColor: colors.primary,
                      style: (widget.bold ? AppTextStyle.subtitle1Bold : AppTextStyle.subtitle1).copyWith(color: colors.onSurface),
                      decoration: InputDecoration(isCollapsed: true, border: InputBorder.none, hintText: widget.hint, hintStyle: hintStyle),
                    ),
                  )
                : ClipRect(
                    child: AnimatedSwitcher(
                      duration: AppConstants.slow,
                      switchInCurve: AppConstants.glide,
                      transitionBuilder: (child, a) => SlideTransition(
                        position: Tween<Offset>(begin: const Offset(0, 0.8), end: Offset.zero).animate(a),
                        child: FadeTransition(opacity: a, child: child),
                      ),
                      layoutBuilder: (current, previous) => Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?current]),
                      child: Text(hint, key: ValueKey(hint), style: hintStyle, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ),
          ),
          if (widget.onFilter != null)
            SpringPress(
              onTap: widget.onFilter,
              scale: 0.85,
              child: AppSvg(AppAssets.filterIcon, size: 22.r, color: colors.onSurface),
            ),
        ],
      ),
    );
    final hero = Hero(
      tag: AppHeroTags.searchBar,
      child: Material(type: MaterialType.transparency, child: bar),
    );
    if (widget.editable) return hero;
    return SpringPress(onTap: widget.onTap, scale: 0.98, child: hero);
  }
}
