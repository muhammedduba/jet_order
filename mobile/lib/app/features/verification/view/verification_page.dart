import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/rolling_number.dart';
import 'package:jet_order/app/config/animations/shake.dart';
import 'package:jet_order/app/config/animations/spring_press.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/constants/app_dimensions.dart';
import 'package:jet_order/app/config/enums/state_status.dart';
import 'package:jet_order/app/config/extensions/theme_context_extension.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/features/verification/controller/verification_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Verefication`: four code boxes and an in-page keypad. Digits drop
/// into the boxes with a pop; a wrong code shakes them; a right one turns
/// them green one after another.
class VerificationPage extends StatefulWidget {
  /// Creates the page.
  const VerificationPage({super.key, this.phone = '+966 987 654 321'});

  /// Phone number to show.
  final String phone;

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final _shake = ShakeController();

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  String _clock(int s) => '${(s ~/ 60).toString().padLeft(2, '0')}:${(s % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return BlocProvider(
      create: (_) => VerificationCubit(),
      child: BlocConsumer<VerificationCubit, VerificationState>(
        listenWhen: (a, b) => a.status != b.status,
        listener: (context, s) async {
          if (s.status == StateStatus.failure) {
            _shake.shake();
            JetToast.show(context, t.auth.wrongCode, error: true);
          } else if (s.status == StateStatus.success) {
            HapticFeedback.heavyImpact();
            await Future<void>.delayed(const Duration(milliseconds: 650));
            if (context.mounted) context.go(AppRoutes.home);
          }
        },
        builder: (context, s) {
          final cubit = context.read<VerificationCubit>();
          return Scaffold(
            body: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageHeader(
                    title: t.auth.verifyTitle,
                    subtitle: SizedBox(
                      width: 260.w,
                      child: Opacity(opacity: 0.8, child: Text(t.auth.verifyBody, style: AppTextStyle.subtitle1)),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Center(
                    child: StaggerIn(
                      index: 4,
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: '${t.auth.yourPhoneIs}\n',
                              style: AppTextStyle.subtitle1.copyWith(color: colors.onSurface.withValues(alpha: 0.8)),
                            ),
                            TextSpan(text: widget.phone, style: AppTextStyle.subtitle1Bold),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 25.h),
                  Center(
                    child: Shake(
                      controller: _shake,
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            for (var i = 0; i < AppConstants.otpLength; i++) ...[
                              if (i > 0) SizedBox(width: 18.w),
                              _OtpBox(
                                digit: i < s.code.length ? s.code[i] : null,
                                active: i == s.code.length && s.status != StateStatus.loading,
                                success: s.status == StateStatus.success,
                                index: i,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 46.h),
                  Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(t.auth.resendIn, style: AppTextStyle.subtitle1.copyWith(color: colors.onSurface.withValues(alpha: 0.8))),
                        RollingText(_clock(s.secondsLeft), style: AppTextStyle.subtitle1),
                        SizedBox(width: 5.w),
                        GestureDetector(
                          onTap: s.secondsLeft == 0 ? cubit.resend : null,
                          child: AnimatedOpacity(
                            duration: AppConstants.normal,
                            opacity: s.secondsLeft == 0 ? 1 : 0.85,
                            child: Text(t.auth.resend, style: AppTextStyle.subtitle1.copyWith(decoration: TextDecoration.underline)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Center(
                    child: GestureDetector(
                      onTap: () => context.pop(),
                      child: Text(t.auth.wrongNumber, style: AppTextStyle.subtitle1.copyWith(decoration: TextDecoration.underline)),
                    ),
                  ),
                  const Spacer(),
                  Center(
                    child: _Keypad(onDigit: cubit.press, onBack: cubit.backspace),
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  const _OtpBox({required this.digit, required this.active, required this.success, required this.index});

  final String? digit;
  final bool active;
  final bool success;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return AnimatedContainer(
      duration: AppConstants.normal + Duration(milliseconds: success ? index * 90 : 0),
      curve: AppConstants.glide,
      width: 56.r,
      height: 56.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: success ? colors.success : (digit != null ? colors.surface : colors.surfaceVariant),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
        border: Border.all(color: active ? colors.primary : (digit != null ? colors.onSurface : colors.surfaceVariant), width: 2),
        boxShadow: active ? [BoxShadow(color: colors.primary.withValues(alpha: 0.2), blurRadius: 12)] : null,
      ),
      child: AnimatedSwitcher(
        duration: AppConstants.slow,
        transitionBuilder: (c, a) => ScaleTransition(
          scale: CurvedAnimation(parent: a, curve: AppConstants.pop),
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, -0.8), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: AppConstants.glide)),
            child: c,
          ),
        ),
        child: Text(
          digit ?? '',
          key: ValueKey(digit),
          style: AppTextStyle.h2.copyWith(height: 1, color: success ? colors.onPrimary : colors.onSurface),
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({required this.onDigit, required this.onBack});

  final ValueChanged<int> onDigit;
  final VoidCallback onBack;

  Widget _key(BuildContext context, Widget child, VoidCallback onTap) {
    final colors = context.appColors;
    return SpringPress(
      onTap: onTap,
      scale: 0.86,
      child: Container(
        width: 56.r,
        height: 56.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: colors.surfaceVariant, borderRadius: BorderRadius.circular(AppDimensions.radiusLg)),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyle.h2.copyWith(height: 1);
    Widget digit(int d) => _key(context, Text('$d', style: style), () => onDigit(d));
    Widget row(List<Widget> keys) => Padding(
      padding: EdgeInsetsDirectional.only(bottom: 20.h),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (i, k) in keys.indexed) ...[if (i > 0) SizedBox(width: 38.w), k],
        ],
      ),
    );
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          row([digit(1), digit(2), digit(3)]),
          row([digit(4), digit(5), digit(6)]),
          row([digit(7), digit(8), digit(9)]),
          row([SizedBox(width: 56.r), digit(0), _key(context, Icon(Icons.backspace_outlined, size: 22.r, color: context.appColors.onSurface), onBack)]),
        ],
      ),
    );
  }
}
