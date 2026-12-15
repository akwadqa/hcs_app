import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/report/domain/model/report_model.dart';
import 'package:hcs/src/extenssions/widget_extensions.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class ReportPageNodeData extends StatelessWidget {
  const ReportPageNodeData({super.key, required this.report});
  final ReportModel report;

  static const String _amountPrefix = ' + ';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        16.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(report.serviceOrderId, style: AppTextStyle.poppinsRegular14),
            8.verticalSpace,
            Text(
              report.serviceType,
              style: AppTextStyle.poppinsRegular12.copyWith(
                color: AppColors.greyText,
              ),
            ),
            4.verticalSpace,
            Text(
              report.methodOfPayment,
              style: AppTextStyle.poppinsRegular14.copyWith(
                color: AppColors.primary,
              ),
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text.rich(
              TextSpan(
                style: AppTextStyle.poppinsBold16,
                children: [
                  const TextSpan(text: _amountPrefix),
                  TextSpan(text: report.totalNetAmount.toString()),
                  TextSpan(text: context.tr(AppStrings.qr)),
                ],
              ),
            ),
            Text(
              report.postingDate,
              style: AppTextStyle.poppinsRegular12.copyWith(
                color: AppColors.dividerGrey,
              ),
            ),
          ],
        ),
      ],
    ).onlyPadding(bottom: 26.h);
  }
}
