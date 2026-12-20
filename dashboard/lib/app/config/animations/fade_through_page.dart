import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Page change inside the dashboard shell: the old page sinks back and
/// fades, the new one rises 14 px into place and sharpens in.
///
/// ```dart
/// GoRoute(path: '/tags', pageBuilder: (c, s) => FadeThroughPage(key: s.pageKey, child: const TagsPage()))
/// ```
class FadeThroughPage extends CustomTransitionPage<void> {
  /// Creates the page.
  FadeThroughPage({required super.child, super.key})
    : super(
        transitionDuration: const Duration(milliseconds: 520),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (context, animation, secondary, child) {
          final inT = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.25, 1, curve: Cubic(0.16, 1, 0.3, 1)),
          );
          final outT = CurvedAnimation(
            parent: secondary,
            curve: const Interval(0, 0.45, curve: Curves.easeIn),
          );
          return AnimatedBuilder(
            animation: Listenable.merge([inT, outT]),
            child: child,
            builder: (context, c) => Opacity(
              opacity: (inT.value * (1 - outT.value)).clamp(0, 1),
              child: Transform.translate(
                offset: Offset(0, 14 * (1 - inT.value)),
                child: Transform.scale(scale: 1 - 0.02 * outT.value, child: c),
              ),
            ),
          );
        },
      );
}
