import 'dart:ui' as ui;

import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Reveals a title word by word: each word rises, sharpens out of a blur
/// and fades in, a little after the previous one.
///
/// ```dart
/// BlurRevealText('Hi Ahmad', style: AppTextStyle.h1)
/// ```
class BlurRevealText extends StatefulWidget {
  /// Creates the reveal.
  const BlurRevealText(
    this.text, {
    super.key,
    this.style,
    this.delay = Duration.zero,
    this.duration = AppConstants.slow,
    this.wordStep = const Duration(milliseconds: 70),
    this.maxLines,
  });

  /// The text.
  final String text;

  /// Text style.
  final TextStyle? style;

  /// Wait before the first word.
  final Duration delay;

  /// Length of one word's reveal.
  final Duration duration;

  /// Delay between words.
  final Duration wordStep;

  /// Max lines.
  final int? maxLines;

  @override
  State<BlurRevealText> createState() => _BlurRevealTextState();
}

class _BlurRevealTextState extends State<BlurRevealText> with SingleTickerProviderStateMixin {
  late List<String> _words;
  late AnimationController _c;

  void _setup() {
    _words = widget.text.split(' ');
    final total = widget.duration + widget.wordStep * (_words.length - 1);
    _c = AnimationController(vsync: this, duration: total);
    Future<void>.delayed(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void initState() {
    super.initState();
    _setup();
  }

  @override
  void didUpdateWidget(covariant BlurRevealText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _c.dispose();
      _setup();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalMs = _c.duration!.inMilliseconds.toDouble();
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final ms = _c.value * totalMs;
        return Text.rich(
          TextSpan(
            children: [
              for (final (i, w) in _words.indexed) ...[
                WidgetSpan(
                  alignment: PlaceholderAlignment.baseline,
                  baseline: TextBaseline.alphabetic,
                  child: _word(w, ((ms - i * widget.wordStep.inMilliseconds) / widget.duration.inMilliseconds).clamp(0.0, 1.0)),
                ),
                if (i < _words.length - 1) TextSpan(text: ' ', style: widget.style),
              ],
            ],
          ),
          maxLines: widget.maxLines,
        );
      },
    );
  }

  Widget _word(String w, double raw) {
    final t = AppConstants.glide.transform(raw);
    final sigma = 8 * (1 - t);
    Widget child = Text(w, style: widget.style);
    if (sigma > 0.1) {
      child = ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma * 0.6),
        child: child,
      );
    }
    return Opacity(
      opacity: t,
      child: Transform.translate(offset: Offset(0, 14 * (1 - t)), child: child),
    );
  }
}
