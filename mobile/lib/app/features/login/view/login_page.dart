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
import 'package:jet_order/app/features/login/controller/login_cubit.dart';
import 'package:jet_order/app/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

/// Figma `Login`.
class LoginPage extends StatefulWidget {
  /// Creates the page.
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _shake = ShakeController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _shake.dispose();
    super.dispose();
  }

  Future<void> _submit(BuildContext context) async {
    final ok = await context.read<LoginCubit>().submit(email: _email.text, password: _password.text);
    if (!context.mounted) return;
    if (ok) {
      context.go(AppRoutes.home);
    } else {
      _shake.shake();
      JetToast.show(context, t.auth.fillAll, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Builder(
        builder: (context) => Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageHeader(
                    title: t.auth.loginTitle,
                    trailing: TextButton(
                      onPressed: () => context.go(AppRoutes.home),
                      child: Text(t.common.skip.toUpperCase(), style: AppTextStyle.subtitle2Bold),
                    ),
                    subtitle: SizedBox(
                      width: 200.w,
                      child: Opacity(opacity: 0.8, child: Text(t.auth.loginWelcome, style: AppTextStyle.subtitle1)),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: Shake(
                      controller: _shake,
                      child: Column(
                        children: [
                          SizedBox(height: 50.h),
                          StaggerIn(
                            index: 4,
                            child: AppTextField(
                              label: t.auth.emailOrPhone,
                              hint: t.auth.emailHint,
                              controller: _email,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                            ),
                          ),
                          SizedBox(height: 25.h),
                          StaggerIn(
                            index: 5,
                            child: AppTextField(label: t.auth.password, hint: t.auth.passwordHint, controller: _password, obscure: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 159.h),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20.w),
                    child: StaggerIn(
                      index: 6,
                      child: BlocBuilder<LoginCubit, ButtonPhase>(
                        builder: (context, phase) => PrimaryButton(label: t.auth.loginTitle, phase: phase, onPressed: () => _submit(context)),
                      ),
                    ),
                  ),
                  SizedBox(height: 45.h),
                  StaggerIn(
                    index: 7,
                    child: Column(
                      children: [
                        Center(
                          child: Text(t.auth.forgotPassword, style: AppTextStyle.subtitle1.copyWith(decoration: TextDecoration.underline)),
                        ),
                        SizedBox(height: 15.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Opacity(opacity: 0.8, child: Text(t.auth.noAccount, style: AppTextStyle.subtitle1)),
                            SizedBox(width: 5.w),
                            GestureDetector(
                              onTap: () => context.push(AppRoutes.signUp),
                              child: Text(t.auth.signUp.toUpperCase(), style: AppTextStyle.subtitle2Bold),
                            ),
                          ],
                        ),
                      ],
                    ),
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
