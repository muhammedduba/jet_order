import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/blur_reveal_text.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// The top of inner pages: back button, a big title that sharpens in word
/// by word, an optional subtitle, and an optional trailing action.
class PageHeader extends StatelessWidget {
  /// Creates the header.
  const PageHeader({required this.title, super.key, this.subtitle, this.trailing, this.showBack = true, this.titleStart});

  /// Big title.
  final String title;

  /// Line under the title.
  final Widget? subtitle;

  /// Widget aligned with the back button (Skip, Clear cart...).
  final Widget? trailing;

  /// Shows the back button.
  final bool showBack;

  /// Title start inset, 20 on auth pages, 35 on account pages.
  final double? titleStart;

  @override
  Widget build(BuildContext context) {
    final inset = titleStart ?? 20.w;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 26.h),
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
          child: SizedBox(
            height: 32.r,
            child: Row(children: [if (showBack) const JetBackButton(), const Spacer(), ?trailing]),
          ),
        ),
        SizedBox(height: 10.h),
        Padding(
          padding: EdgeInsetsDirectional.only(start: inset, end: 20.w),
          child: BlurRevealText(title, style: AppTextStyle.h1.copyWith(height: 1)),
        ),
        if (subtitle != null)
          Padding(
            padding: EdgeInsetsDirectional.only(start: inset + 1, end: 20.w, top: 10.h),
            child: StaggerIn(index: 3, offset: const Offset(0, 10), child: subtitle!),
          ),
      ],
    );
  }
}

/// A section title like "Recent searches" or "Summary".
class SectionTitle extends StatelessWidget {
  /// Creates the title.
  const SectionTitle(this.text, {super.key, this.trailing, this.small = false});

  /// Text.
  final String text;

  /// Widget at the end.
  final Widget? trailing;

  /// Uses H4 instead of H3.
  final bool small;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(text, style: (small ? AppTextStyle.h4 : AppTextStyle.h3).copyWith(height: 1), maxLines: 1),
        ),
      ),
      ?trailing,
    ],
  );
}
