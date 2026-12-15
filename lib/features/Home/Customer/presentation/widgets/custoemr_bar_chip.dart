import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Customer/data/models/customers_model.dart';
import 'package:hcs/features/Home/Customer/presentation/controllers/customer_controller.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

/// A selectable customer row.
class CustomerBarChip extends ConsumerWidget {
  final Customers customer;
  final VoidCallback? onTap;
  final bool isEnabled;

  const CustomerBarChip({
    super.key,
    required this.customer,
    this.onTap,
    required this.isEnabled,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () =>
          ref.read(customerControllerProvider.notifier).toggleCustomer(customer),
      child: Container(
        width: 345.w,
        height: 48.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          color: isEnabled ? AppColors.white : AppColors.unSelectedGrey,
          border: Border.all(
            style: isEnabled ? BorderStyle.solid : BorderStyle.none,
            color: AppColors.primary,
          ),
        ),
        child: Text(
          customer.customerName,
          style: AppTextStyle.poppinsRegular16.copyWith(
            color: isEnabled ? AppColors.blackText : AppColors.unSelectedText,
          ),
        ),
      ),
    );
  }
}
