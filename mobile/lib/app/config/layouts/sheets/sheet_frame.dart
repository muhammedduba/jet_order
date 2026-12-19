import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// The white bottom sheet body with a grab handle, a title and the round
/// close icon at the end, as in the Figma sheets.
class SheetFrame extends StatelessWidget {
  /// Creates the frame.
  const SheetFrame({required this.title, required this.children, super.key, this.actions = const []});

  /// Title.
  final String title;

  /// Body, revealed with a stagger.
  final List<Widget> children;

  /// Extra icons before the close icon.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Material(
      color: colors.surface,
      borderRadius: BorderRadiusDirectional.vertical(top: Radius.circular(AppDimensions.radiusXl)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(30.w, 10.h, 20.w, 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36.w,
                  height: 4.h,
                  decoration: BoxDecoration(color: colors.outline, borderRadius: BorderRadius.circular(4)),
                ),
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  Expanded(child: Text(title, style: AppTextStyle.h3.copyWith(height: 1))),
                  for (final a in actions) ...[a, SizedBox(width: 8.w)],
                  SquareIconButton(icon: AppAssets.closeAltIcon, background: colors.surface, onTap: () => Navigator.of(context).maybePop()),
                ],
              ),
              SizedBox(height: 18.h),
              for (final (i, c) in children.indexed) StaggerIn(index: i + 1, offset: const Offset(0, 16), child: c),
            ],
          ),
        ),
      ),
    );
  }
}
