import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/jet_sheet.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/lists/menu_row.dart';
import 'package:jet_order/app/config/layouts/selection/choice_row.dart';
import 'package:jet_order/app/config/layouts/sheets/sheet_frame.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/locale/locale_cubit.dart';
import 'package:jet_order/app/features/add_address/view/select_country_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Settinga`. Switching the language flips the whole app to RTL.
class SettingsPage extends StatefulWidget {
  /// Creates the page.
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String? _country;
  bool _notify = true;

  Future<void> _language(BuildContext context) async {
    final cubit = context.read<LocaleCubit>();
    final picked = await showJetSheet<AppLocale>(
      context,
      builder: (sheet) => SheetFrame(
        title: t.settings.language,
        children: [
          for (final (l, name) in [(AppLocale.en, t.settings.english), (AppLocale.ar, t.settings.arabic)])
            Padding(
              padding: EdgeInsetsDirectional.only(bottom: 14.h),
              child: ChoiceRow(
                selected: cubit.state == l,
                onTap: () => Navigator.of(sheet).pop(l),
                child: Text(name, style: AppTextStyle.subtitle1),
              ),
            ),
        ],
      ),
    );
    if (picked != null) await cubit.change(picked);
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleCubit>().state;
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: t.settings.title,
              titleStart: 35.w,
              subtitle: Text(t.settings.subtitle, style: AppTextStyle.subtitle1),
            ),
            SizedBox(height: 30.h),
            StaggerIn(
              index: 3,
              child: MenuRow(
                icon: AppAssets.languagesIcon,
                label: t.settings.language,
                value: locale == AppLocale.ar ? t.settings.arabic : t.settings.english,
                onTap: () => _language(context),
              ),
            ),
            StaggerIn(
              index: 4,
              child: MenuRow(
                icon: AppAssets.countryIcon,
                label: t.settings.country,
                value: _country ?? t.address.jordan,
                onTap: () async {
                  final c = await SelectCountrySheet.show(context, current: _country);
                  if (c != null) setState(() => _country = c);
                },
              ),
            ),
            StaggerIn(
              index: 5,
              child: MenuRow(
                icon: _notify ? AppAssets.notificationOnIcon : AppAssets.notificationOffIcon,
                label: t.settings.notification,
                divider: false,
                onTap: () => setState(() => _notify = !_notify),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
