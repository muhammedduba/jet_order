import 'package:flutter_svg/flutter_svg.dart';
import 'package:jet_order_dashboard/app/config/constants/app_assets.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scale.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:material_ui/material_ui.dart';

/// Shown for sidebar links whose frames are not in the Figma file yet.
/// The logo floats gently over a soft shadow.
class ComingSoonPage extends StatefulWidget {
  /// Creates the page.
  const ComingSoonPage({required this.title, super.key});

  /// Page name.
  final String title;

  @override
  State<ComingSoonPage> createState() => _ComingSoonPageState();
}

class _ComingSoonPageState extends State<ComingSoonPage> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = FigmaScale.of(context);
    return ColoredBox(
      color: FigmaColors.field,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _c,
              builder: (context, _) {
                final t = Curves.easeInOut.transform(_c.value);
                return Column(
                  children: [
                    Transform.translate(
                      offset: Offset(0, -10 * s * t),
                      child: SvgPicture.asset(AppAssets.fullLogoVector, width: 180 * s),
                    ),
                    SizedBox(height: 14 * s),
                    Container(
                      width: (120 - 30 * t) * s,
                      height: 10 * s,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10 * s),
                        color: FigmaColors.ink.withValues(alpha: 0.08 - 0.04 * t),
                      ),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: 28 * s),
            Text(widget.title, style: FigmaStyle.of('Black', 28 * s, FigmaColors.ink)),
            SizedBox(height: 8 * s),
            Text('This screen is not in the Figma file yet.', style: FigmaStyle.of('Regular', 16 * s, FigmaColors.muted)),
          ],
        ),
      ),
    );
  }
}
