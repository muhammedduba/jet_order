import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:material_ui/material_ui.dart';

/// Shows text where every character that changes rolls vertically, like an
/// odometer. Great for prices, totals and counters.
///
/// ```dart
/// RollingText(total.jod, style: AppTextStyle.h4)
/// ```
class RollingText extends StatelessWidget {
  /// Creates the text.
  const RollingText(this.text, {super.key, this.style, this.duration = AppConstants.normal});

  /// The text to show.
  final String text;

  /// Style.
  final TextStyle? style;

  /// Roll time per character.
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    final chars = text.characters.toList();
    return Row(
      mainAxisSize: MainAxisSize.min,
      textDirection: TextDirection.ltr,
      children: [
        for (final (i, c) in chars.indexed)
          _RollingChar(
            key: ValueKey(chars.length - i),
            char: c,
            style: style,
            duration: duration + Duration(milliseconds: 25 * i),
          ),
      ],
    );
  }
}

class _RollingChar extends StatelessWidget {
  const _RollingChar({required this.char, required this.style, required this.duration, super.key});

  final String char;
  final TextStyle? style;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedSwitcher(
        duration: duration,
        switchInCurve: AppConstants.glide,
        switchOutCurve: Curves.easeIn,
        layoutBuilder: (current, previous) => Stack(alignment: Alignment.center, children: [...previous, ?current]),
        transitionBuilder: (child, animation) {
          final incoming = child.key == ValueKey(char);
          final slide = Tween<Offset>(begin: incoming ? const Offset(0, 0.9) : const Offset(0, -0.9), end: Offset.zero).animate(animation);
          return SlideTransition(
            position: slide,
            child: FadeTransition(opacity: animation, child: child),
          );
        },
        child: Text(char, key: ValueKey(char), style: style),
      ),
    );
  }
}

/// Counts from the previous value to [value] with a soft ease.
///
/// ```dart
/// CountUp(value: 214.52, builder: (v) => Text(v.jod))
/// ```
class CountUp extends StatelessWidget {
  /// Creates the counter.
  const CountUp({required this.value, required this.builder, super.key, this.duration = const Duration(milliseconds: 1200)});

  /// Target value.
  final double value;

  /// Builds the text for the current value.
  final Widget Function(double value) builder;

  /// Time of the count.
  final Duration duration;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value),
    duration: duration,
    curve: AppConstants.glide,
    builder: (context, v, _) => builder(v),
  );
}
