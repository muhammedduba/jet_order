import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/blur_reveal_text.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/lists/menu_row.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Profile` (tab).
class ProfilePage extends StatefulWidget {
  /// Creates the page.
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _dark = false;

  @override
  Widget build(BuildContext context) {
    var i = 0;
    Widget item(Widget w) => StaggerIn(index: i++, child: w);
    Widget group(String title, List<MenuRow> rows) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        item(Padding(padding: EdgeInsetsDirectional.fromSTEB(20.w, 22.h, 20.w, 6.h), child: SectionTitle(title))),
        for (final r in rows) item(r),
      ],
    );
    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.w, 20.h, 20.w, 0),
            child: Row(
              children: [
                Expanded(child: BlurRevealText(t.profile.title, style: AppTextStyle.h1.copyWith(height: 1))),
                SpringPress(
                  onTap: () => setState(() => _dark = !_dark),
                  child: AnimatedRotation(
                    duration: AppConstants.slow,
                    curve: AppConstants.pop,
                    turns: _dark ? 0.5 : 0,
                    child: AnimatedSwitcher(
                      duration: AppConstants.normal,
                      child: AppSvg(_dark ? AppAssets.lightIcon : AppAssets.darkIcon, key: ValueKey(_dark)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 18.h),
          item(
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  AppSvg(AppAssets.logo, width: 50.r, height: 60.r),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ahmad Haki', style: AppTextStyle.h3.copyWith(height: 1.1)),
                        SizedBox(height: 4.h),
                        Text('ahmad.haki@jetorder.com', style: AppTextStyle.subtitle1),
                      ],
                    ),
                  ),
                  const AppSvg(AppAssets.editIcon),
                ],
              ),
            ),
          ),
          group(t.profile.statistics, [
            MenuRow(icon: AppAssets.order2Icon, label: t.profile.myOrders, onTap: () => context.push(AppRoutes.orders)),
            MenuRow(icon: AppAssets.walletIcon, label: t.profile.wallet, onTap: () => context.push(AppRoutes.wallet)),
          ]),
          group(t.profile.management, [
            MenuRow(icon: AppAssets.storesIcon, label: t.profile.stores, onTap: () => context.push(AppRoutes.stores)),
            MenuRow(icon: AppAssets.addressIcon, label: t.profile.addresses, onTap: () => context.push(AppRoutes.addresses)),
          ]),
          group(t.profile.application, [
            MenuRow(icon: AppAssets.settingsIcon, label: t.profile.settings, onTap: () => context.push(AppRoutes.settings)),
            MenuRow(icon: AppAssets.helpIcon, label: t.profile.help, onTap: () {}),
            MenuRow(icon: AppAssets.aboutIcon, label: t.profile.about, onTap: () {}),
            MenuRow(icon: AppAssets.logoutIcon, label: t.profile.logout, muted: true, divider: false, onTap: () => context.go(AppRoutes.login)),
          ]),
          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
