import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/src/extenssions/int_extenssion.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class ReportPageHeaderItem extends StatelessWidget {
  const ReportPageHeaderItem({
    super.key,
    required this.title,
    required this.value,
  });
  final String title, value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        4.verticalSpace,
        Text(title, style: AppTextStyle.poppinsMedium12),
        4.verticalSpace,
        Text(
          value,
          style: AppTextStyle.poppinsRegular18.copyWith(
            color: AppColors.unSelectedText,
          ),
        ),
      ],
    ).symmetricPadding(vertical: 8.h);
  }
}
