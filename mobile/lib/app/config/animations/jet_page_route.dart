import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoRouteTransitionMixin;
import 'package:go_router/go_router.dart' show CustomTransitionPage;
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// An iOS-style page with "depth": the new page glides in from the side
/// (with the native swipe-back gesture) while the page underneath sinks
/// back, rounds its corners and dims, like a card stack.
///
/// ```dart
/// GoRoute(path: '/cart', pageBuilder: (c, s) => JetPage(key: s.pageKey, child: const CartPage()));
/// ```
class JetPage<T> extends Page<T> {
  /// Creates the page.
  const JetPage({required this.child, super.key, super.name, super.arguments, super.restorationId, this.fullscreenDialog = false});

  /// The screen.
  final Widget child;

  /// Opens from the bottom like a modal.
  final bool fullscreenDialog;

  @override
  Route<T> createRoute(BuildContext context) => _JetPageRoute<T>(this);
}

class _JetPageRoute<T> extends PageRoute<T> with CupertinoRouteTransitionMixin<T> {
  _JetPageRoute(JetPage<T> page) : super(settings: page);

  JetPage<T> get _page => settings as JetPage<T>;

  @override
  Widget buildContent(BuildContext context) => _page.child;

  @override
  String? get title => null;

  @override
  bool get maintainState => true;

  @override
  bool get fullscreenDialog => _page.fullscreenDialog;

  @override
  Duration get transitionDuration => AppConstants.page;

  @override
  Duration get reverseTransitionDuration => AppConstants.normal;

  bool _coveredBySheet = false;

  @override
  bool canTransitionTo(TransitionRoute<dynamic> nextRoute) => super.canTransitionTo(nextRoute) || nextRoute is JetSheetRoute;

  @override
  void didChangeNext(Route<dynamic>? nextRoute) {
    super.didChangeNext(nextRoute);
    if (nextRoute is JetSheetRoute) {
      _coveredBySheet = true;
    } else if (nextRoute is PageRoute) {
      _coveredBySheet = false;
    }
  }

  @override
  Widget buildTransitions(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    final gated = _GatedAnimation(secondaryAnimation, () => _coveredBySheet, () => _coveredBySheet = false);
    final base = super.buildTransitions(context, animation, gated, child);
    return DepthRecede(animation: secondaryAnimation, child: base);
  }
}

/// Makes [child] recede (scale down, round corners, dim) as [animation]
/// goes from 0 to 1. Used for the page that is being covered.
class DepthRecede extends StatelessWidget {
  /// Creates the effect.
  const DepthRecede({required this.animation, required this.child, super.key, this.depth = 0.06, this.radius = 28, this.dim = 0.12});

  /// Drives the effect (0 = in front, 1 = fully covered).
  final Animation<double> animation;

  /// The screen.
  final Widget child;

  /// How much the page shrinks.
  final double depth;

  /// Corner radius when fully covered.
  final double radius;

  /// Black overlay opacity when fully covered.
  final double dim;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = AppConstants.glide.transform(animation.value);
        if (t == 0) return child!;
        return Transform.scale(
          scale: 1 - depth * t,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius * t),
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                child!,
                Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(color: Colors.black.withValues(alpha: dim * t)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A soft "fade through": the old screen fades and drifts back, the new one
/// fades in while growing from 96% and un-blurring.
///
/// ```dart
/// pageBuilder: (c, s) => JetFadePage(key: s.pageKey, child: const LoginPage())
/// ```
class JetFadePage<T> extends CustomTransitionPage<T> {
  /// Creates the page.
  JetFadePage({required super.child, super.key})
    : super(
        transitionDuration: AppConstants.page,
        reverseTransitionDuration: AppConstants.normal,
        transitionsBuilder: (context, animation, secondary, child) {
          final inT = CurvedAnimation(parent: animation, curve: AppConstants.glide);
          return FadeTransition(
            opacity: inT,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.96, end: 1).animate(inT),
              child: FadeTransition(
                opacity: Tween<double>(begin: 1, end: 0.0).animate(CurvedAnimation(parent: secondary, curve: Curves.easeOut)),
                child: child,
              ),
            ),
          );
        },
      );
}

/// Follows [parent] but reads 0 while [closed] says a sheet covers the page,
/// so the Cupertino parallax does not slide the page under a sheet.
class _GatedAnimation extends Animation<double> with AnimationWithParentMixin<double> {
  _GatedAnimation(this.parent, this.closed, this.reset) {
    parent.addStatusListener((s) {
      if (s == AnimationStatus.dismissed && closed()) reset();
    });
  }

  @override
  final Animation<double> parent;

  final bool Function() closed;
  final VoidCallback reset;

  @override
  double get value => closed() ? 0 : parent.value;
}
