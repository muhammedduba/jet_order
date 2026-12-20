import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:material_ui/material_ui.dart';

/// What a user did on a drawn screen.
class FAction {
  const FAction(this.type, this.label, {this.node, this.row, this.from});

  /// `button`, `icon`, `row`, `tab`, `dropdown`.
  final String type;

  /// Button text, icon name or cell text.
  final String label;

  /// The node that was used.
  final FNode? node;

  /// Row index for table actions.
  final int? row;

  /// Global rect of what was tapped (modals grow out of it).
  final Rect? from;
}

/// Shared state for one drawn screen: scale, origin, the action callback,
/// selected tabs and the hovered table row.
class FigmaScope extends InheritedWidget {
  const FigmaScope({
    required this.scale,
    required this.origin,
    required this.onAction,
    required this.tabs,
    required this.hoverRow,
    required super.child,
    super.key,
  });

  /// Design pixel to logical pixel.
  final double scale;

  /// Design coordinates of the top left corner.
  final Offset origin;

  /// Called for every tap on something actionable.
  final ValueChanged<FAction> onAction;

  /// Selected tab per group (keyed by group position).
  final Map<String, ValueNotifier<int>> tabs;

  /// Y (design) of the table row under the pointer.
  final ValueNotifier<double?> hoverRow;

  /// The nearest scope.
  static FigmaScope of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<FigmaScope>()!;

  /// Scales a design length.
  double s(double v) => v * scale;

  @override
  bool updateShouldNotify(FigmaScope old) => old.scale != scale || old.origin != origin;
}

/// Global rect of the widget that owns [context].
Rect? fRectOf(BuildContext context) {
  final box = context.findRenderObject();
  if (box is! RenderBox || !box.hasSize) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}
