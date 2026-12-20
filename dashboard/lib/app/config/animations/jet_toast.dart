import 'package:material_ui/material_ui.dart';

/// A small dark pill that springs up from the bottom with a pink tick,
/// stays a moment and slides away.
///
/// ```dart
/// JetToast.show(context, 'Saved');
/// ```
abstract final class JetToast {
  static OverlayEntry? _current;

  /// Shows [text].
  static void show(BuildContext context, String text) {
    _current?.remove();
    final overlay = Overlay.of(context, rootOverlay: true);
    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (_) => _Toast(
        text: text,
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
  const _Toast({required this.text, required this.onDone});

  final String text;
  final VoidCallback onDone;

  @override
  State<_Toast> createState() => _ToastState();
}

class _ToastState extends State<_Toast> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..forward().whenComplete(widget.onDone);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inT = CurvedAnimation(
      parent: _c,
      curve: const Interval(0, 0.22, curve: Cubic(0.3, 1.4, 0.5, 1)),
    );
    final outT = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.85, 1, curve: Curves.easeIn),
    );
    final tick = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.1, 0.3, curve: Curves.elasticOut),
    );
    return Positioned(
      left: 0,
      right: 0,
      bottom: 32,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _c,
          builder: (context, _) => Opacity(
            opacity: (inT.value.clamp(0, 1) * (1 - outT.value)).toDouble(),
            child: Transform.translate(
              offset: Offset(0, 40 * (1 - inT.value) + 20 * outT.value),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(10, 10, 18, 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF212138),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [BoxShadow(color: Color(0x33212138), blurRadius: 20, offset: Offset(0, 8))],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.scale(
                        scale: tick.value,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(color: Color(0xFFEF227F), shape: BoxShape.circle),
                          child: const Icon(Icons.check_rounded, size: 16, color: Colors.white),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.text,
                        style: const TextStyle(
                          fontFamily: 'Tajawal',
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Colors.white,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
