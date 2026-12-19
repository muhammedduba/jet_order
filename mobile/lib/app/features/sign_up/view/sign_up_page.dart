import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:jet_order/app/config/animations/shake.dart';
import 'package:jet_order/app/config/animations/stagger_in.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/layouts/headers/page_header.dart';
import 'package:jet_order/app/config/layouts/inputs/app_text_field.dart';
import 'package:jet_order/app/config/layouts/states/jet_toast.dart';
import 'package:jet_order/app/config/themes/app_text_style.dart';
import 'package:jet_order/app/features/sign_up/controller/sign_up_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Login` (910): the Sign up form.
class SignUpPage extends StatefulWidget {
  /// Creates the page.
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _c = List.generate(5, (_) => TextEditingController());
  final _shake = ShakeController();

  @override
  void dispose() {
    for (final c in _c) {
      c.dispose();
    }
    _shake.dispose();
    super.dispose();
  }

  Future<void> _submit(BuildContext context) async {
    final error = await context.read<SignUpCubit>().submit([_c[0].text, _c[1].text, _c[2].text], _c[3].text, _c[4].text);
    if (!context.mounted) return;
    if (error == null) {
      context.push(AppRoutes.phone);
    } else {
      _shake.shake();
      JetToast.show(context, error, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fields = [
      (t.auth.firstName, t.auth.firstNameHint, false, TextInputType.name),
      (t.auth.lastName, t.auth.lastNameHint, false, TextInputType.name),
      (t.auth.emailRequired, t.auth.emailHint, false, TextInputType.emailAddress),
      (t.auth.passwordRequired, t.auth.passwordHint, true, TextInputType.visiblePassword),
      (t.auth.confirmPassword, t.auth.confirmPasswordHint, true, TextInputType.visiblePassword),
    ];
    return BlocProvider(
      create: (_) => SignUpCubit(),
      child: Builder(
        builder: (context) => Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageHeader(
                    title: t.auth.signUpTitle,
                    subtitle: SizedBox(
                      width: 230.w,
                      child: Opacity(
                        opacity: 0.8,
                        child: Text.rich(
                          TextSpan(
                            style: AppTextStyle.subtitle1,
                            children: [
                              TextSpan(text: t.auth.signUpWelcomeStart),
                              TextSpan(text: t.auth.signUpWelcomeBrand, style: AppTextStyle.subtitle1Bold),
                              TextSpan(text: t.auth.signUpWelcomeEnd),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 25.h),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: Shake(
                      controller: _shake,
                      child: Column(
                        children: [
                          for (final (i, f) in fields.indexed)
                            Padding(
                              padding: EdgeInsetsDirectional.only(bottom: 15.h),
                              child: StaggerIn(
                                index: i + 3,
                                child: AppTextField(
                                  label: f.$1,
                                  hint: f.$2,
                                  obscure: f.$3,
                                  keyboardType: f.$4,
                                  controller: _c[i],
                                  textInputAction: TextInputAction.next,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 35.h),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: StaggerIn(
                      index: 9,
                      child: BlocBuilder<SignUpCubit, ButtonPhase>(
                        builder: (context, phase) => PrimaryButton(label: t.auth.signUp, phase: phase, onPressed: () => _submit(context)),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Opacity(opacity: 0.8, child: Text(t.auth.haveAccount, style: AppTextStyle.subtitle1)),
                      SizedBox(width: 5.w),
                      GestureDetector(
                        onTap: () => context.canPop() ? context.pop() : context.go(AppRoutes.login),
                        child: Text(t.auth.signUp.toUpperCase(), style: AppTextStyle.subtitle2Bold),
                      ),
                    ],
                  ),
                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
