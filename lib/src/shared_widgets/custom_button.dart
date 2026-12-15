import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_sizes.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Primary filled button. Pass `onPressed: null` to disable it.
class CustomButton extends ElevatedButton {
  CustomButton({
    super.key,
    required String title,
    required super.onPressed,
    double? textSize,
    WidgetStateProperty<Size?>? fixedSize,
    Color? buttonColor,
    Color? fontColor,
  }) : super(
         style: ElevatedButton.styleFrom(
           backgroundColor: buttonColor ?? AppColors.primary,
           fixedSize:
               fixedSize?.resolve({}) ??
               Size(AppSizes.authButtonWidth.w, AppSizes.authButtonHeight.h),
           shadowColor: AppColors.transparent,
         ),
         child: Text(
           title,
           style: AppTextStyle.instrumentSansBold16.copyWith(
             fontSize: textSize,
             color: fontColor ?? AppColors.white,
           ),
         ),
       );
}
