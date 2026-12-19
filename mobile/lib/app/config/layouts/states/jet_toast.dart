import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

/// A frosted pill that drops from the top like an iOS notification and
/// lifts away after a moment.
///
/// ```dart
/// JetToast.show(context, t.product.added);
/// ```
abstract final class JetToast {
  static OverlayEntry? _current;

  /// Shows [message].
  static void show(BuildContext context, String message, {bool error = false}) {
    _current?.remove();
    final overlay = Overlay.of(context, rootOverlay: true);
    HapticFeedback.lightImpact();
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Toast(
        message: message,
        error: error,
        onDone: () {
          if (_current == entry) _current = null;
          entry.remove();
        },
      ),
    );
    _current = entry;
    overlay.insert(entry);
  }
}

class _Toast extends StatefulWidget {
  const _Toast({required this.message, required this.error, required this.onDone});

  final String message;
  final bool error;
  final VoidCallback onDone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppConstants.slow);

  @override
  void initState() {
    super.initState();
    _c.forward();
    Future<void>.delayed(const Duration(milliseconds: 2200), () async {
      if (!mounted) return;
      await _c.reverse();
      widget.onDone();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Positioned(
      top: MediaQuery.paddingOf(context).top + 8,
      left: 20.w,
      right: 20.w,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) {
          final t = (_c.status == AnimationStatus.reverse ? Curves.easeIn : AppConstants.pop).transform(_c.value);
          return Opacity(
            opacity: _c.value,
            child: Transform.translate(
              offset: Offset(0, -60 * (1 - t)),
              child: Transform.scale(scale: 0.9 + 0.1 * t, child: child),
            ),
          );
        },
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusXxl),
            child: BackdropFilter(
              filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w, vertical: 12.h),
                color: (widget.error ? colors.error : colors.secondary).withValues(alpha: 0.86),
                child: Text(
                  widget.message,
                  style: AppTextStyle.subtitle1Bold.copyWith(color: colors.onSecondary),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
