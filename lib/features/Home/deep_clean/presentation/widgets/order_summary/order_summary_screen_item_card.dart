import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/deep_clean/domain/models/service_item_model.dart';
import 'package:hcs/features/Home/deep_clean/presentation/utils/deep_clean_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// A chosen service with its line total and a delete button.
class OrderSummaryScreenItemCard extends StatelessWidget {
  const OrderSummaryScreenItemCard({
    super.key,
    required this.item,
    required this.qty,
    required this.onDelete,
  });

  final ServiceItemModel item;
  final int qty;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final lineTotal = (item.rate ?? 0) * qty;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(item.itemName, style: AppTextStyle.poppinsBold15),
              ),
              Text(
                DeepCleanStrings.amountQar.tr(
                  args: [lineTotal.toStringAsFixed(0)],
                ),
                style: AppTextStyle.poppinsBold16.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          8.verticalSpace,
          Row(
            children: [
              Expanded(
                child: Text(
                  qty > 1 ? '${item.itemCode} · ×$qty' : item.itemCode,
                  style: AppTextStyle.poppinsRegular13.copyWith(
                    color: AppColors.grey600,
                  ),
                ),
              ),
              InkWell(
                onTap: onDelete,
                child: Padding(
                  padding: EdgeInsets.all(6.w),
                  child: Icon(
                    Icons.delete_outline,
                    color: AppColors.deepCleanRed400,
                    size: 22.sp,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
