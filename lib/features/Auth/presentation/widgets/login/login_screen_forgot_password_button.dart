import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Auth/presentation/controller/auth_controller.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Sends a forgot-password request for the typed email.
class LoginScreenForgotPasswordButton extends ConsumerWidget {
  const LoginScreenForgotPasswordButton({
    super.key,
    required this.emailController,
  });

  final TextEditingController emailController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      authControllerProvider.select((state) => state is AsyncLoading),
    );

    return TextButton(
      onPressed: isLoading
          ? null
          : () {
              final email = emailController.text;
              if (email.isEmpty) return;
              ref.read(authControllerProvider.notifier).forgotPassword(email);
            },
      child: Text(
        context.tr(AppStrings.forgotPassword),
        style: AppTextStyle.poppinsRegular16.copyWith(
          color: AppColors.blueText,
        ),
      ),
    );
  }
}
