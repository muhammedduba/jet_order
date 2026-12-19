import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/layouts/nav/jet_bottom_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Holds the four tabs and the animated bottom bar.
class MainShell extends StatelessWidget {
  /// Creates the shell.
  const MainShell({required this.shell, required this.children, super.key});

  /// go_router's shell.
  final StatefulNavigationShell shell;

  /// One navigator per tab.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: _FadeThroughStack(index: shell.currentIndex, children: children),
    bottomNavigationBar: JetBottomBar(
      index: shell.currentIndex,
      onTap: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
    ),
  );
}

/// Keeps every tab alive and cross-fades between them: the old tab fades and
/// sinks a little, the new one rises from 97% and sharpens.
class _FadeThroughStack extends StatefulWidget {
  const _FadeThroughStack({required this.index, required this.children});

  final int index;
  final List<Widget> children;

  @override
  State<_FadeThroughStack> createState() => _FadeThroughStackState();
}

class _FadeThroughStackState extends State<_FadeThroughStack> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: AppConstants.slow, value: 1);
  late int _from = widget.index;

  @override
  void didUpdateWidget(covariant _FadeThroughStack oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _from = oldWidget.index;
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, _) {
      final t = _c.value;
      return Stack(
        fit: StackFit.expand,
        children: [
          for (final (i, child) in widget.children.indexed)
            Builder(
              builder: (context) {
                final current = i == widget.index;
                final leaving = i == _from && !current && t < 1;
                final double opacity;
                final double scale;
                if (current) {
                  final v = AppConstants.glide.transform(((t - 0.25) / 0.75).clamp(0, 1));
                  opacity = t == 1 ? 1 : v;
                  scale = 0.97 + 0.03 * v;
                } else if (leaving) {
                  final v = Curves.easeOut.transform((t / 0.35).clamp(0, 1));
                  opacity = 1 - v;
                  scale = 1 - 0.02 * v;
                } else {
                  opacity = 0;
                  scale = 1;
                }
                return Offstage(
                  offstage: !current && !leaving,
                  child: IgnorePointer(
                    ignoring: !current,
                    child: TickerMode(
                      enabled: current || leaving,
                      child: Opacity(
                        opacity: opacity,
                        child: Transform.scale(scale: scale, child: child),
                      ),
                    ),
                  ),
                );
              },
            ),
        ],
      );
    },
  );
}
