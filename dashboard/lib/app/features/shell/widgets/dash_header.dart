import 'package:flutter_svg/flutter_svg.dart';
import 'package:jet_order_dashboard/app/config/constants/app_assets.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_icon.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:material_ui/material_ui.dart';

/// Top bar: brand stripe, logo, fold button, search, bell and profile.
class DashHeader extends StatelessWidget {
  /// Creates the bar.
  const DashHeader({required this.scale, required this.onFold, required this.folded, super.key});

  /// Design to logical pixels.
  final double scale;

  /// Folds the sidebar.
  final VoidCallback onFold;

  /// Sidebar is folded.
  final bool folded;

  @override
  Widget build(BuildContext context) {
    final s = scale;
    return Container(
      height: 72 * s,
      decoration: const BoxDecoration(
        color: FigmaColors.field,
        border: Border(bottom: BorderSide(color: FigmaColors.line)),
      ),
      child: Column(
        children: [
          SvgPicture.asset(AppAssets.brandBarVector, height: 5 * s, width: double.infinity, fit: BoxFit.fill),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20 * s),
              child: Row(
                children: [
                  _Round(
                    scale: s,
                    onTap: onFold,
                    child: AnimatedRotation(
                      turns: folded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 420),
                      curve: Curves.easeOutBack,
                      child: FIcon(name: 'menu', size: 20 * s, color: FigmaColors.ink),
                    ),
                  ),
                  SizedBox(width: 14 * s),
                  SvgPicture.asset(AppAssets.headerLogoVector, height: 34 * s),
                  const Spacer(),
                  _Search(scale: s),
                  SizedBox(width: 16 * s),
                  _Round(
                    scale: s,
                    onTap: () {},
                    child: _Bell(scale: s),
                  ),
                  SizedBox(width: 12 * s),
                  Container(
                    width: 40 * s,
                    height: 40 * s,
                    decoration: BoxDecoration(color: FigmaColors.pinkLight, borderRadius: BorderRadius.circular(20 * s)),
                    alignment: Alignment.center,
                    child: Text('JO', style: FigmaStyle.of('Black', 14 * s, FigmaColors.pink)),
                  ),
                  SizedBox(width: 10 * s),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('JetOrder Admin', style: FigmaStyle.of('Bold', 14 * s, FigmaColors.ink)),
                      Text('Market owner', style: FigmaStyle.of('Regular', 12 * s, FigmaColors.muted)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Round extends StatefulWidget {
  const _Round({required this.scale, required this.onTap, required this.child});

  final double scale;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_Round> createState() => _RoundState();
}

class _RoundState extends State<_Round> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 40 * widget.scale,
        height: 40 * widget.scale,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: _hover ? FigmaColors.gray : FigmaColors.zebra, borderRadius: BorderRadius.circular(10 * widget.scale)),
        child: widget.child,
      ),
    ),
  );
}

/// Bell that swings every few seconds, with a pulsing dot.
class _Bell extends StatefulWidget {
  const _Bell({required this.scale});

  final double scale;

  @override
  State<_Bell> createState() => _BellState();
}

class _BellState extends State<_Bell> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 4200))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        final swing = t < 0.18 ? 0.18 * (1 - t / 0.18) * (t * 70).remainder(2) * (((t * 70).floor().isEven) ? 1 : -1) : 0.0;
        final pulse = (t * 2).remainder(1);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Transform.rotate(
              alignment: Alignment.topCenter,
              angle: swing,
              child: FIcon(name: 'notification_on', size: 20 * s, color: FigmaColors.ink),
            ),
            Positioned(
              right: -1 * s,
              top: -1 * s,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 8 * s + 8 * s * pulse,
                    height: 8 * s + 8 * s * pulse,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: FigmaColors.pink.withValues(alpha: 0.35 * (1 - pulse)),
                    ),
                  ),
                  Container(
                    width: 8 * s,
                    height: 8 * s,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: FigmaColors.pink),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Header search whose hint changes every few seconds.
class _Search extends StatefulWidget {
  const _Search({required this.scale});

  final double scale;

  @override
  State<_Search> createState() => _SearchState();
}

class _SearchState extends State<_Search> {
  static const _hints = ['Search orders', 'Search products', 'Search clients', 'Search stores'];
  final _focus = FocusNode();
  int _i = 0;
  bool _alive = true;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
    _loop();
  }

  Future<void> _loop() async {
    while (_alive) {
      await Future<void>.delayed(const Duration(milliseconds: 2800));
      if (!_alive || !mounted) return;
      setState(() => _i = (_i + 1) % _hints.length);
    }
  }

  @override
  void dispose() {
    _alive = false;
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final focused = _focus.hasFocus;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 380),
      curve: const Cubic(0.16, 1, 0.3, 1),
      width: (focused ? 380 : 300) * s,
      height: 40 * s,
      padding: EdgeInsets.symmetric(horizontal: 12 * s),
      decoration: BoxDecoration(
        color: FigmaColors.zebra,
        borderRadius: BorderRadius.circular(10 * s),
        border: Border.all(color: focused ? FigmaColors.pink : FigmaColors.line),
      ),
      child: Row(
        children: [
          FIcon(name: 'search_stroke', size: 18 * s, color: FigmaColors.muted),
          SizedBox(width: 8 * s),
          Expanded(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 420),
                  transitionBuilder: (c, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(
                      position: Tween(begin: const Offset(0, 0.5), end: Offset.zero).animate(a),
                      child: c,
                    ),
                  ),
                  child: Text(_hints[_i], key: ValueKey(_i), style: FigmaStyle.of('Regular', 14 * s, FigmaColors.muted)),
                ),
                Opacity(
                  opacity: 0.999,
                  child: TextField(
                    focusNode: _focus,
                    cursorColor: FigmaColors.pink,
                    style: FigmaStyle.of('Regular', 14 * s, FigmaColors.ink),
                    decoration: const InputDecoration.collapsed(hintText: ''),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
