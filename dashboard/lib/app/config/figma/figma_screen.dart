import 'dart:convert';

import 'package:flutter/services.dart';

/// A node of a screen exported from Figma (see `assets/screens`).
class FNode {
  FNode(Map<String, dynamic> j)
    : kind = j['k'] as String? ?? 'Fram',
      name = j['n'] as String? ?? '',
      x = (j['x'] as num).toDouble(),
      y = (j['y'] as num).toDouble(),
      w = (j['w'] as num).toDouble(),
      h = (j['h'] as num).toDouble(),
      bg = _color(j['bg']),
      border = _color(j['bd']),
      borderWidth = (j['bw'] as num?)?.toDouble() ?? 1,
      dashed = j['dash'] == 1,
      bottomOnly = j['bmix'] == 1,
      radius = j['r'] is List ? null : (j['r'] as num?)?.toDouble(),
      radii = j['r'] is List ? [for (final v in j['r'] as List) (v as num).toDouble()] : null,
      opacity = (j['op'] as num?)?.toDouble() ?? 1,
      shadow = j['sh'] as List?,
      text = (j['text'] as String?)?.replaceAll(r'\n', '\n'),
      style = (j['st'] as Map?)?.cast<String, dynamic>(),
      comp = j['c'] as String?,
      props = (j['p'] as Map?)?.cast<String, String>() ?? const {},
      tx = [for (final t in (j['tx'] as List? ?? const [])) (t as String).replaceAll(r'\n', '\n')],
      image = j['img'] as String?,
      overlay = _color(j['ov']),
      vector = j['vec'] == 1,
      icon = j['icon'] as String?,
      rotated = j['rot'] == 180,
      children = [for (final c in (j['ch'] as List? ?? const [])) FNode(c as Map<String, dynamic>)];

  final String kind;
  final String name;
  final double x;
  final double y;
  final double w;
  final double h;
  final int? bg;
  final int? border;
  final double borderWidth;
  final bool dashed;
  final bool bottomOnly;
  final double? radius;
  final List<double>? radii;
  final double opacity;
  final List<dynamic>? shadow;
  final String? text;
  final Map<String, dynamic>? style;
  final String? comp;
  final Map<String, String> props;
  final List<String> tx;
  final String? image;
  final int? overlay;
  final bool vector;
  final String? icon;
  final bool rotated;
  final List<FNode> children;

  /// Plain words of the instance (icons removed).
  List<String> get words => [
    for (final t in tx)
      if (!t.startsWith('@')) t,
  ];

  /// Icons of the instance in order.
  List<String> get icons => [
    for (final t in tx)
      if (t.startsWith('@')) t.substring(1),
  ];

  static int? _color(Object? v) => v == null ? null : int.parse(v as String, radix: 16);
}

/// One exported screen: a page (with sidebar) or a modal.
class FScreen {
  FScreen(Map<String, dynamic> j)
    : id = j['id'] as String,
      name = j['name'] as String,
      slug = j['slug'] as String,
      title = j['title'] as String,
      isPage = j['page'] as bool,
      bbox = [for (final v in j['bbox'] as List) (v as num).toDouble()],
      bg = j['bg'] == null ? null : int.parse(j['bg'] as String, radix: 16),
      nodes = [for (final n in j['nodes'] as List) FNode(n as Map<String, dynamic>)];

  final String id;
  final String name;
  final String slug;
  final String title;
  final bool isPage;
  final List<double> bbox;
  final int? bg;
  final List<FNode> nodes;

  /// Left edge of the drawn area.
  double get left => bbox[0];

  /// Top edge of the drawn area.
  double get top => bbox[1];

  /// Width of the drawn area.
  double get width => bbox[2] - bbox[0];

  /// Height of the drawn area.
  double get height => bbox[3] - bbox[1];

  static final Map<String, FScreen> _cache = {};

  /// Loads `assets/screens/<slug>.json` once.
  static Future<FScreen> load(String slug) async {
    final hit = _cache[slug];
    if (hit != null) return hit;
    final raw = await rootBundle.loadString('assets/screens/$slug.json');
    return _cache[slug] = FScreen(jsonDecode(raw) as Map<String, dynamic>);
  }
}
