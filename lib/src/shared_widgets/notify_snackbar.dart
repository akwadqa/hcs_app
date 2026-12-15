import 'package:flutter/material.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Floating green (success) or red (failure) snackbar.
void notifyUser({
  required BuildContext context,
  required String message,
  required bool success,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: AppTextStyle.poppinsRegular12.copyWith(color: AppColors.white),
      ),
      behavior: SnackBarBehavior.floating,
      backgroundColor: success ? AppColors.materialGreen : AppColors.materialRed,
    ),
  );
}
