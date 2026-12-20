import 'package:go_router/go_router.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scale.dart';
import 'package:jet_order_dashboard/app/features/shell/widgets/dash_header.dart';
import 'package:jet_order_dashboard/app/features/shell/widgets/sidebar.dart';
import 'package:material_ui/material_ui.dart';

/// Frame around every dashboard page: header on top, sidebar on the left,
/// the page on the right. Folding the sidebar slides it to an icon rail and
/// the page grows into the space.
class DashShell extends StatefulWidget {
  /// Creates the shell.
  const DashShell({required this.location, required this.child, super.key});

  /// Current route.
  final String location;

  /// The page.
  final Widget child;

  @override
  State<DashShell> createState() => _DashShellState();
}

class _DashShellState extends State<DashShell> {
  bool _folded = false;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScale.of(context);
    return Scaffold(
      backgroundColor: const Color(0xFFFDFDFD),
      body: Column(
        children: [
          DashHeader(scale: s, folded: _folded, onFold: () => setState(() => _folded = !_folded)),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 460),
                  curve: const Cubic(0.16, 1, 0.3, 1),
                  width: (_folded ? 72 : 208) * s,
                  child: ClipRect(
                    child: DashSidebar(location: widget.location, scale: s, collapsed: _folded, onGo: (p) => context.go(p)),
                  ),
                ),
                Expanded(child: ClipRect(child: widget.child)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
