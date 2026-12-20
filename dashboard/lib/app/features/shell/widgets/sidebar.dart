import 'package:jet_order_dashboard/app/config/figma/figma_icon.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:jet_order_dashboard/app/features/shell/widgets/sidebar_items.dart';
import 'package:material_ui/material_ui.dart';

/// The dashboard sidebar. Groups unfold with a spring, the active link
/// carries a pink pill, and the whole bar folds to an icon rail.
class DashSidebar extends StatefulWidget {
  /// Creates the sidebar.
  const DashSidebar({required this.location, required this.scale, required this.collapsed, required this.onGo, super.key});

  /// Current route.
  final String location;

  /// Design to logical pixels.
  final double scale;

  /// Folded to icons.
  final bool collapsed;

  /// Navigate.
  final ValueChanged<String> onGo;

  @override
  State<DashSidebar> createState() => _DashSidebarState();
}

class _DashSidebarState extends State<DashSidebar> {
  final Set<String> _open = {};

  String get _active => sidebarPathFor(widget.location);

  @override
  void initState() {
    super.initState();
    _openActive();
  }

  @override
  void didUpdateWidget(DashSidebar old) {
    super.didUpdateWidget(old);
    if (old.location != widget.location) _openActive();
  }

  void _openActive() {
    for (final sec in kSidebar) {
      for (final it in sec.items) {
        if (it.children.any((c) => c.path == _active)) _open.add(it.label);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final sections = <Widget>[];
    for (final (si, sec) in kSidebar.indexed) {
      sections.add(
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          child: widget.collapsed
              ? SizedBox(
                  height: si == 0 ? 8 * s : 16 * s,
                  child: si == 0
                      ? null
                      : Center(
                          child: Container(
                            height: 1,
                            margin: EdgeInsets.symmetric(horizontal: 18 * s),
                            color: FigmaColors.line,
                          ),
                        ),
                )
              : Padding(
                  padding: EdgeInsets.fromLTRB(20 * s, (si == 0 ? 12 : 20) * s, 12 * s, 8 * s),
                  child: Text(sec.title.toUpperCase(), maxLines: 1, style: FigmaStyle.of('Bold', 11 * s, FigmaColors.muted).copyWith(letterSpacing: 0.8)),
                ),
        ),
      );
      for (final it in sec.items) {
        final open = _open.contains(it.label);
        final childActive = it.children.any((c) => c.path == _active);
        sections.add(
          _Link(
            item: it,
            scale: s,
            collapsed: widget.collapsed,
            active: it.path == _active || (widget.collapsed && childActive),
            group: it.children.isNotEmpty,
            open: open,
            onTap: () {
              if (it.children.isEmpty) return widget.onGo(it.path);
              if (widget.collapsed) return widget.onGo(it.children.first.path);
              setState(() => open ? _open.remove(it.label) : _open.add(it.label));
            },
          ),
        );
        if (it.children.isNotEmpty) {
          sections.add(
            AnimatedSize(
              duration: const Duration(milliseconds: 380),
              curve: const Cubic(0.16, 1, 0.3, 1),
              alignment: Alignment.topCenter,
              child: open && !widget.collapsed
                  ? Column(
                      children: [
                        for (final (ci, c) in it.children.indexed)
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: 1),
                            duration: Duration(milliseconds: 280 + ci * 50),
                            curve: Curves.easeOutCubic,
                            builder: (context, t, w) => Opacity(
                              opacity: t,
                              child: Transform.translate(offset: Offset(-10 * (1 - t), 0), child: w),
                            ),
                            child: _Link(item: c, scale: s, collapsed: false, active: c.path == _active, indent: true, onTap: () => widget.onGo(c.path)),
                          ),
                      ],
                    )
                  : const SizedBox(width: double.infinity),
            ),
          );
        }
      }
    }
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: FigmaColors.field,
        border: Border(right: BorderSide(color: FigmaColors.line)),
      ),
      child: ListView(
        padding: EdgeInsets.only(bottom: 24 * s),
        children: sections,
      ),
    );
  }
}

class _Link extends StatefulWidget {
  const _Link({
    required this.item,
    required this.scale,
    required this.collapsed,
    required this.active,
    required this.onTap,
    this.group = false,
    this.open = false,
    this.indent = false,
  });

  final SideItem item;
  final double scale;
  final bool collapsed;
  final bool active;
  final bool group;
  final bool open;
  final bool indent;
  final VoidCallback onTap;

  @override
  State<_Link> createState() => _LinkState();
}

class _LinkState extends State<_Link> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    final on = widget.active;
    final color = on ? FigmaColors.pink : (_hover ? FigmaColors.ink : FigmaColors.text);
    final row = AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
      height: (widget.indent ? 36 : 40) * s,
      margin: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 1 * s),
      padding: EdgeInsets.only(left: (widget.indent ? 38 : 12) * s, right: 10 * s),
      decoration: BoxDecoration(
        color: on ? FigmaColors.pinkLight : (_hover ? FigmaColors.zebra : Colors.transparent),
        borderRadius: BorderRadius.circular(8 * s),
      ),
      child: Row(
        children: [
          AnimatedSlide(
            offset: Offset(_hover && !on ? 0.12 : 0, 0),
            duration: const Duration(milliseconds: 220),
            child: widget.indent
                ? AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    width: (on ? 8 : 5) * s,
                    height: (on ? 8 : 5) * s,
                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  )
                : FIcon(name: widget.item.icon, size: 20 * s, color: color),
          ),
          if (!widget.collapsed) ...[
            SizedBox(width: 10 * s),
            Expanded(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: FigmaStyle.of(on ? 'Bold' : 'Medium', (widget.indent ? 13 : 14) * s, color),
                child: Text(widget.item.label, maxLines: 1, overflow: TextOverflow.fade, softWrap: false),
              ),
            ),
            if (widget.group)
              AnimatedRotation(
                turns: widget.open ? 0.5 : 0,
                duration: const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                child: FIcon(name: 'arrow_down', size: 16 * s),
              ),
          ],
        ],
      ),
    );
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: widget.collapsed ? Tooltip(message: widget.item.label, waitDuration: const Duration(milliseconds: 300), child: row) : row,
      ),
    );
  }
}
