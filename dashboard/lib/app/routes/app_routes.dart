/// Route paths of the dashboard. Every exported page lives at `/<slug>`
/// (see `screen_links.g.dart`).
abstract final class AppRoutes {
  /// Home.
  static const String dashboard = '/dashboard';

  /// Links whose frames are missing from the Figma file.
  static const String soon = '/soon/:key';

  /// Path of page [slug].
  static String page(String slug) => '/$slug';
}
