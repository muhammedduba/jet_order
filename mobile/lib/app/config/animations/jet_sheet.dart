import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Opens a bottom sheet that rises with a soft overshoot over a blurred,
/// dimmed backdrop while the page behind sinks back (see `JetPage`).
/// Drag it down, or fling it, to close.
///
/// ```dart
/// final country = await showJetSheet<String>(context, builder: (_) => const SelectCountrySheet());
/// ```
Future<T?> showJetSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  HapticFeedback.lightImpact();
  return Navigator.of(context, rootNavigator: true).push(JetSheetRoute<T>(builder: builder));
}

/// The route behind [showJetSheet].
class JetSheetRoute<T> extends PopupRoute<T> {
  /// Creates the route.
  JetSheetRoute({required this.builder});

  /// Builds the sheet content.
  final WidgetBuilder builder;

  @override
  Color? get barrierColor => null;

  @override
  bool get barrierDismissible => true;

  @override
  String? get barrierLabel => 'sheet';

  @override
  Duration get transitionDuration => AppConstants.slow;

  @override
  Duration get reverseTransitionDuration => AppConstants.normal;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) => _SheetFrame(
    route: this,
    child: Builder(builder: builder),
  );

  @override
  Widget buildModalBarrier() => AnimatedBuilder(
    animation: animation!,
    builder: (context, _) {
      final t = Curves.easeOut.transform(animation!.value);
      return GestureDetector(
        onTap: () => Navigator.of(context).maybePop(),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 6 * t, sigmaY: 6 * t),
          child: ColoredBox(
            color: Colors.black.withValues(alpha: 0.28 * t),
            child: const SizedBox.expand(),
          ),
        ),
      );
    },
  );
}

class _SheetFrame extends StatefulWidget {
  const _SheetFrame({required this.route, required this.child});

  final JetSheetRoute<dynamic> route;
  final Widget child;

  @override
  State<_SheetFrame> createState() => _SheetFrameState();
}

class _SheetFrameState extends State<_SheetFrame> {
  double _drag = 0;
  double _height = 1;

  @override
  Widget build(BuildContext context) {
    final anim = widget.route.animation!;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return AnimatedBuilder(
      animation: anim,
      child: widget.child,
      builder: (context, child) {
        final forward = anim.status == AnimationStatus.forward || anim.status == AnimationStatus.completed;
        final t = (forward ? const Cubic(0.2, 1.16, 0.32, 1) : Curves.easeInCubic).transform(anim.value);
        return Align(
          alignment: AlignmentDirectional.bottomCenter,
          child: FractionalTranslation(
            translation: Offset(0, 1 - t),
            child: Transform.translate(
              offset: Offset(0, _drag),
              child: GestureDetector(
                onVerticalDragUpdate: (d) => setState(() => _drag = (_drag + d.delta.dy).clamp(-24, double.infinity)),
                onVerticalDragEnd: (d) {
                  if (_drag > _height * 0.25 || d.velocity.pixelsPerSecond.dy > 700) {
                    Navigator.of(context).maybePop();
                  } else {
                    setState(() => _drag = 0);
                  }
                },
                child: Padding(
                  padding: EdgeInsetsDirectional.only(bottom: bottom),
                  child: LayoutBuilder(
                    builder: (context, c) {
                      return _Measure(onHeight: (h) => _height = h, child: child!);
                    },
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Measure extends SingleChildRenderObjectWidget {
  const _Measure({required this.onHeight, required super.child});

  final ValueChanged<double> onHeight;

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderMeasure(onHeight);
}

class _RenderMeasure extends RenderProxyBox {
  _RenderMeasure(this.onHeight);

  final ValueChanged<double> onHeight;

  @override
  void performLayout() {
    super.performLayout();
    onHeight(size.height);
  }
}
