import 'dart:math' as math;

import 'package:jet_order_dashboard/app/config/figma/figma_icon.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_images.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scope.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_screen.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_style.dart';
import 'package:material_ui/material_ui.dart';

/// Turns a Figma component instance into a live widget, by its component
/// name and variant props.
class FComponent extends StatelessWidget {
  /// Creates the component.
  const FComponent({required this.node, super.key, this.parent});

  /// The instance.
  final FNode node;

  /// Its parent frame (used for tab groups).
  final FNode? parent;

  @override
  Widget build(BuildContext context) {
    final p = node.props;
    return switch (node.comp) {
      'Button' => FButton(node: node),
      'Input' => FInput(node: node),
      'Dropdown' => FDropdown(node: node),
      'Checkbox' || 'Toggle' => FCheck(node: node),
      'Tab' => FTab(node: node, parent: parent),
      'Table Components' when p['Type'] == 'Header' => FTableHead(node: node),
      'Table Components' => FTableCell(node: node),
      'Pagination' => FPagination(node: node),
      'action bar' => FActionBar(node: node),
      'stepper_point' => FStepper(node: node),
      'Badge' => FBadge(node: node),
      'image_cover' => FImageCover(node: node),
      'More_info' => FMoreInfo(node: node),
      'Upload_box' => FUpload(node: node),
      'Product' => FProduct(node: node),
      'profile_stroke_icon' => const FIcon(name: 'profile_stroke'),
      'account_types' => FAccountCard(node: node),
      'user-info' => FUserInfo(node: node),
      'Form' => FFormBlock(node: node),
      r'produuct\-added' => FAddProduct(node: node),
      _ => FComposite(node: node),
    };
  }
}

/// Shorthand for a scaled text style.
TextStyle fStyle(BuildContext context, double size, {String w = 'Regular', Color color = FigmaColors.ink}) =>
    FigmaStyle.of(w, size * FigmaScope.of(context).scale, color);

// ---------------------------------------------------------------- press

/// Hover lift and press squash used by every tappable thing on the
/// dashboard: the pointer brightens it and lifts it 1 px, a press pushes it
/// to 96% with a spring back.
class FPress extends StatefulWidget {
  /// Creates the press effect.
  const FPress({required this.child, super.key, this.onTap, this.radius = 8, this.lift = true});

  /// Content.
  final Widget child;

  /// Tap.
  final VoidCallback? onTap;

  /// Corner of the hover glow.
  final double radius;

  /// Lifts on hover.
  final bool lift;

  @override
  State<FPress> createState() => _FPressState();
}

class _FPressState extends State<FPress> {
  bool _hover = false;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? 0.96 : 1,
          duration: Duration(milliseconds: _down ? 90 : 420),
          curve: _down ? Curves.easeOut : Curves.elasticOut,
          child: AnimatedSlide(
            offset: Offset(0, _hover && widget.lift && !_down ? -0.025 : 0),
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                widget.child,
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedOpacity(
                      opacity: _hover ? 1 : 0,
                      duration: const Duration(milliseconds: 180),
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(widget.radius)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- button

/// Button: Primary, Secondary, Ghost or outline; text only, icon left,
/// icon right or icon only.
class FButton extends StatelessWidget {
  /// Creates the button.
  const FButton({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final type = node.props['Type'] ?? 'Primary';
    final small = node.props['Size'] == 'small';
    final bg = Color(node.bg ?? (type == 'Primary' ? 0xFFEF227F : 0x00000000));
    final fg = switch (bg.toARGB32()) {
      0xFFEF227F || 0xFF212138 || 0xFF262640 => Colors.white,
      0xFFFFD7E9 => FigmaColors.pink,
      0xFFFEDCDC => const Color(0xFFE02424),
      _ => FigmaColors.ink,
    };
    final words = node.words;
    final icons = node.icons;
    final label = words.isEmpty ? null : words.join(' ');
    final iconSize = (small ? 16 : 20) * s;
    final right = node.props['Icon'] == 'with_right' && (node.tx.isNotEmpty && !node.tx.first.startsWith('@'));
    final kids = <Widget>[
      if (icons.isNotEmpty && !right) FIcon(name: icons.first, color: fg, size: iconSize),
      if (icons.isNotEmpty && label != null && !right) SizedBox(width: 8 * s),
      if (label != null)
        Flexible(
          child: Text(
            label.trim(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: fStyle(context, small ? 12 : 14, w: 'Bold', color: fg),
          ),
        ),
      if (icons.isNotEmpty && right) ...[SizedBox(width: 8 * s), FIcon(name: icons.last, color: fg, size: iconSize)],
    ];
    return FPress(
      radius: (node.radius ?? 8) * s,
      onTap: () =>
          scope.onAction(FAction(label == null ? 'icon' : 'button', label?.trim() ?? (icons.isEmpty ? '' : icons.first), node: node, from: fRectOf(context))),
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: (label == null ? 4 : 12) * s),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular((node.radius ?? 8) * s),
          border: node.border == null ? null : Border.all(color: Color(node.border!)),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: kids),
      ),
    );
  }
}

// ---------------------------------------------------------------- inputs

/// Label shown above a field when the instance is tall enough.
class _Labeled extends StatelessWidget {
  const _Labeled({required this.node, required this.label, required this.child, this.fieldHeight = 48});

  final FNode node;
  final String? label;
  final Widget child;
  final double fieldHeight;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    if (label == null || node.h < fieldHeight + 20) return child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label!.trim(),
          maxLines: 1,
          style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
        ),
        SizedBox(height: 8 * s),
        Expanded(child: child),
      ],
    );
  }
}

/// The field box with a focus glow: the border turns pink and a soft pink
/// halo grows around it.
class FFieldBox extends StatefulWidget {
  /// Creates the box.
  const FFieldBox({required this.child, super.key, this.focus, this.padding});

  /// Content.
  final Widget child;

  /// Focus to follow.
  final FocusNode? focus;

  /// Inner padding.
  final EdgeInsetsGeometry? padding;

  @override
  State<FFieldBox> createState() => _FFieldBoxState();
}

class _FFieldBoxState extends State<FFieldBox> {
  bool _hover = false;

  @override
  void initState() {
    super.initState();
    widget.focus?.addListener(_tick);
  }

  @override
  void dispose() {
    widget.focus?.removeListener(_tick);
    super.dispose();
  }

  void _tick() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final focused = widget.focus?.hasFocus ?? false;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: widget.padding ?? EdgeInsets.symmetric(horizontal: 12 * s),
        decoration: BoxDecoration(
          color: FigmaColors.field,
          borderRadius: BorderRadius.circular(8 * s),
          border: Border.all(color: focused ? FigmaColors.pink : (_hover ? const Color(0xFFBABAC1) : FigmaColors.line), width: focused ? 1.4 : 1),
          boxShadow: [if (focused) BoxShadow(color: FigmaColors.pink.withValues(alpha: 0.14), blurRadius: 10 * s, spreadRadius: 2 * s)],
        ),
        child: widget.child,
      ),
    );
  }
}

/// Input in all its variants: Default, Search, Txt (unit at the end),
/// Price (value and currency picker), Counter, Keywords and rich box.
class FInput extends StatefulWidget {
  /// Creates the input.
  const FInput({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FInput> createState() => _FInputState();
}

class _FInputState extends State<FInput> {
  final _focus = FocusNode();
  late final TextEditingController _ctrl;
  int _count = 1;
  final List<String> _chips = [];

  FNode get n => widget.node;
  String get type => n.props['Type'] ?? 'Default';
  bool get withData => n.props['State'] == 'with data';
  bool get labeled => n.h >= 70;

  @override
  void initState() {
    super.initState();
    final w = n.words;
    var initial = '';
    if (withData) {
      if (type == 'richbox' && w.length > 1) initial = w[1];
      if ((type == 'Txt' || type == 'Price') && w.length > 1) initial = w[1];
      if (type == 'Default') initial = w.length > 1 ? w[1] : '';
    }
    if (n.props['State'] == 'Counter') _count = int.tryParse(w.length > 1 ? w[1] : '1') ?? 1;
    if (type == 'Keywords') _chips.addAll(w.skip(2));
    _ctrl = TextEditingController(text: initial.trim());
  }

  @override
  void dispose() {
    _focus.dispose();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final w = n.words;
    final label = labeled ? (w.isEmpty ? null : w.first) : null;
    final rest = labeled ? w.skip(1).toList() : w;
    final hint = rest.isEmpty ? '' : rest.first.trim();
    final style = fStyle(context, 14, color: FigmaColors.ink);
    final hintStyle = fStyle(context, 14, color: FigmaColors.muted);

    Widget field({int? lines = 1, String? hintText}) => TextField(
      controller: _ctrl,
      focusNode: _focus,
      maxLines: lines,
      style: style,
      cursorColor: FigmaColors.pink,
      cursorWidth: 1.5,
      decoration: InputDecoration.collapsed(hintText: hintText ?? hint, hintStyle: hintStyle),
    );

    if (n.props['State'] == 'Counter') {
      return _Labeled(
        node: n,
        label: label,
        child: FFieldBox(
          padding: EdgeInsets.symmetric(horizontal: 4 * s),
          child: Row(
            children: [
              _stepBtn('minus', () => setState(() => _count = math.max(0, _count - 1))),
              Expanded(
                child: Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    transitionBuilder: (c, a) => SlideTransition(
                      position: Tween(begin: const Offset(0, 0.6), end: Offset.zero).animate(a),
                      child: FadeTransition(opacity: a, child: c),
                    ),
                    child: Text(
                      '$_count',
                      key: ValueKey(_count),
                      style: fStyle(context, 16, w: 'Bold'),
                    ),
                  ),
                ),
              ),
              _stepBtn('plus', () => setState(() => _count++)),
            ],
          ),
        ),
      );
    }

    if (type == 'richbox') {
      return _Labeled(
        node: n,
        label: label,
        child: FFieldBox(focus: _focus, padding: EdgeInsets.all(12 * s), child: field(lines: null)),
      );
    }

    if (type == 'Keywords') {
      return _Labeled(
        node: n,
        label: label,
        fieldHeight: 84,
        child: FFieldBox(
          focus: _focus,
          padding: EdgeInsets.all(10 * s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 22 * s,
                child: TextField(
                  controller: _ctrl,
                  focusNode: _focus,
                  style: style,
                  cursorColor: FigmaColors.pink,
                  onSubmitted: (v) => setState(() {
                    if (v.trim().isNotEmpty) _chips.add(v.trim());
                    _ctrl.clear();
                    _focus.requestFocus();
                  }),
                  decoration: InputDecoration.collapsed(hintText: hint, hintStyle: hintStyle),
                ),
              ),
              SizedBox(height: 8 * s),
              Wrap(
                spacing: 8 * s,
                children: [for (final (i, c) in _chips.indexed) FChip(key: ValueKey('$c$i'), text: c, onClose: () => setState(() => _chips.removeAt(i)))],
              ),
            ],
          ),
        ),
      );
    }

    final icons = n.icons;
    final leading = icons.contains('search_stroke') && !(withData && type == 'Default') ? 'search_stroke' : null;
    final unit = type == 'Txt' && rest.length > 1 ? rest.last : null;
    final price = type == 'Price';
    final trailingIcon = icons.contains('check') ? 'check' : null;
    final colorSwatch = withData && type == 'Default' && hint.startsWith('#') ? hint : null;
    final hintText = withData && price ? '' : (colorSwatch != null ? '' : hint);
    if (colorSwatch != null && _ctrl.text.isEmpty) _ctrl.text = colorSwatch;

    return _Labeled(
      node: n,
      label: label,
      child: FFieldBox(
        focus: _focus,
        padding: EdgeInsets.only(left: 12 * s, right: price || unit != null ? 0 : 12 * s),
        child: Row(
          children: [
            if (leading != null) ...[FIcon(name: leading, size: 18 * s, color: FigmaColors.muted), SizedBox(width: 8 * s)],
            if (colorSwatch != null) ...[
              Container(
                width: 18 * s,
                height: 18 * s,
                decoration: BoxDecoration(
                  color: Color(int.tryParse('FF${colorSwatch.substring(1)}', radix: 16) ?? 0xFF2C2C42),
                  borderRadius: BorderRadius.circular(4 * s),
                  border: Border.all(color: FigmaColors.line),
                ),
              ),
              SizedBox(width: 8 * s),
            ],
            Expanded(child: field(hintText: hintText)),
            if (trailingIcon != null) FIcon(name: trailingIcon, size: 18 * s, color: FigmaColors.green),
            if (unit != null)
              _segment(
                context,
                Text(
                  unit.trim(),
                  style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
                ),
              ),
            if (price)
              _segment(
                context,
                withData
                    ? Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (icons.any((i) => i.contains('flag'))) ...[
                            FIcon(name: icons.firstWhere((i) => i.contains('flag')), size: 18 * s),
                            SizedBox(width: 6 * s),
                          ],
                          Text(
                            rest.length > 2 ? rest[2].trim() : 'JOD',
                            style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
                          ),
                          SizedBox(width: 6 * s),
                          FIcon(name: 'arrow_down', size: 16 * s),
                        ],
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(rest.length > 1 ? rest[1].trim() : '', style: fStyle(context, 14, color: FigmaColors.text)),
                          SizedBox(width: 6 * s),
                          FIcon(name: 'arrow_down', size: 16 * s),
                        ],
                      ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _segment(BuildContext context, Widget child) {
    final s = FigmaScope.of(context).scale;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12 * s),
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: FigmaColors.line)),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }

  Widget _stepBtn(String icon, VoidCallback onTap) {
    final s = FigmaScope.of(context).scale;
    return FPress(
      onTap: onTap,
      child: Container(
        width: 36 * s,
        height: 36 * s,
        decoration: BoxDecoration(color: FigmaColors.zebra, borderRadius: BorderRadius.circular(8 * s)),
        alignment: Alignment.center,
        child: FIcon(name: icon, size: 18 * s, color: FigmaColors.ink),
      ),
    );
  }
}

/// A removable gray chip that pops in.
class FChip extends StatelessWidget {
  /// Creates the chip.
  const FChip({required this.text, super.key, this.onClose, this.image});

  /// Text.
  final String text;

  /// Remove.
  final VoidCallback? onClose;

  /// Optional leading photo.
  final String? image;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.6, end: 1),
      duration: const Duration(milliseconds: 420),
      curve: Curves.elasticOut,
      builder: (context, v, c) => Transform.scale(scale: v, child: c),
      child: Container(
        height: 28 * s,
        margin: EdgeInsets.only(bottom: 4 * s),
        padding: EdgeInsets.symmetric(horizontal: 8 * s),
        decoration: BoxDecoration(color: FigmaColors.gray, borderRadius: BorderRadius.circular(8 * s)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(4 * s),
                child: Image.asset(image!, width: 18 * s, height: 18 * s, fit: BoxFit.cover),
              ),
              SizedBox(width: 6 * s),
            ],
            Text(text.trim(), style: fStyle(context, 13, color: FigmaColors.text)),
            if (onClose != null) ...[
              SizedBox(width: 6 * s),
              GestureDetector(
                onTap: onClose,
                child: FIcon(name: 'close', size: 14 * s, color: FigmaColors.text),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- dropdown

/// Dropdown, single or multi select. A tap opens a menu that unfolds from
/// the field with a soft spring; picking an item writes it back.
class FDropdown extends StatefulWidget {
  /// Creates the dropdown.
  const FDropdown({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FDropdown> createState() => _FDropdownState();
}

class _FDropdownState extends State<FDropdown> {
  final _link = LayerLink();
  OverlayEntry? _entry;
  String? _value;
  final List<String> _chips = [];
  bool _open = false;

  FNode get n => widget.node;
  bool get multi => n.props['Type'] == 'Multiselect';

  List<String> get _options {
    final w = n.words;
    final base = <String>{...w.skip(2).where((e) => e.trim().isNotEmpty && e.trim() != (w.isEmpty ? '' : w.first.trim())).map((e) => e.trim())};
    const extra = ['Amman', 'Irbid', 'Zarqa', 'Aqaba', 'Option 1', 'Option 2'];
    return [...base, ...extra.where((e) => !base.contains(e))].take(6).toList();
  }

  @override
  void initState() {
    super.initState();
    final w = n.words;
    if (multi) {
      _chips.addAll(w.skip(3).map((e) => e.trim()).where((e) => e.isNotEmpty));
    } else if (n.props['Selected'] == 'On' && w.length > 1) {
      _value = w[1].trim();
    }
  }

  @override
  void dispose() {
    _entry?.remove();
    super.dispose();
  }

  void _toggle() {
    if (_open) return _close();
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final box = context.findRenderObject()! as RenderBox;
    final width = box.size.width;
    _entry = OverlayEntry(
      builder: (_) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: _close),
          ),
          CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: Offset(0, box.size.height + 6 * s),
            child: SizedBox(
              width: width,
              child: _Menu(
                scale: s,
                options: _options,
                selected: multi ? _chips.toSet() : {?_value},
                onPick: (o) {
                  setState(() {
                    if (multi) {
                      _chips.contains(o) ? _chips.remove(o) : _chips.add(o);
                    } else {
                      _value = o;
                    }
                  });
                  if (!multi) _close();
                  _entry?.markNeedsBuild();
                },
              ),
            ),
          ),
        ],
      ),
    );
    Overlay.of(context).insert(_entry!);
    setState(() => _open = true);
  }

  void _close() {
    _entry?.remove();
    _entry = null;
    if (mounted) setState(() => _open = false);
  }

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final w = n.words;
    final labeled = n.h >= 70;
    final label = labeled && w.isNotEmpty ? w.first : null;
    final hint = w.length > (labeled ? 1 : 0) ? w[labeled ? 1 : 0].trim() : 'Select';
    final shown = _value;
    final field = CompositedTransformTarget(
      link: _link,
      child: FPress(
        lift: false,
        onTap: _toggle,
        child: FFieldBox(
          padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: multi && _chips.isNotEmpty ? 6 * s : 0),
          child: Row(
            children: [
              Expanded(
                child: multi && _chips.isNotEmpty
                    ? SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final (i, c) in _chips.indexed)
                              Padding(
                                padding: EdgeInsets.only(right: 8 * s),
                                child: FChip(
                                  key: ValueKey(c),
                                  text: c,
                                  image: n.icons.contains('img') ? FigmaImages.logoFor(c) : null,
                                  onClose: () => setState(() => _chips.removeAt(i)),
                                ),
                              ),
                          ],
                        ),
                      )
                    : AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: Align(
                          key: ValueKey(shown),
                          alignment: Alignment.centerLeft,
                          child: Text(
                            shown ?? hint,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: fStyle(context, 14, color: shown == null ? FigmaColors.muted : FigmaColors.ink),
                          ),
                        ),
                      ),
              ),
              AnimatedRotation(
                turns: _open ? 0.5 : 0,
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutBack,
                child: FIcon(name: 'arrow_down', size: 18 * s),
              ),
            ],
          ),
        ),
      ),
    );
    if (label == null) return field;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label.trim(),
          maxLines: 1,
          style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
        ),
        SizedBox(height: 8 * s),
        Expanded(child: field),
      ],
    );
  }
}

class _Menu extends StatelessWidget {
  const _Menu({required this.scale, required this.options, required this.selected, required this.onPick});

  final double scale;
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final s = scale;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 380),
      curve: const Cubic(0.16, 1, 0.3, 1),
      builder: (context, t, c) => Opacity(
        opacity: t.clamp(0, 1),
        child: Transform(
          alignment: Alignment.topCenter,
          transform: Matrix4.identity()
            ..translateByDouble(0, -8 * (1 - t), 0, 1)
            ..scaleByDouble(1, 0.85 + 0.15 * t, 1, 1),
          child: c,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: EdgeInsets.all(6 * s),
          decoration: BoxDecoration(
            color: FigmaColors.field,
            borderRadius: BorderRadius.circular(8 * s),
            border: Border.all(color: FigmaColors.line),
            boxShadow: [BoxShadow(color: const Color(0x1F212138), blurRadius: 24 * s, offset: Offset(0, 8 * s))],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final (i, o) in options.indexed)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: Duration(milliseconds: 260 + i * 45),
                  curve: Curves.easeOutCubic,
                  builder: (context, t, c) => Opacity(
                    opacity: t,
                    child: Transform.translate(offset: Offset(0, 6 * (1 - t)), child: c),
                  ),
                  child: _MenuItem(scale: s, text: o, selected: selected.contains(o), onTap: () => onPick(o)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem extends StatefulWidget {
  const _MenuItem({required this.scale, required this.text, required this.selected, required this.onTap});

  final double scale;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.scale;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 38 * s,
          padding: EdgeInsets.symmetric(horizontal: 10 * s),
          decoration: BoxDecoration(
            color: widget.selected ? FigmaColors.pinkLight : (_hover ? FigmaColors.zebra : Colors.transparent),
            borderRadius: BorderRadius.circular(6 * s),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.text,
                  style: FigmaStyle.of(widget.selected ? 'Bold' : 'Regular', 14 * s, widget.selected ? FigmaColors.pink : FigmaColors.ink),
                ),
              ),
              AnimatedScale(
                scale: widget.selected ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: FIcon(name: 'check', size: 16 * s, color: FigmaColors.pink),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- check

/// Checkbox, radio or toggle with a label and an optional note.
class FCheck extends StatefulWidget {
  /// Creates the control.
  const FCheck({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FCheck> createState() => _FCheckState();
}

class _FCheckState extends State<FCheck> {
  late bool _on;
  late final String _kind;

  @override
  void initState() {
    super.initState();
    final i = widget.node.icons.isEmpty ? 'checkbox_false' : widget.node.icons.first;
    _kind = i.startsWith('toggle') ? 'toggle' : (i.startsWith('radio') ? 'radio' : 'checkbox');
    _on = i.endsWith('true') || i.endsWith('_on');
  }

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final w = widget.node.words;
    final icon = switch (_kind) {
      'toggle' => _on ? 'toggle_on' : 'toggle_off',
      'radio' => _on ? 'radio_true' : 'radio_false',
      _ => _on ? 'checkbox_true' : 'checkbox_false',
    };
    return FPress(
      lift: false,
      onTap: () => setState(() => _on = !_on),
      child: Row(
        crossAxisAlignment: w.length > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: (_kind == 'toggle' ? 36 : 24) * s,
            height: 24 * s,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (c, a) => ScaleTransition(
                scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                child: c,
              ),
              child: FIcon(key: ValueKey(icon), name: icon),
            ),
          ),
          if (w.isNotEmpty) SizedBox(width: 8 * s),
          if (w.isNotEmpty)
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    w.first.trim(),
                    maxLines: 1,
                    style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
                  ),
                  if (w.length > 1) Text(w[1].trim(), maxLines: 1, style: fStyle(context, 12, color: FigmaColors.muted)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- tabs

/// One tab of a group. Tabs that share a parent share the selection, and the
/// pink underline slides out from the middle of the picked tab.
class FTab extends StatelessWidget {
  /// Creates the tab.
  const FTab({required this.node, super.key, this.parent});

  /// The instance.
  final FNode node;

  /// Frame holding the group.
  final FNode? parent;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final siblings = [
      for (final c in parent?.children ?? <FNode>[node])
        if (c.comp == 'Tab') c,
    ]..sort((a, b) => a.x.compareTo(b.x));
    final index = siblings.indexWhere((e) => e.x == node.x && e.y == node.y);
    final key = '${parent?.x.round()}:${node.y.round()}';
    final initial = math.max(0, siblings.indexWhere((e) => e.props['Select'] == 'On'));
    final notifier = scope.tabs.putIfAbsent(key, () => ValueNotifier(initial));
    final label = node.words.join(' ').trim();
    return ValueListenableBuilder<int>(
      valueListenable: notifier,
      builder: (context, sel, _) {
        final on = sel == index;
        return FPress(
          lift: false,
          onTap: () {
            notifier.value = index;
            scope.onAction(FAction('tab', label, node: node, row: index));
          },
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 220),
                    style: fStyle(context, 14, w: on ? 'Bold' : 'Regular', color: on ? FigmaColors.pink : FigmaColors.muted),
                    child: Text(label, maxLines: 1, softWrap: false),
                  ),
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                height: 2 * s,
                width: on ? node.w * s : 0,
                decoration: BoxDecoration(color: FigmaColors.pink, borderRadius: BorderRadius.circular(2 * s)),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------- table

/// Header cell with its sort arrows; a tap flips the arrows.
class FTableHead extends StatefulWidget {
  /// Creates the header cell.
  const FTableHead({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FTableHead> createState() => _FTableHeadState();
}

class _FTableHeadState extends State<FTableHead> {
  bool _desc = false;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final n = widget.node;
    final text = n.words.join(' ').trim();
    return GestureDetector(
      onTap: () => setState(() => _desc = !_desc),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12 * s),
        decoration: BoxDecoration(
          color: n.bg == null ? FigmaColors.head : Color(n.bg!),
          border: Border(bottom: BorderSide(color: Color(n.border ?? 0xFFC8C8CD))),
        ),
        child: Row(
          children: [
            if (text == '#' || text.isEmpty)
              const SizedBox.shrink()
            else
              Flexible(
                child: Text(
                  text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
                ),
              ),
            if (n.icons.contains('arrow_down')) ...[SizedBox(width: 4 * s), FIcon(name: 'arrow_down', size: 14 * s)],
            if (n.icons.contains('two_arrows')) ...[
              SizedBox(width: 6 * s),
              AnimatedRotation(
                turns: _desc ? 0.5 : 0,
                duration: const Duration(milliseconds: 340),
                curve: Curves.easeOutBack,
                child: FIcon(name: 'two_arrows', size: 14 * s),
              ),
            ],
            if (text == '#')
              Text(
                '#',
                style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
              ),
          ],
        ),
      ),
    );
  }
}

/// Table cell. Every cell of a row listens to the hovered row, so the whole
/// row lights up together; rows slide in from the side one after another.
class FTableCell extends StatelessWidget {
  /// Creates the cell.
  const FTableCell({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final style = node.props['Style'] ?? 'txt';
    final text = node.words.join(' ').trim();
    final rowY = node.y;
    Widget content = switch (style) {
      'txt_img' => Row(
        children: [
          ClipOval(
            child: Image.asset(FigmaImages.logoFor(text), width: 32 * s, height: 32 * s, fit: BoxFit.cover),
          ),
          SizedBox(width: 8 * s),
          Flexible(child: _cellText(context, text)),
        ],
      ),
      'txt_icon' => Row(
        children: [
          FIcon(name: node.icons.isEmpty ? 'date' : node.icons.first, size: 16 * s, color: FigmaColors.muted),
          SizedBox(width: 6 * s),
          Flexible(child: _cellText(context, text)),
        ],
      ),
      'State' => Align(
        alignment: Alignment.centerLeft,
        child: FStateBadge(text: text),
      ),
      'toggle' => FCheck(node: node),
      'Ations' => Row(
        children: [
          for (final i in node.icons.isEmpty ? ['more'] : node.icons)
            FPress(
              onTap: () => scope.onAction(FAction('icon', i, node: node, from: fRectOf(context))),
              child: Padding(
                padding: EdgeInsets.all(6 * s),
                child: FIcon(name: i, size: 20 * s),
              ),
            ),
        ],
      ),
      _ => _cellText(context, text),
    };
    content = Padding(
      padding: EdgeInsets.symmetric(horizontal: 12 * s),
      child: Align(alignment: Alignment.centerLeft, child: content),
    );
    final delay = ((rowY - scope.origin.dy) / 6).clamp(0, 520).round();
    return MouseRegion(
      onEnter: (_) => scope.hoverRow.value = rowY,
      onExit: (_) {
        if (scope.hoverRow.value == rowY) scope.hoverRow.value = null;
      },
      child: ValueListenableBuilder<double?>(
        valueListenable: scope.hoverRow,
        builder: (context, hover, child) => AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          decoration: BoxDecoration(
            color: hover == rowY ? const Color(0xFFFFF1F7) : Color(node.bg ?? 0xFFFDFDFD),
            border: const Border(bottom: BorderSide(color: Color(0xFFF0F0F2))),
          ),
          child: child,
        ),
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: Duration(milliseconds: 520 + delay),
          curve: Interval(delay / (520 + delay), 1, curve: Curves.easeOutCubic),
          builder: (context, t, c) => Opacity(
            opacity: t,
            child: Transform.translate(offset: Offset(14 * (1 - t), 0), child: c),
          ),
          child: content,
        ),
      ),
    );
  }

  Widget _cellText(BuildContext context, String t) => Text(
    t,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: fStyle(context, 14, color: FigmaColors.text),
  );
}

/// Colored state pill.
class FStateBadge extends StatelessWidget {
  /// Creates the pill.
  const FStateBadge({required this.text, super.key});

  /// State word.
  final String text;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final (bg, fg) = FigmaColors.state(text);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10 * s, vertical: 4 * s),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8 * s)),
      child: Text(
        text,
        style: fStyle(context, 12, w: 'Bold', color: fg),
      ),
    );
  }
}

/// Badge: state pill, gray chip, or dark label chip with an icon.
class FBadge extends StatelessWidget {
  /// Creates the badge.
  const FBadge({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final bg = Color(node.bg ?? 0xFFEDEDEF);
    final text = node.words.join(' ').trim();
    if (node.props['icon'] == 'no_icon' && node.props['Size'] == 'Small') return Center(child: FStateBadge(text: text));
    final fg = FigmaStyle.on(bg);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10 * s),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular((node.radius ?? 8) * s)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (node.icons.isNotEmpty && node.tx.first.startsWith('@')) ...[FIcon(name: node.icons.first, size: 16 * s, color: fg), SizedBox(width: 6 * s)],
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: fStyle(context, 13, w: 'Bold', color: fg),
            ),
          ),
          if (node.icons.isNotEmpty && !node.tx.first.startsWith('@')) ...[SizedBox(width: 6 * s), FIcon(name: node.icons.last, size: 14 * s, color: fg)],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- misc

/// Page numbers with a pill that glides to the picked page.
class FPagination extends StatefulWidget {
  /// Creates the pager.
  const FPagination({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FPagination> createState() => _FPaginationState();
}

class _FPaginationState extends State<FPagination> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final pages = widget.node.words;
    final cell = 28 * s;
    final gap = 8 * s;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FPress(
          onTap: () => setState(() => _page = math.max(0, _page - 1)),
          child: FIcon(name: 'arrow_line_left2', size: cell),
        ),
        SizedBox(width: gap),
        SizedBox(
          width: pages.length * (cell + gap),
          height: cell,
          child: Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                left: _page * (cell + gap),
                width: cell,
                height: cell,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: FigmaColors.pink, borderRadius: BorderRadius.circular(6 * s)),
                ),
              ),
              Row(
                children: [
                  for (final (i, p) in pages.indexed)
                    Padding(
                      padding: EdgeInsets.only(right: gap),
                      child: GestureDetector(
                        onTap: () => setState(() => _page = i),
                        child: SizedBox(
                          width: cell,
                          height: cell,
                          child: Center(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: fStyle(context, 14, w: 'Bold', color: i == _page ? Colors.white : FigmaColors.text),
                              child: Text(p),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
        FPress(
          onTap: () => setState(() => _page = math.min(pages.length - 1, _page + 1)),
          child: FIcon(name: 'arrow_line_right2', size: cell),
        ),
      ],
    );
  }
}

/// Bottom bar with Cancel and Save.
class FActionBar extends StatelessWidget {
  /// Creates the bar.
  const FActionBar({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final w = node.words;
    Widget btn(String t, bool primary) => FPress(
      onTap: () => scope.onAction(FAction('button', t, node: node, from: fRectOf(context))),
      child: Container(
        width: 160 * s,
        height: 44 * s,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: primary ? FigmaColors.pink : FigmaColors.secondary, borderRadius: BorderRadius.circular(8 * s)),
        child: Text(
          t,
          style: fStyle(context, 14, w: 'Bold', color: primary ? Colors.white : FigmaColors.ink),
        ),
      ),
    );
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24 * s),
      decoration: const BoxDecoration(
        color: FigmaColors.field,
        border: Border(top: BorderSide(color: FigmaColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          for (final (i, t) in w.indexed) ...[if (i > 0) SizedBox(width: 16 * s), btn(t.trim(), i == w.length - 1)],
        ],
      ),
    );
  }
}

/// A step of a horizontal stepper.
class FStepper extends StatelessWidget {
  /// Creates the step.
  const FStepper({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final on = node.props['Selected'] == 'On';
    final w = node.words;
    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: on ? 1 : 0),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutBack,
          builder: (context, t, _) => Container(
            width: 40 * s,
            height: 40 * s,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(FigmaColors.gray, FigmaColors.pink, t),
              boxShadow: [
                if (on)
                  BoxShadow(
                    color: FigmaColors.pink.withValues(alpha: 0.3 * t),
                    blurRadius: 12 * s * t,
                  ),
              ],
            ),
            child: Text(
              w.isEmpty ? '' : w.first,
              style: fStyle(context, 16, w: 'Bold', color: Color.lerp(FigmaColors.text, Colors.white, t)!),
            ),
          ),
        ),
        SizedBox(height: 12 * s),
        Text(
          w.length > 1 ? w[1] : '',
          textAlign: TextAlign.center,
          maxLines: 2,
          style: fStyle(context, 14, w: on ? 'Bold' : 'Regular', color: on ? FigmaColors.ink : FigmaColors.muted),
        ),
      ],
    );
  }
}

/// Product photo with edit (and delete) buttons over it.
class FImageCover extends StatelessWidget {
  /// Creates the cover.
  const FImageCover({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    if (node.props['Property 1'] == 'img_text') {
      return FUpload(node: node);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(8 * s),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(FigmaImages.productFor('${node.x}${node.y}'), fit: BoxFit.cover),
          Positioned(
            right: 8 * s,
            top: 8 * s,
            child: Row(
              children: [
                for (final i in node.icons)
                  Padding(
                    padding: EdgeInsets.only(left: 6 * s),
                    child: FPress(
                      onTap: () => scope.onAction(FAction('icon', i, node: node, from: fRectOf(context))),
                      child: Container(
                        width: 32 * s,
                        height: 32 * s,
                        padding: EdgeInsets.all(7 * s),
                        decoration: BoxDecoration(
                          color: FigmaColors.field,
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: const Color(0x22000000), blurRadius: 6 * s)],
                        ),
                        child: FIcon(name: i),
                      ),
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

/// Blue hint box.
class FMoreInfo extends StatefulWidget {
  /// Creates the hint.
  const FMoreInfo({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FMoreInfo> createState() => _FMoreInfoState();
}

class _FMoreInfoState extends State<FMoreInfo> {
  bool _gone = false;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    return AnimatedOpacity(
      opacity: _gone ? 0 : 1,
      duration: const Duration(milliseconds: 260),
      child: AnimatedScale(
        scale: _gone ? 0.92 : 1,
        duration: const Duration(milliseconds: 260),
        child: Container(
          padding: EdgeInsets.all(10 * s),
          decoration: BoxDecoration(color: Color(widget.node.bg ?? 0xFFADD8EE), borderRadius: BorderRadius.circular(4 * s)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(widget.node.words.join(' '), style: fStyle(context, 12, color: FigmaColors.ink)),
              ),
              if (widget.node.icons.contains('close'))
                GestureDetector(
                  onTap: () => setState(() => _gone = true),
                  child: FIcon(name: 'close', size: 16 * s),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dashed drop zone. It breathes on hover.
class FUpload extends StatefulWidget {
  /// Creates the drop zone.
  const FUpload({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FUpload> createState() => _FUploadState();
}

class _FUploadState extends State<FUpload> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final w = widget.node.words;
    final isFile = w.isNotEmpty && w.first.contains('.');
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        decoration: BoxDecoration(
          color: _hover ? const Color(0xFFFFF6FA) : FigmaColors.field,
          borderRadius: BorderRadius.circular(8 * s),
          border: Border.all(color: _hover ? FigmaColors.pink : FigmaColors.line, width: 1.2),
        ),
        padding: EdgeInsets.all(8 * s),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSlide(
              offset: Offset(0, _hover ? -0.15 : 0),
              duration: const Duration(milliseconds: 360),
              curve: Curves.easeOutBack,
              child: FIcon(
                name: isFile ? 'img_2' : (widget.node.icons.isEmpty ? 'upload' : widget.node.icons.first),
                size: 28 * s,
                color: _hover ? FigmaColors.pink : null,
              ),
            ),
            SizedBox(height: 6 * s),
            for (final (i, t) in w.where((e) => !e.startsWith('#')).indexed)
              Text(
                t.trim(),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: fStyle(context, i == 0 ? 12 : 10, w: i == 0 ? 'Bold' : 'Regular', color: i == 0 ? FigmaColors.ink : FigmaColors.muted),
              ),
          ],
        ),
      ),
    );
  }
}

/// Order line: photo, name, quantity and price.
class FProduct extends StatelessWidget {
  /// Creates the line.
  const FProduct({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final w = node.words;
    return FPress(
      child: Container(
        padding: EdgeInsets.all(12 * s),
        decoration: BoxDecoration(color: Color(node.bg ?? 0xFFF9F9F9), borderRadius: BorderRadius.circular(8 * s)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6 * s),
              child: Image.asset(FigmaImages.productFor(w.isEmpty ? '' : w.first), width: 63 * s, height: 63 * s, fit: BoxFit.cover),
            ),
            SizedBox(width: 12 * s),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    w.isEmpty ? '' : w.first,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: fStyle(context, 14, w: 'Bold'),
                  ),
                  SizedBox(height: 6 * s),
                  Text(w.length > 1 ? w[1] : '', style: fStyle(context, 13, color: FigmaColors.muted)),
                ],
              ),
            ),
            Text(
              w.length > 2 ? w[2] : '',
              style: fStyle(context, 16, w: 'Black', color: FigmaColors.pink),
            ),
          ],
        ),
      ),
    );
  }
}

/// The page title at the top of a page.
class FHeaderBar extends StatelessWidget {
  /// Creates the title.
  const FHeaderBar({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  Widget build(BuildContext context) => OverflowBox(
    maxWidth: double.infinity,
    alignment: Alignment.centerLeft,
    child: Text(node.words.join(' '), maxLines: 1, softWrap: false, style: fStyle(context, 28, w: 'Black')),
  );
}

/// Bigger composed components that the export kept as one block (forms,
/// settings panels, steppers). Their text and icons come in reading order,
/// so this reads them back into live parts: check rows, dropdowns, add
/// buttons, steps, numbers and the Cancel and Save row, laid out in two
/// columns inside a card.
class FComposite extends StatelessWidget {
  /// Creates the block.
  const FComposite({required this.node, super.key});

  /// The instance.
  final FNode node;

  static const _actions = {'cancel', 'save', 'next', 'ok', 'confirm', 'back'};

  FNode _fake(String comp, List<String> tx, double w, double h, [Map<String, String> p = const {}, String? bg]) =>
      FNode({'bg': ?bg, 'r': 8, 'k': 'Inst', 'n': comp, 'x': 0, 'y': 0, 'w': w, 'h': h, 'tx': tx, 'c': comp, 'p': p});

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final t = node.tx.map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    final full = node.w - 32;
    final half = (full - 16) / 2;
    final parts = <(double, double, Widget)>[];
    final steps = <(String, String)>[];
    final buttons = <String>[];
    String? title;
    var close = false;
    bool isWord(int i) => i < t.length && !t[i].startsWith('@');

    void flushSteps() {
      if (steps.isEmpty) return;
      final row = [...steps];
      steps.clear();
      parts.add((
        full,
        64,
        Row(
          children: [
            for (final (i, (n, l)) in row.indexed) ...[
              if (i > 0)
                Expanded(
                  child: Container(
                    height: 2 * s,
                    margin: EdgeInsets.symmetric(horizontal: 8 * s),
                    color: i == 1 ? FigmaColors.pink : FigmaColors.line,
                  ),
                ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 32 * s,
                    height: 32 * s,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: i == 0 ? FigmaColors.pink : FigmaColors.gray),
                    child: Text(
                      n,
                      style: fStyle(context, 14, w: 'Bold', color: i == 0 ? Colors.white : FigmaColors.text),
                    ),
                  ),
                  SizedBox(height: 6 * s),
                  Text(
                    l,
                    style: fStyle(context, 12, w: i == 0 ? 'Bold' : 'Regular', color: i == 0 ? FigmaColors.ink : FigmaColors.muted),
                  ),
                ],
              ),
            ],
          ],
        ),
      ));
    }

    var i = 0;
    while (i < t.length) {
      final w = t[i];
      final l = w.toLowerCase();
      if (RegExp(r'^\d$').hasMatch(w) && isWord(i + 1) && !RegExp(r'^[\d.,]+$').hasMatch(t[i + 1])) {
        steps.add((w, t[i + 1]));
        i += 2;
        continue;
      }
      flushSteps();
      if (w == '@close') {
        close = true;
        i++;
      } else if (w.startsWith('@checkbox') || w.startsWith('@radio') || w.startsWith('@toggle')) {
        final tx = [w];
        var j = i + 1;
        if (isWord(j)) tx.add(t[j++]);
        if (isWord(j) && t[j].length > 28 && t[j][0] == t[j][0].toLowerCase()) tx.add(t[j++]);
        parts.add((half, tx.length > 2 ? 53 : 32, FCheck(node: _fake('Checkbox', tx, half, 32))));
        i = j;
      } else if (isWord(i) && i + 3 < t.length && (t[i + 1] == 'Select' || t[i + 1] == 'Input Value') && t[i + 2] == w) {
        final j = t.indexOf('@arrow_down', i);
        final end = j < 0 || j > i + 12 ? i + 3 : j + 1;
        final tx = t.sublist(i, end).where((e) => !e.startsWith('@') || e == '@arrow_down').toList();
        parts.add((
          half,
          82,
          t[i + 1] == 'Input Value'
              ? FInput(node: _fake('Input', [w, 'Input value'], half, 82, {'State': 'Default', 'Type': 'Default'}))
              : FDropdown(node: _fake('Dropdown', tx, half, 82, {'Type': 'One select'})),
        ));
        i = end;
      } else if (w == '@plus' && isWord(i + 1)) {
        final label = t[i + 1];
        parts.add((
          full,
          36,
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              height: 32 * s,
              child: FButton(node: _fake('Button', ['@plus', label], 160, 32, {'Type': 'Ghost', 'Icon': 'with_left', 'Size': 'small'})),
            ),
          ),
        ));
        i += 2;
      } else if (w == '@delete') {
        i += isWord(i + 1) && t[i + 1] == 'Delete' ? 2 : 1;
      } else if (w.startsWith('@')) {
        i++;
      } else if (_actions.contains(l) && i >= t.length - 3) {
        buttons.add(w);
        i++;
      } else if (title == null) {
        title = w;
        i++;
      } else if (w.length > 40) {
        parts.add((full, 0, Text(w, style: fStyle(context, 13, color: FigmaColors.muted))));
        i++;
      } else if (isWord(i + 1) && RegExp(r'^[\d.,*]+$').hasMatch(t[i + 1])) {
        final unit = isWord(i + 2) && t[i + 2].length <= 4 ? t[i + 2] : null;
        parts.add((
          half,
          56,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(w, style: fStyle(context, 12, color: FigmaColors.muted)),
              SizedBox(height: 4 * s),
              Text(
                '${t[i + 1]}${unit == null ? '' : ' $unit'}',
                style: fStyle(context, 20, w: 'Black', color: FigmaColors.ink),
              ),
            ],
          ),
        ));
        i += unit == null ? 2 : 3;
      } else {
        parts.add((
          half,
          0,
          Text(
            w,
            style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
          ),
        ));
        i++;
      }
    }
    flushSteps();

    return Container(
      padding: EdgeInsets.all(16 * s),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Color(node.bg ?? 0xFFFDFDFD),
        borderRadius: BorderRadius.circular((node.radius ?? 12) * s),
        border: Border.all(color: Color(node.border ?? 0xFFE2E2E5)),
      ),
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title ?? node.name, style: fStyle(context, 18, w: 'Black')),
                ),
                if (close)
                  FPress(
                    onTap: () => scope.onAction(const FAction('icon', 'close')),
                    child: Container(
                      width: 32 * s,
                      height: 32 * s,
                      padding: EdgeInsets.all(7 * s),
                      decoration: BoxDecoration(color: FigmaColors.secondary, borderRadius: BorderRadius.circular(8 * s)),
                      child: const FIcon(name: 'close'),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 16 * s),
            Wrap(
              spacing: 16 * s,
              runSpacing: 14 * s,
              children: [for (final (pw, ph, child) in parts) SizedBox(width: pw * s, height: ph == 0 ? null : ph * s, child: child)],
            ),
            if (buttons.isNotEmpty) ...[
              SizedBox(height: 20 * s),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  for (final (bi, b) in buttons.indexed) ...[
                    if (bi > 0) SizedBox(width: 12 * s),
                    SizedBox(
                      width: 130 * s,
                      height: 44 * s,
                      child: FButton(
                        node: _fake(
                          'Button',
                          [b],
                          130,
                          44,
                          {'Type': bi == buttons.length - 1 ? 'Primary' : 'Secondary'},
                          bi == buttons.length - 1 ? 'FFEF227F' : 'FFE2E2E5',
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Payment account card: provider, coverage, countries, wallet id or card,
/// and what the account is used for. Lifts and glows on hover.
class FAccountCard extends StatefulWidget {
  /// Creates the card.
  const FAccountCard({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FAccountCard> createState() => _FAccountCardState();
}

class _FAccountCardState extends State<FAccountCard> {
  bool _hover = false;
  static const _labels = {'account coverage', 'supported countries', 'wallet id'};
  static const _uses = {'wallet deposit', 'payment method', 'wallet withdraw'};

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final n = widget.node;
    final w = n.words.map((e) => e.trim()).toList();
    final type = n.props['Property 1'] ?? 'Wallet';
    final pairs = <(String, String)>[];
    final card = <String>[];
    final uses = <String>[];
    for (var i = 2; i < w.length; i++) {
      final l = w[i].toLowerCase();
      if (_labels.contains(l) && i + 1 < w.length) {
        pairs.add((w[i], w[++i]));
      } else if (_uses.contains(l)) {
        uses.add(w[i]);
      } else {
        card.add(w[i]);
      }
    }
    final icon = switch (type) {
      'bank_account' => 'bank',
      'credit_card' => 'credit_card',
      _ => 'wallet',
    };
    Widget label(String t) => Text(t, style: fStyle(context, 12, color: FigmaColors.muted));
    Widget value(String t) => Text(
      t,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
    );
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hover ? -3 * s : 0, 0),
        padding: EdgeInsets.all(16 * s),
        decoration: BoxDecoration(
          color: FigmaColors.field,
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: _hover ? FigmaColors.pink.withValues(alpha: 0.5) : FigmaColors.line),
          boxShadow: [if (_hover) BoxShadow(color: FigmaColors.pink.withValues(alpha: 0.12), blurRadius: 20 * s, offset: Offset(0, 8 * s))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40 * s,
                  height: 40 * s,
                  padding: EdgeInsets.all(9 * s),
                  decoration: BoxDecoration(color: FigmaColors.pinkLight, borderRadius: BorderRadius.circular(10 * s)),
                  child: FIcon(name: icon, color: FigmaColors.pink),
                ),
                SizedBox(width: 10 * s),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(w.isEmpty ? '' : w.first, style: fStyle(context, 16, w: 'Black')),
                      if (w.length > 1) Text(w[1], style: fStyle(context, 13, color: FigmaColors.muted)),
                    ],
                  ),
                ),
                FPress(
                  onTap: () => scope.onAction(FAction('icon', 'edit', node: n, from: fRectOf(context))),
                  child: Padding(
                    padding: EdgeInsets.all(4 * s),
                    child: FIcon(name: 'edit', size: 18 * s),
                  ),
                ),
              ],
            ),
            SizedBox(height: 14 * s),
            Wrap(
              spacing: 16 * s,
              runSpacing: 10 * s,
              children: [
                for (final (k, v) in pairs)
                  SizedBox(
                    width: (n.w > 400 ? 130 : 118) * s,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        label(k),
                        SizedBox(height: 2 * s),
                        value(v),
                      ],
                    ),
                  ),
              ],
            ),
            if (card.isNotEmpty) ...[
              SizedBox(height: 12 * s),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 8 * s),
                decoration: BoxDecoration(color: FigmaColors.zebra, borderRadius: BorderRadius.circular(8 * s)),
                child: Row(
                  children: [
                    if (n.icons.contains('visa')) ...[FIcon(name: 'visa', size: 24 * s), SizedBox(width: 8 * s)],
                    value('•••• ${card.first}'),
                    const Spacer(),
                    if (card.length > 1) label(card[1]),
                    if (card.length > 2) ...[SizedBox(width: 10 * s), value(card[2])],
                  ],
                ),
              ),
            ],
            const Spacer(),
            Wrap(
              spacing: 12 * s,
              runSpacing: 6 * s,
              children: [
                for (final u in uses)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      FIcon(name: 'check', size: 14 * s, color: FigmaColors.green),
                      SizedBox(width: 4 * s),
                      Text(u, style: fStyle(context, 12, color: FigmaColors.text)),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty product list of an order: a dashed box with a cart that bobs on
/// hover. A tap opens the product picker.
class FAddProduct extends StatefulWidget {
  /// Creates the box.
  const FAddProduct({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FAddProduct> createState() => _FAddProductState();
}

class _FAddProductState extends State<FAddProduct> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final w = widget.node.words;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: () => scope.onAction(FAction('button', 'Add products', node: widget.node, from: fRectOf(context))),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          decoration: BoxDecoration(
            color: _hover ? const Color(0xFFFFF6FA) : FigmaColors.field,
            borderRadius: BorderRadius.circular(8 * s),
            border: Border.all(color: _hover ? FigmaColors.pink : FigmaColors.line),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSlide(
                offset: Offset(_hover ? 0.08 : 0, _hover ? -0.08 : 0),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                child: FIcon(name: 'add_to_cart', size: 56 * s, color: _hover ? FigmaColors.pink : FigmaColors.muted),
              ),
              SizedBox(height: 14 * s),
              Text(w.isEmpty ? '' : w.first, style: fStyle(context, 18, w: 'Black')),
              SizedBox(height: 4 * s),
              Text(w.length > 1 ? w[1] : '', style: fStyle(context, 14, color: FigmaColors.muted)),
            ],
          ),
        ),
      ),
    );
  }
}

FNode _fakeNode(String comp, List<String> tx, double w, double h, [Map<String, String> p = const {}, String? bg]) =>
    FNode({'k': 'Inst', 'n': comp, 'x': 0, 'y': 0, 'w': w, 'h': h, 'tx': tx, 'c': comp, 'p': p, 'bg': ?bg, 'r': 8});

/// Client details panel: tabs, store filter, order counters and the
/// client's last orders.
class FUserInfo extends StatefulWidget {
  /// Creates the panel.
  const FUserInfo({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FUserInfo> createState() => _FUserInfoState();
}

class _FUserInfoState extends State<FUserInfo> {
  int _tab = 2;

  @override
  Widget build(BuildContext context) {
    final scope = FigmaScope.of(context);
    final s = scope.scale;
    final t = widget.node.tx.map((e) => e.trim()).toList();
    final tabs = t.take(5).toList();
    final stats = <(String, String, String)>[];
    for (var i = 0; i + 2 < t.length; i++) {
      if (t[i].startsWith('@') && t[i] != '@arrow_down' && t[i] != '@two_arrows' && t[i] != '@more' && RegExp(r'^[\d,]+$').hasMatch(t[i + 1])) {
        stats.add((t[i].substring(1), t[i + 1], t[i + 2]));
      }
    }
    final cols = <(String, List<String>)>[];
    final tableStart = t.indexOf('Reference number');
    if (tableStart >= 0) {
      var i = tableStart;
      while (i < t.length) {
        final name = t[i];
        if (i + 1 < t.length && t[i + 1] == '@two_arrows') {
          final vals = <String>[];
          var j = i + 2;
          while (j < t.length && vals.length < 3 && !(j + 1 < t.length && t[j + 1] == '@two_arrows')) {
            vals.add(t[j]);
            j++;
          }
          cols.add((name, vals));
          i = j;
        } else {
          i++;
        }
      }
    }
    final width = (widget.node.w - 35) / math.max(cols.length, 1);
    return Padding(
      // The page title sits over the top of this component in the design.
      padding: EdgeInsets.only(top: 54 * s),
      child: Container(
        padding: EdgeInsets.all(16 * s),
        decoration: BoxDecoration(
          color: FigmaColors.field,
          borderRadius: BorderRadius.circular(12 * s),
          border: Border.all(color: FigmaColors.line),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final (i, tab) in tabs.indexed)
                          Padding(
                            padding: EdgeInsets.only(right: 24 * s),
                            child: GestureDetector(
                              onTap: () => setState(() => _tab = i),
                              child: MouseRegion(
                                cursor: SystemMouseCursors.click,
                                child: Column(
                                  children: [
                                    AnimatedDefaultTextStyle(
                                      duration: const Duration(milliseconds: 200),
                                      style: fStyle(context, 14, w: i == _tab ? 'Bold' : 'Regular', color: i == _tab ? FigmaColors.pink : FigmaColors.muted),
                                      child: Text(tab),
                                    ),
                                    SizedBox(height: 6 * s),
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 380),
                                      curve: Curves.easeOutBack,
                                      height: 2 * s,
                                      width: i == _tab ? tab.length * 7.5 * s : 0,
                                      color: FigmaColors.pink,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 220 * s,
                  height: 40 * s,
                  child: FDropdown(
                    node: _fakeNode('Dropdown', const ['JetOrder', 'Select', '@arrow_down'], 220, 40, const {'Type': 'One select', 'Selected': 'On'}),
                  ),
                ),
              ],
            ),
            SizedBox(height: 18 * s),
            Row(
              children: [
                for (final (i, (icon, value, label)) in stats.indexed) ...[
                  if (i > 0) SizedBox(width: 16 * s),
                  Expanded(
                    child: FPress(
                      child: Container(
                        padding: EdgeInsets.all(14 * s),
                        decoration: BoxDecoration(color: FigmaColors.zebra, borderRadius: BorderRadius.circular(10 * s)),
                        child: Row(
                          children: [
                            FIcon(name: icon, size: 36 * s),
                            SizedBox(width: 12 * s),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                FCountText(
                                  text: value,
                                  style: fStyle(context, 22, w: 'Black'),
                                  align: TextAlign.left,
                                ),
                                Text(label, style: fStyle(context, 13, color: FigmaColors.muted)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            SizedBox(height: 18 * s),
            Row(
              children: [
                for (final (name, _) in cols)
                  SizedBox(
                    width: width * s,
                    height: 48 * s,
                    child: FTableHead(node: _fakeNode('Table Components', [name, '@two_arrows'], width, 48, const {'Type': 'Header'})),
                  ),
              ],
            ),
            for (var r = 0; r < 3; r++)
              Row(
                children: [
                  for (final (name, vals) in cols)
                    SizedBox(
                      width: width * s,
                      height: 56 * s,
                      child: FTableCell(
                        node: FNode({
                          'k': 'Inst',
                          'n': 'cell',
                          'x': 0,
                          'y': 10000 + r * 60.0,
                          'w': width,
                          'h': 56,
                          'c': 'Table Components',
                          'tx': [if (r < vals.length) vals[r]],
                          'p': {'Type': 'Row', 'Style': name == 'Actions' ? 'Ations' : (name == 'Status' ? 'State' : 'txt')},
                          if (r.isOdd) 'bg': 'FFF9F9F9',
                        }),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// One ordering form of a product: title, style, languages and its options
/// with prices. Options can be added and removed; each one slides in.
class FFormBlock extends StatefulWidget {
  /// Creates the form block.
  const FFormBlock({required this.node, super.key});

  /// The instance.
  final FNode node;

  @override
  State<FFormBlock> createState() => _FFormBlockState();
}

class _FFormBlockState extends State<FFormBlock> {
  late final List<int> _options = [0, 1];
  int _picked = 0;

  @override
  Widget build(BuildContext context) {
    final s = FigmaScope.of(context).scale;
    final t = widget.node.words.map((e) => e.trim()).toList();
    final name = t.firstWhere((e) => e.startsWith('Form '), orElse: () => 'Form');
    final multi = widget.node.props['Style'] == 'multiselect';
    final w = widget.node.w - 35;
    final left = w * 0.42;
    final right = w - left - 24;
    return Container(
      padding: EdgeInsets.all(16 * s),
      decoration: BoxDecoration(
        color: FigmaColors.field,
        borderRadius: BorderRadius.circular(12 * s),
        border: Border.all(color: FigmaColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              FIcon(name: 'drag_section', size: 20 * s),
              SizedBox(width: 8 * s),
              Text(name, style: fStyle(context, 18, w: 'Black')),
              const Spacer(),
              FIcon(name: 'delete', size: 18 * s, color: const Color(0xFFE02424)),
              SizedBox(width: 4 * s),
              Text(
                'Delete',
                style: fStyle(context, 13, w: 'Bold', color: const Color(0xFFE02424)),
              ),
            ],
          ),
          SizedBox(height: 16 * s),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: left * s,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        for (final (f, l) in const [('jordan_flag', 'Arabic*'), ('english_flag', 'English')])
                          SizedBox(
                            width: 110 * s,
                            height: 36 * s,
                            child: FButton(node: _fakeNode('Button', ['@$f', l], 110, 36, const {'Type': 'Ghost', 'Icon': 'with_left'}, '00FBFBFB')),
                          ),
                      ],
                    ),
                    SizedBox(
                      height: 82 * s,
                      child: FInput(node: _fakeNode('Input', const ['Form title', 'Form title'], left, 82, const {'State': 'Default', 'Type': 'Default'})),
                    ),
                    SizedBox(height: 12 * s),
                    SizedBox(
                      height: 82 * s,
                      child: FDropdown(
                        node: _fakeNode(
                          'Dropdown',
                          ['Form style', multi ? 'Multi select' : 'Single select', 'Single select', 'Multi select', '@arrow_down'],
                          left,
                          82,
                          const {'Type': 'One select', 'Selected': 'On'},
                        ),
                      ),
                    ),
                    SizedBox(height: 12 * s),
                    SizedBox(
                      height: 32 * s,
                      child: FCheck(node: _fakeNode('Toggle', const ['@toggle_off', 'Required field'], left, 32)),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 24 * s),
              SizedBox(
                width: right * s,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Control options',
                      style: fStyle(context, 14, w: 'Bold', color: FigmaColors.text),
                    ),
                    SizedBox(height: 10 * s),
                    for (final (i, id) in _options.indexed)
                      TweenAnimationBuilder<double>(
                        key: ValueKey(id),
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 420),
                        curve: const Cubic(0.16, 1, 0.3, 1),
                        builder: (context, v, c) => Opacity(
                          opacity: v,
                          child: Transform.translate(offset: Offset(0, 10 * (1 - v)), child: c),
                        ),
                        child: Padding(
                          padding: EdgeInsets.only(bottom: 10 * s),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => setState(() => _picked = id),
                                child: FIcon(
                                  name: multi ? (_picked == id ? 'checkbox_true' : 'checkbox_false') : (_picked == id ? 'radio_true' : 'radio_false'),
                                  size: 22 * s,
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                flex: 3,
                                child: SizedBox(
                                  height: 44 * s,
                                  child: FInput(node: _fakeNode('Input', ['Option title ${i + 1}'], 200, 44, const {'State': 'Default', 'Type': 'Default'})),
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                flex: 2,
                                child: SizedBox(
                                  height: 44 * s,
                                  child: FInput(node: _fakeNode('Input', const ['0.0', 'JOD'], 120, 44, const {'State': 'Default', 'Type': 'Txt'})),
                                ),
                              ),
                              FPress(
                                onTap: () => setState(() => _options.remove(id)),
                                child: Padding(
                                  padding: EdgeInsets.all(8 * s),
                                  child: FIcon(name: 'delete', size: 18 * s),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    SizedBox(
                      height: 32 * s,
                      child: FButton(
                        node: _fakeNode('Button', const ['@plus', 'Add option'], 140, 32, const {'Type': 'Ghost', 'Icon': 'with_left', 'Size': 'small'}),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Counts a number up from zero, keeping its separators and unit.
class FCountText extends StatelessWidget {
  /// Creates the counter.
  const FCountText({required this.text, required this.style, required this.align, super.key});

  /// Final text like `8,417` or `87.4%`.
  final String text;

  /// Style.
  final TextStyle style;

  /// Alignment.
  final TextAlign align;

  @override
  Widget build(BuildContext context) {
    final m = RegExp(r'^([\d,]+)(\.(\d+))?(.*)$').firstMatch(text.trim());
    if (m == null) return Text(text, style: style, textAlign: align);
    final whole = int.parse(m.group(1)!.replaceAll(',', ''));
    final decimals = m.group(3)?.length ?? 0;
    final value = double.parse('$whole${decimals > 0 ? '.${m.group(3)}' : ''}');
    final grouped = m.group(1)!.contains(',');
    final tail = m.group(4) ?? '';
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value),
      duration: const Duration(milliseconds: 1300),
      curve: const Cubic(0.16, 1, 0.3, 1),
      builder: (context, v, _) {
        var s = v.toStringAsFixed(decimals);
        if (grouped) {
          final parts = s.split('.');
          final b = StringBuffer();
          final digits = parts[0];
          for (var i = 0; i < digits.length; i++) {
            if (i > 0 && (digits.length - i) % 3 == 0) b.write(',');
            b.write(digits[i]);
          }
          s = parts.length > 1 ? '$b.${parts[1]}' : b.toString();
        }
        return Text('$s$tail', style: style, textAlign: align, maxLines: 1);
      },
    );
  }
}
