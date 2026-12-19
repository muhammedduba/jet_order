import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/enums/state_status.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/animations/shimmer.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';
import 'package:material_ui/material_ui.dart';

/// Shows loading, empty, failure or the content of a [DataState], with a
/// soft cross-fade between them.
class AppStateBuilder<T> extends StatelessWidget {
  /// Creates the builder.
  const AppStateBuilder({required this.state, required this.builder, super.key, this.onRetry, this.loading, this.empty});

  /// Current state.
  final DataState<T> state;

  /// Builds the content.
  final Widget Function(BuildContext context, T data) builder;

  /// Retry action.
  final VoidCallback? onRetry;

  /// Custom loading skeleton.
  final Widget? loading;

  /// Custom empty layout.
  final Widget? empty;

  @override
  Widget build(BuildContext context) {
    final Widget child = switch (state.status) {
      StateStatus.initial || StateStatus.loading => KeyedSubtree(key: const ValueKey('loading'), child: loading ?? const AppLoadingLayout()),
      StateStatus.empty => KeyedSubtree(
        key: const ValueKey('empty'),
        child: empty ?? AppEmptyDataLayout(title: t.common.emptyTitle, body: t.common.emptyBody),
      ),
      StateStatus.failure => AppFailureLayout(key: const ValueKey('failure'), onRetry: onRetry),
      StateStatus.success => KeyedSubtree(key: const ValueKey('data'), child: builder(context, state.data as T)),
    };
    return AnimatedSwitcher(
      duration: AppConstants.slow,
      switchInCurve: AppConstants.glide,
      transitionBuilder: (c, a) => FadeTransition(opacity: a, child: c),
      layoutBuilder: (current, previous) => Stack(alignment: AlignmentDirectional.topStart, children: [...previous, ?current]),
      child: child,
    );
  }
}

/// Shimmering skeleton rows.
class AppLoadingLayout extends StatelessWidget {
  /// Creates the skeleton.
  const AppLoadingLayout({super.key, this.rows = 5, this.rowHeight, this.padding});

  /// Number of rows.
  final int rows;

  /// Row height.
  final double? rowHeight;

  /// Padding.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: padding ?? EdgeInsetsDirectional.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Shimmer(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              for (var i = 0; i < rows; i++)
                Container(
                  height: rowHeight ?? 86.h,
                  margin: EdgeInsetsDirectional.only(bottom: 15.h),
                  decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(AppDimensions.radiusButton)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The empty state: the logo floats gently over a soft shadow.
class AppEmptyDataLayout extends StatelessWidget {
  /// Creates the layout.
  const AppEmptyDataLayout({required this.title, required this.body, super.key, this.action});

  /// Title.
  final String title;

  /// Body.
  final String body;

  /// Optional button.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 40.w, vertical: 60.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Float(
            shadow: Container(
              width: 46.r,
              height: 8.r,
              decoration: BoxDecoration(color: colors.shadow.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(10)),
            ),
            child: Opacity(
              opacity: 0.9,
              child: AppSvg(AppAssets.logo, width: 64.r, height: 100.r),
            ),
          ),
          SizedBox(height: 24.h),
          Text(title, style: AppTextStyle.h3, textAlign: TextAlign.center),
          SizedBox(height: 8.h),
          Text(
            body,
            style: AppTextStyle.body.copyWith(color: colors.onSurface.withValues(alpha: 0.7)),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[SizedBox(height: 24.h), action!],
        ],
      ),
    );
  }
}

class _Float extends StatefulWidget {
  const _Float({required this.shadow, required this.child});

  final Widget child;
  final Widget shadow;

  @override
  State<_Float> createState() => _FloatState();
}

class _FloatState extends State<_Float> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, _) {
      final v = Curves.easeInOut.transform(_c.value);
      return Column(
        children: [
          Transform.translate(
            offset: Offset(0, -10 * v),
            child: Transform.rotate(angle: 0.05 * (v - 0.5), child: widget.child),
          ),
          SizedBox(height: 6.h),
          Transform.scale(scale: 1 - 0.3 * v, child: widget.shadow),
        ],
      );
    },
  );
}

/// The failure state with a retry button.
class AppFailureLayout extends StatelessWidget {
  /// Creates the layout.
  const AppFailureLayout({super.key, this.onRetry});

  /// Retry action.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => AppEmptyDataLayout(
    title: t.common.failureTitle,
    body: t.common.failureBody,
    action: onRetry == null ? null : PrimaryButton(label: t.common.retry, onPressed: onRetry),
  );
}
