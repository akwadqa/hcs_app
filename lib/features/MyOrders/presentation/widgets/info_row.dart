import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Title / value row of the order details screen. Hidden when [value] is null.
class InfoRow extends StatelessWidget {
  final String? title;
  final String? value;
  final Widget? widget;

  const InfoRow(this.title, {super.key, this.value, this.widget});

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final value = this.value;
    if (value == null) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null)
            Expanded(
              child: Text(
                title,
                softWrap: true,
                style: AppTextStyle.poppinsSemiBold16.copyWith(
                  color: AppColors.blueText,
                ),
              ),
            ),
          SizedBox(width: 16.w),
          Expanded(
            child:
                widget ??
                Text(
                  value,
                  softWrap: true,
                  style: AppTextStyle.poppinsMedium16,
                ),
          ),
        ],
      ),
    );
  }
}
