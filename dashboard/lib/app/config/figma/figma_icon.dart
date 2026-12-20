import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// An icon exported from the Figma file (`assets/icons/<name>.svg`).
///
/// ```dart
/// const FIcon(name: 'plus', color: Colors.white)
/// ```
class FIcon extends StatelessWidget {
  /// Creates the icon.
  const FIcon({required this.name, super.key, this.color, this.size});

  /// File name without extension.
  final String name;

  /// Tint, ignored for colored icons such as flags.
  final Color? color;

  /// Square size, otherwise fills the parent.
  final double? size;

  static const _keep = ['flag', 'visa', 'master', 'img', 'toggle', 'checkbox', 'radio', 'logo', 'order', 'cash', 'wallet', 'zain'];

  @override
  Widget build(BuildContext context) {
    final tint = color == null || _keep.any(name.contains) ? null : ColorFilter.mode(color!, BlendMode.srcIn);
    return SvgPicture.asset('assets/icons/$name.svg', width: size, height: size, fit: BoxFit.contain, colorFilter: tint);
  }
}
