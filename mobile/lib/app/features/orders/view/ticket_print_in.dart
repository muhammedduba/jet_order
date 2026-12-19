import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Reveals a ticket as if it slid out of a printer: it unrolls from the
/// top with a slight swing that settles.
class TicketPrintIn extends StatelessWidget {
  /// Creates the reveal.
  const TicketPrintIn({required this.index, required this.child, super.key});

  /// Position in the list.
  final int index;

  /// The ticket.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delay = 120 * index;
    final total = 700 + delay;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: total),
      curve: Interval(delay / total, 1),
      child: child,
      builder: (context, v, child) {
        final t = AppConstants.glide.transform(v);
        final swing = (1 - Curves.elasticOut.transform(v)) * 0.06;
        return Opacity(
          opacity: t.clamp(0, 1),
          child: ClipRect(
            child: Align(
              alignment: AlignmentDirectional.topCenter,
              heightFactor: t.clamp(0.0, 1.0),
              child: Transform(
                alignment: AlignmentDirectional.topStart,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..rotateX(-swing * 4)
                  ..rotateZ(swing * 0.3),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
