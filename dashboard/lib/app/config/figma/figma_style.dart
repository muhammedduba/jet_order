import 'package:jet_order_dashboard/app/config/constants/app_assets.dart';
import 'package:material_ui/material_ui.dart';

/// Turns the exported text styles into Flutter styles. Figma used the paid
/// Symbio (headings, "Black") and DIN Next (body); the app ships Cairo and
/// Tajawal instead.
abstract final class FigmaStyle {
  /// Style for weight word [w] (Black, Bold, Regular...), [size] and [color].
  static TextStyle of(String? w, double size, Color color, {double? height}) {
    final weight = switch (w) {
      'Black' || 'Heavy' || 'ExtraBold' => FontWeight.w900,
      'Bold' || 'SemiBold' => FontWeight.w700,
      'Medium' => FontWeight.w500,
      _ => FontWeight.w400,
    };
    final heading = w == 'Black';
    return TextStyle(
      fontFamily: heading ? AppAssets.headingFontFamily : AppAssets.bodyFontFamily,
      fontWeight: weight,
      fontSize: size,
      height: height ?? 1.2,
      color: color,
      letterSpacing: 0,
    );
  }

  /// A readable text color on [bg].
  static Color on(Color bg) => bg.computeLuminance() > 0.55 ? const Color(0xFF212138) : const Color(0xFFFFFFFF);
}

/// Colors that the exported components use when a node has none.
abstract final class FigmaColors {
  static const Color ink = Color(0xFF212138);
  static const Color text = Color(0xFF39394E);
  static const Color muted = Color(0xFF878794);
  static const Color line = Color(0xFFE2E2E5);
  static const Color field = Color(0xFFFDFDFD);
  static const Color zebra = Color(0xFFF9F9F9);
  static const Color head = Color(0xFFF3F3F5);
  static const Color pink = Color(0xFFEF227F);
  static const Color pinkLight = Color(0xFFFFD7E9);
  static const Color orange = Color(0xFFFF6700);
  static const Color green = Color(0xFF51CC23);
  static const Color blue = Color(0xFF38A1D6);
  static const Color info = Color(0xFFADD8EE);
  static const Color gray = Color(0xFFEDEDEF);
  static const Color secondary = Color(0xFFE2E2E5);

  /// Badge colors by state word.
  static (Color, Color) state(String s) => switch (s.toLowerCase().trim()) {
    'pending' => (const Color(0xFFFDF6A4), const Color(0xFF8A7A00)),
    'processing' || 'preparing' => (const Color(0xFFFFF0E6), orange),
    'refunded' => (pinkLight, pink),
    'expired' || 'rejected' || 'failed' || 'inactive' => (const Color(0xFFFEDCDC), const Color(0xFFE02424)),
    'completed' || 'delivered' => (const Color(0xFFDCF4FF), blue),
    'active' || 'success' || 'paid' || 'new' => (const Color(0xFFD7FAC8), const Color(0xFF3D9618)),
    _ => (gray, text),
  };
}
