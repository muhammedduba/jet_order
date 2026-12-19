import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jet_order/app/config/animations/blur_reveal_text.dart';
import 'package:jet_order/app/config/animations/heart_burst.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/cart_button.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/features/add_address/view/choice_address_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Home's `headbar`: greeting, current place and the two icon buttons.
class HomeHeader extends StatefulWidget {
  /// Creates the header.
  const HomeHeader({super.key});

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  bool _notify = true;
  String _place = 'Al Mafraq, Jordan';

  Future<void> _pickPlace() async {
    final picked = await ChoiceAddressSheet.show(context);
    if (picked != null && mounted) setState(() => _place = picked.label);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(20.w, 20.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              BlurRevealText(t.home.hi(name: 'Ahmad'), style: AppTextStyle.h1.copyWith(height: 1)),
              SizedBox(width: 5.w),
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 4.h),
                child: StaggerIn(
                  index: 3,
                  offset: const Offset(-10, 0),
                  child: Text(t.home.getWhatYouWant, style: AppTextStyle.subtitle2),
                ),
              ),
              const Spacer(),
              HeartBurst(
                liked: _notify,
                child: SquareIconButton(
                  icon: _notify ? AppAssets.notificationOnIcon : AppAssets.notificationOffIcon,
                  onTap: () => setState(() => _notify = !_notify),
                ),
              ),
              SizedBox(width: 10.w),
              const CartButton(),
            ],
          ),
          SizedBox(height: 7.h),
          StaggerIn(
            index: 4,
            child: GestureDetector(
              onTap: _pickPlace,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppSvg(AppAssets.locationIcon),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 380),
                    transitionBuilder: (c, a) => FadeTransition(
                      opacity: a,
                      child: SizeTransition(sizeFactor: a, axis: Axis.horizontal, child: c),
                    ),
                    child: Text(
                      _place,
                      key: ValueKey(_place),
                      style: AppTextStyle.subtitle1Bold.copyWith(color: colors.tertiary),
                    ),
                  ),
                  const AppSvg(AppAssets.arrowIcon),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
