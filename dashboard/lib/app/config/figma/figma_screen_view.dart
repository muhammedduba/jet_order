import 'dart:math' as math;

import 'package:jet_order_dashboard/app/config/figma/figma_canvas.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scale.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/core/navigation/screen_navigator.dart';
import 'package:material_ui/material_ui.dart';

/// Shows one exported screen. A page fills the width next to the sidebar
/// and scrolls; a modal keeps the dashboard scale and sits in the middle.
class FigmaScreenView extends StatefulWidget {
  /// Creates the view.
  const FigmaScreenView({required this.slug, super.key, this.modal = false});

  /// File in `assets/screens`.
  final String slug;

  /// Drawn as a modal.
  final bool modal;

  @override
  State<FigmaScreenView> createState() => _FigmaScreenViewState();
}

class _FigmaScreenViewState extends State<FigmaScreenView> {
  late final Future<FScreen> _screen = FScreen.load(widget.slug);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<FScreen>(
      future: _screen,
      builder: (context, snap) {
        final screen = snap.data;
        if (screen == null) return const _Loading();
        return LayoutBuilder(
          builder: (context, c) {
            final size = MediaQuery.sizeOf(context);
            final scale = widget.modal ? math.min(FigmaScale.of(context), size.width * 0.94 / screen.width) : c.maxWidth / screen.width;
            final canvas = FigmaCanvas(
              screen: screen,
              scale: scale,
              onAction: (a) => ScreenNavigator.handle(context, widget.slug, modal: widget.modal, a: a),
            );
            if (widget.modal) {
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: size.height * 0.94),
                  child: Material(
                    type: MaterialType.transparency,
                    child: SingleChildScrollView(child: canvas),
                  ),
                ),
              );
            }
            return ColoredBox(
              color: Color(screen.bg ?? 0xFFFDFDFD),
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: 24 * scale),
                child: Align(alignment: Alignment.topLeft, child: canvas),
              ),
            );
          },
        );
      },
    );
  }
}

/// Soft breathing placeholder while a screen file loads.
class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const Center(
    child: SizedBox(width: 28, height: 28, child: CircularProgressIndicator(strokeWidth: 2.4, color: Color(0xFFEF227F))),
  );
}
