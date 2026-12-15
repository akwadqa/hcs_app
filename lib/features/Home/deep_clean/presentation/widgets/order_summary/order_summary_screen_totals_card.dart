import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// Number of services, subtotal and total of the Deep Clean order.
class OrderSummaryScreenTotalsCard extends StatelessWidget {
  const OrderSummaryScreenTotalsCard({
    super.key,
    required this.totalServices,
    required this.subtotal,
    required this.total,
  });

  static const double _tintAlpha = .1;
  static const double _dividerHeight = 20;

  final int totalServices;
  final double subtotal;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        children: [
          _OrderSummaryScreenTotalsRow(
            icon: Icons.description_outlined,
            labelKey: DeepCleanStrings.totalServices,
            trailing: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: _tintAlpha),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                '$totalServices',
                style: AppTextStyle.poppinsBold16.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          8.verticalSpace,
          _OrderSummaryScreenTotalsRow(
            icon: Icons.local_offer_outlined,
            labelKey: DeepCleanStrings.subtotal,
            trailing: Text(
              DeepCleanStrings.amountQar.tr(
                args: [subtotal.toStringAsFixed(0)],
              ),
              style: AppTextStyle.poppinsBold14,
            ),
          ),
          const Divider(height: _dividerHeight),
          _OrderSummaryScreenTotalsRow(
            icon: Icons.credit_card,
            labelKey: AppStrings.totalAmount,
            labelBold: true,
            trailing: Text(
              DeepCleanStrings.amountQar.tr(args: [total.toStringAsFixed(0)]),
              style: AppTextStyle.poppinsExtraBold16.copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummaryScreenTotalsRow extends StatelessWidget {
  const _OrderSummaryScreenTotalsRow({
    required this.icon,
    required this.labelKey,
    required this.trailing,
    this.labelBold = false,
  });

  static const double _tintAlpha = .1;

  final IconData icon;
  final String labelKey;
  final bool labelBold;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(6.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: _tintAlpha),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Icon(icon, size: 18.sp, color: AppColors.primary),
        ),
        10.horizontalSpace,
        Expanded(
          child: Text(
            labelKey.tr(),
            style: labelBold
                ? AppTextStyle.poppinsBold14.copyWith(color: AppColors.black)
                : AppTextStyle.poppinsMedium14.copyWith(
                    color: AppColors.deepCleanGrey700,
                  ),
          ),
        ),
        trailing,
      ],
    );
  }
}
