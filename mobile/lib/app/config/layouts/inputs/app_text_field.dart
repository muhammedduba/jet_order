import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `textfiled`: a bold label above a 56 tall rounded field. The border
/// glows pink while focused; passwords get the eye toggle.
class AppTextField extends StatefulWidget {
  /// Creates the field.
  const AppTextField({
    required this.label,
    required this.hint,
    super.key,
    this.controller,
    this.obscure = false,
    this.keyboardType,
    this.prefix,
    this.maxLines = 1,
    this.height,
    this.onChanged,
    this.textInputAction,
  });

  /// Label above the field. Empty hides it.
  final String label;

  /// Placeholder.
  final String hint;

  /// Controller.
  final TextEditingController? controller;

  /// Hides the text and shows the eye toggle.
  final bool obscure;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Widget before the text (phone flag and code).
  final Widget? prefix;

  /// Lines, for notes.
  final int maxLines;

  /// Custom height.
  final double? height;

  /// Change callback.
  final ValueChanged<String>? onChanged;

  /// Keyboard action.
  final TextInputAction? textInputAction;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final FocusNode _focus = FocusNode();
  late bool _hidden = widget.obscure;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final focused = _focus.hasFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty) ...[
          Padding(
            padding: EdgeInsetsDirectional.only(start: 15.w),
            child: Text(widget.label, style: AppTextStyle.subtitle2Bold),
          ),
          SizedBox(height: 7.h),
        ],
        AnimatedContainer(
          duration: AppConstants.normal,
          curve: AppConstants.glide,
          height: widget.maxLines > 1 ? null : (widget.height ?? 56.h),
          constraints: widget.maxLines > 1 ? BoxConstraints(minHeight: 96.h) : null,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 18.w),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            border: Border.all(color: focused ? colors.primary : colors.outline, width: 2),
            boxShadow: focused ? [BoxShadow(color: colors.primary.withValues(alpha: 0.12), blurRadius: 14, spreadRadius: 1)] : null,
          ),
          child: Row(
            crossAxisAlignment: widget.maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              if (widget.prefix != null) ...[widget.prefix!, SizedBox(width: 10.w)],
              Expanded(
                child: TextField(
                  controller: widget.controller,
                  focusNode: _focus,
                  obscureText: _hidden,
                  keyboardType: widget.keyboardType,
                  maxLines: widget.maxLines,
                  onChanged: widget.onChanged,
                  textInputAction: widget.textInputAction,
                  cursorColor: colors.primary,
                  style: AppTextStyle.subtitle1.copyWith(color: colors.onSurface),
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    contentPadding: EdgeInsetsDirectional.symmetric(vertical: widget.maxLines > 1 ? 14.h : 0),
                    hintText: widget.hint,
                    hintStyle: AppTextStyle.subtitle1.copyWith(color: colors.onSurface.withValues(alpha: 0.6)),
                  ),
                ),
              ),
              if (widget.obscure)
                GestureDetector(
                  onTap: () => setState(() => _hidden = !_hidden),
                  child: AnimatedOpacity(
                    duration: AppConstants.fast,
                    opacity: _hidden ? 0.45 : 1,
                    child: AppSvg(AppAssets.eyeIcon, size: AppDimensions.icon, color: colors.onSurface),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
