import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/shake.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/app_text_field.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `add phone No`.
class PhonePage extends StatefulWidget {
  /// Creates the page.
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  final _phone = TextEditingController();
  final _shake = ShakeController();

  @override
  void dispose() {
    _phone.dispose();
    _shake.dispose();
    super.dispose();
  }

  void _continue() {
    final digits = _phone.text.replaceAll(RegExp(r'\D'), '');
    if (digits.length < 6) {
      _shake.shake();
      JetToast.show(context, t.auth.fillAll, error: true);
      return;
    }
    context.push(AppRoutes.verification, extra: '+966 ${_phone.text.trim()}');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PageHeader(
              title: t.auth.phoneTitle,
              trailing: TextButton(
                onPressed: () => context.go(AppRoutes.home),
                child: Text(t.common.skip.toUpperCase(), style: AppTextStyle.subtitle2Bold),
              ),
              subtitle: SizedBox(
                width: 200.w,
                child: Opacity(
                  opacity: 0.8,
                  child: Text.rich(
                    TextSpan(
                      style: AppTextStyle.subtitle1,
                      children: [
                        TextSpan(text: t.auth.phoneWelcomeStart),
                        TextSpan(text: t.auth.phoneWelcomeBrand, style: AppTextStyle.subtitle1Bold),
                        TextSpan(text: t.auth.phoneWelcomeEnd),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 49.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: Shake(
                controller: _shake,
                child: StaggerIn(
                  index: 4,
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: AppTextField(
                      label: t.auth.phoneLabel,
                      hint: t.auth.phoneHint,
                      controller: _phone,
                      keyboardType: TextInputType.phone,
                      prefix: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppSvg(AppAssets.jordanFlagIcon, width: 21.w, height: 17.h),
                          SizedBox(width: 10.w),
                          Text('+966', style: AppTextStyle.subtitle1Bold),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 129.h),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: StaggerIn(
                index: 5,
                child: PrimaryButton(label: t.auth.continueLabel, onPressed: _continue),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
