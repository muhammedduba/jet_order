import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// What the primary button is doing.
enum ButtonPhase { idle, loading, done }

/// Figma `Primary_Button`: pink, 52 tall, soft pink glow. While [phase] is
/// loading it melts into a circle with a spinner, then shows a check.
class PrimaryButton extends StatelessWidget {
  /// Creates the button.
  const PrimaryButton({required this.label, super.key, this.onPressed, this.phase = ButtonPhase.idle, this.outlined = false, this.icon, this.height});

  /// Label, shown upper case like the Figma button style.
  final String label;

  /// Tap callback.
  final VoidCallback? onPressed;

  /// Current phase.
  final ButtonPhase phase;

  /// White with a dark border (Wallet "Deposited").
  final bool outlined;

  /// Optional trailing icon.
  final String? icon;

  /// Custom height.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final h = height ?? 52.h;
    final bg = outlined ? colors.surface : colors.primary;
    final fg = outlined ? colors.onSurface : colors.onPrimary;
    return LayoutBuilder(
      builder: (context, c) {
        final collapsed = phase != ButtonPhase.idle;
        final w = collapsed ? h : c.maxWidth;
        return Center(
          child: SpringPress(
            onTap: phase == ButtonPhase.idle ? onPressed : null,
            child: AnimatedContainer(
              duration: AppConstants.slow,
              curve: AppConstants.glide,
              width: w,
              height: h,
              decoration: BoxDecoration(
                color: phase == ButtonPhase.done ? colors.success : bg,
                borderRadius: BorderRadius.circular(collapsed ? h / 2 : AppDimensions.radiusButton),
                border: outlined ? Border.all(color: colors.onSurface) : null,
                boxShadow: outlined
                    ? null
                    : [
                        BoxShadow(
                          color: (phase == ButtonPhase.done ? colors.success : colors.primary).withValues(alpha: 0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: AnimatedSwitcher(
                duration: AppConstants.normal,
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: ScaleTransition(scale: Tween<double>(begin: 0.6, end: 1).animate(a), child: child),
                ),
                child: switch (phase) {
                  ButtonPhase.loading => SizedBox(
                    key: const ValueKey('l'),
                    width: 22.r,
                    height: 22.r,
                    child: CircularProgressIndicator(strokeWidth: 2.4, color: fg, strokeCap: StrokeCap.round),
                  ),
                  ButtonPhase.done => AppSvg(AppAssets.checkIcon, key: const ValueKey('d'), color: colors.onPrimary),
                  ButtonPhase.idle => FittedBox(
                    key: const ValueKey('i'),
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(label.toUpperCase(), maxLines: 1, style: AppTextStyle.button.copyWith(color: fg)),
                        if (icon != null) ...[SizedBox(width: 8.w), AppSvg(icon!, size: 20.r, color: fg)],
                      ],
                    ),
                  ),
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
