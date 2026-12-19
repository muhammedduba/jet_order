import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/constants/app_assets.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/buttons/square_icon_button.dart';
import 'package:jet_order/app/config/layouts/inputs/search_field.dart';
import 'package:jet_order/app/config/layouts/media/app_svg.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/core/bloc/address/address_book_cubit.dart';
import 'package:jet_order/app/core/data/models/address.dart';
import 'package:jet_order/app/features/add_address/view/add_address_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Map` (three pin states). Drag the map: the pin lifts off with a
/// shrinking shadow, and when you let go it drops, squashes and sends out
/// a ripple.
class MapPage extends StatefulWidget {
  /// Creates the page.
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> with TickerProviderStateMixin {
  final TransformationController _tc = TransformationController();
  late final AnimationController _lift = AnimationController(vsync: this, duration: AppConstants.normal);
  late final AnimationController _ripple = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final AnimationController _recenter = AnimationController(vsync: this, duration: AppConstants.slow);
  Matrix4? _from;
  ButtonPhase _phase = ButtonPhase.idle;

  @override
  void initState() {
    super.initState();
    _tc.value = Matrix4.translationValues(-180, -220, 0);
    _recenter.addListener(() {
      if (_from == null) return;
      final target = Matrix4.translationValues(-180, -220, 0);
      _tc.value = Matrix4Tween(begin: _from, end: target).transform(AppConstants.glide.transform(_recenter.value));
    });
  }

  @override
  void dispose() {
    _tc.dispose();
    _lift.dispose();
    _ripple.dispose();
    _recenter.dispose();
    super.dispose();
  }

  void _drop() {
    _lift.animateBack(0, duration: AppConstants.slow, curve: Curves.bounceOut);
    _ripple.forward(from: 0);
    HapticFeedback.lightImpact();
  }

  Future<void> _confirm() async {
    setState(() => _phase = ButtonPhase.loading);
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    setState(() => _phase = ButtonPhase.done);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    context.pop();
    final address = await AddAddressSheet.show(
      context,
      initial: const Address(id: '', label: '', line: 'Jl. Raya Yeh Gangga'),
    );
    if (address != null && mounted) context.read<AddressBookCubit>().select(address.id);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              transformationController: _tc,
              constrained: false,
              minScale: 0.8,
              maxScale: 2.5,
              onInteractionStart: (_) {
                _lift.animateTo(1, curve: AppConstants.pop);
                HapticFeedback.selectionClick();
              },
              onInteractionEnd: (_) => _drop(),
              child: Image.asset(AppAssets.mapImage, width: 900, height: 1285, fit: BoxFit.cover),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: Listenable.merge([_lift, _ripple]),
              builder: (context, _) {
                final l = _lift.value;
                final r = _ripple.value;
                return SizedBox(
                  width: 160.r,
                  height: 160.r,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (r > 0 && r < 1)
                        Positioned(
                          top: 80.r - 10,
                          child: Container(
                            width: 120.r * r,
                            height: 40.r * r,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.all(Radius.elliptical(60.r * r, 20.r * r)),
                              border: Border.all(
                                color: colors.warning.withValues(alpha: 1 - r),
                                width: 3 * (1 - r) + 0.5,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        top: 80.r - 4,
                        child: Container(
                          width: 18.r * (1 - 0.4 * l),
                          height: 6.r * (1 - 0.4 * l),
                          decoration: BoxDecoration(
                            color: colors.shadow.withValues(alpha: 0.25 - 0.12 * l),
                            borderRadius: const BorderRadius.all(Radius.elliptical(20, 6)),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 80.r - 44.r - 22 * l,
                        child: AppSvg(AppAssets.locationMarkerVector, width: 34.r, height: 44.r),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  SizedBox(height: 26.h),
                  Row(
                    children: [
                      const JetBackButton(),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          context.pop();
                          AddAddressSheet.show(context);
                        },
                        child: Text(t.address.setManual.toUpperCase(), style: AppTextStyle.subtitle2Bold.copyWith(color: colors.tertiary)),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),
                  SearchField(hint: t.common.searchHint),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(label: t.address.setLocation, phase: _phase, onPressed: _confirm),
                      ),
                      SizedBox(width: 12.w),
                      SpringPress(
                        onTap: () {
                          _from = _tc.value.clone();
                          _recenter.forward(from: 0).then((_) => _drop());
                        },
                        child: Container(
                          width: 52.r,
                          height: 52.r,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(AppDimensions.radiusButton),
                            boxShadow: [BoxShadow(color: colors.primary.withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 4))],
                          ),
                          child: AppSvg(AppAssets.currentLocationIcon, color: colors.onPrimary),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
