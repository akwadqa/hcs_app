import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hcs/features/Auth/presentation/controller/auth_controller.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/shared_widgets/custom_button.dart';

/// Login button, disabled while an auth request is running.
class LoginScreenSubmitButton extends ConsumerWidget {
  const LoginScreenSubmitButton({super.key, required this.onSubmit});

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      authControllerProvider.select((state) => state is AsyncLoading),
    );

    return CustomButton(
      title: context.tr(AppStrings.login),
      onPressed: isLoading ? null : onSubmit,
    );
  }
}
