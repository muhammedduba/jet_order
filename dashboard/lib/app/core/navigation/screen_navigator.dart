import 'package:go_router/go_router.dart';
import 'package:jet_order_dashboard/app/config/animations/figma_modal_route.dart';
import 'package:jet_order_dashboard/app/config/animations/jet_toast.dart';
import 'package:jet_order_dashboard/app/config/figma/figma_scope.dart';
import 'package:jet_order_dashboard/app/routes/screen_links.g.dart';
import 'package:jet_order_dashboard/app/routes/screen_registry.g.dart';
import 'package:material_ui/material_ui.dart';

/// Decides what a tap on a drawn screen does: switch tab, open a modal,
/// go to another page, close, or confirm with a toast. The links come from
/// `screen_links.g.dart`, made from the button texts and screen titles of
/// the Figma file.
abstract final class ScreenNavigator {
  static const _close = {'cancel', 'back', 'close'};
  static const _confirm = {'save', 'ok', 'confirm', 'next', 'continue', 'done', 'delete', 'reset'};

  /// Handles [a] on screen [slug].
  static void handle(BuildContext context, String slug, {required bool modal, required FAction a}) {
    final label = a.label.trim().toLowerCase();
    switch (a.type) {
      case 'tab':
        final t = kTabTargets['$slug|${a.label}'];
        if (t != null && t != slug) context.go('/$t');
      case 'icon':
        switch (label) {
          case 'close':
            if (modal) Navigator.of(context).maybePop();
          case 'more' || 'eye':
            open(context, kMoreTargets[slug], from: a.from, closeFirst: modal);
          case 'edit':
            open(context, kEditTargets[slug], from: a.from, closeFirst: modal);
          case 'delete':
            JetToast.show(context, 'Deleted');
          case 'reset':
            JetToast.show(context, 'Filters cleared');
          case 'arrow_back':
            _back(context, modal);
        }
      default:
        final target = kButtonTargets[label];
        if (target != null) return open(context, target, from: a.from, closeFirst: modal);
        if (_close.contains(label)) return _back(context, modal);
        if (_confirm.contains(label)) {
          if (modal) Navigator.of(context).maybePop();
          JetToast.show(context, label == 'delete' ? 'Deleted' : 'Saved');
        }
    }
  }

  /// Opens [slug] as a modal or goes to it as a page.
  static void open(BuildContext context, String? slug, {Rect? from, bool closeFirst = false}) {
    if (slug == null) return;
    final build = kScreenBuilders[slug];
    if (build == null) return;
    if (kModalSlugs.contains(slug)) {
      Navigator.of(context, rootNavigator: true).push(FigmaModalRoute<void>(from: from, child: build()));
      return;
    }
    final router = GoRouter.of(context);
    if (closeFirst) Navigator.of(context).maybePop();
    router.go('/$slug');
  }

  static void _back(BuildContext context, bool modal) {
    if (modal) {
      Navigator.of(context).maybePop();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/dashboard');
    }
  }
}
