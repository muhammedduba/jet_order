import 'package:go_router/go_router.dart';
import 'package:jet_order_dashboard/app/config/animations/fade_through_page.dart';
import 'package:jet_order_dashboard/app/features/coming_soon/view/coming_soon_page.dart';
import 'package:jet_order_dashboard/app/features/shell/view/dash_shell.dart';
import 'package:jet_order_dashboard/app/routes/app_routes.dart';
import 'package:jet_order_dashboard/app/routes/screen_links.g.dart';
import 'package:jet_order_dashboard/app/routes/screen_registry.g.dart';

/// The dashboard router: one shell, every exported page inside it.
abstract final class AppPages {
  /// Router used by the app.
  static final GoRouter router = build();

  /// Builds a fresh router (tests use their own).
  static GoRouter build({String initial = AppRoutes.dashboard}) => GoRouter(
    initialLocation: initial,
    redirect: (context, state) => state.uri.path == '/' ? AppRoutes.dashboard : null,
    routes: [
      ShellRoute(
        builder: (context, state, child) => DashShell(location: state.uri.path, child: child),
        routes: [
          for (final slug in kPageSlugs)
            GoRoute(
              path: AppRoutes.page(slug),
              pageBuilder: (context, state) => FadeThroughPage(key: state.pageKey, child: kScreenBuilders[slug]!()),
            ),
          GoRoute(
            path: AppRoutes.soon,
            pageBuilder: (context, state) {
              final key = state.pathParameters['key'] ?? '';
              final title = key.split('_').map((w) => w.isEmpty ? w : '${w[0].toUpperCase()}${w.substring(1)}').join(' ');
              return FadeThroughPage(
                key: state.pageKey,
                child: ComingSoonPage(title: title),
              );
            },
          ),
        ],
      ),
    ],
  );
}
