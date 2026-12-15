import 'dart:math' as math;

import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Auth/data/models/login_params.dart';
import 'package:hcs/features/Auth/presentation/controller/auth_controller.dart';
import 'package:hcs/features/Auth/presentation/utils/auth_strings.dart';
import 'package:hcs/features/Auth/presentation/widgets/login/login_screen_forgot_password_button.dart';
import 'package:hcs/features/Auth/presentation/widgets/login/login_screen_password_field.dart';
import 'package:hcs/features/Auth/presentation/widgets/login/login_screen_submit_button.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/manager/validator.dart';
import 'package:hcs/src/shared_widgets/notify_snackbar.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_sizes.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  static const double _gradientRotationDegrees = 138.65;
  static const double _halfTurnDegrees = 180;

  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref
        .read(authControllerProvider.notifier)
        .login(
          LoginParams(
            email: _emailController.text,
            pass: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authControllerProvider, (prev, next) {
      if (prev is AsyncLoading && next is AsyncData) {
        notifyUser(
          context: context,
          message: context.tr(AuthStrings.requestSentSuccessfully),
          success: true,
        );
      } else if (next is AsyncError) {
        notifyUser(
          context: context,
          message: next.error.toString(),
          success: false,
        );
      }
    });

    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Container(
        height: screenHeight,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: AppColors.splashGradientColors,
            stops: AppColors.splashGradientStops,
            transform: GradientRotation(
              _gradientRotationDegrees * math.pi / _halfTurnDegrees,
            ),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: screenHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: 40.h),
                      Center(
                        child: Assets.images.logo.image(
                          fit: BoxFit.contain,
                          width: 231.w,
                          height: 231.h,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: context.tr(AppStrings.username),
                        ),
                        validator: (name) =>
                            Validator.validateUserName(name, context),
                      ),
                      SizedBox(height: AppSizes.betweenTextFields.h),
                      LoginScreenPasswordField(controller: _passwordController),
                      SizedBox(height: 32.h),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: LoginScreenForgotPasswordButton(
                          emailController: _emailController,
                        ),
                      ),
                      const Spacer(),
                      LoginScreenSubmitButton(onSubmit: _submit),
                      const Spacer(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
