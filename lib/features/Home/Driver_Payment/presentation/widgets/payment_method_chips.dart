import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hcs/features/Home/Driver_Payment/presentation/controllers/drivers_payment_controllers.dart';
import 'package:hcs/gen/assets.gen.dart';
import 'package:hcs/src/enums/service_type.dart';
import 'package:hcs/src/manager/app_strings.dart';
import 'package:hcs/src/theme/app_colors.dart';
import 'package:hcs/src/theme/app_text_style.dart';

class PaymentMethodChips extends ConsumerWidget {
  const PaymentMethodChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedPaymentMethod = ref.watch(
      driversPaymentControllerProvider.select(
        (state) => state.selectedPaymentMethod,
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.paymentMethod.tr(),
          style: AppTextStyle.poppinsMedium16,
        ),
        16.verticalSpace,
        Wrap(
          spacing: 19.w,
          runSpacing: 16.h,
          children: [
            for (final method in PaymentMethod.values)
              _PaymentMethodChip(
                method: method,
                isSelected: method == selectedPaymentMethod,
                onTap: () => ref
                    .read(driversPaymentControllerProvider.notifier)
                    .selectPaymentMethod(method),
              ),
          ],
        ),
      ],
    );
  }
}

class _PaymentMethodChip extends StatelessWidget {
  const _PaymentMethodChip({
    required this.method,
    required this.isSelected,
    required this.onTap,
  });

  static const double _selectedBorderWidth = 0.5;

  final PaymentMethod method;
  final bool isSelected;
  final VoidCallback onTap;

  SvgGenImage get _image => switch (method) {
    PaymentMethod.skipCash => Assets.images.creditCard,
    PaymentMethod.cash => Assets.images.cash,
  };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        alignment: Alignment.center,
        width: 155.w,
        height: 115.h,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.white : AppColors.unSelectedGrey,
          border: isSelected
              ? Border.all(
                  color: AppColors.blueText,
                  width: _selectedBorderWidth,
                )
              : null,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          children: [
            _image.svg(),
            12.verticalSpace,
            Text(
              method.labelKey.tr(),
              style: AppTextStyle.poppinsRegular16.copyWith(
                color: isSelected
                    ? AppColors.blackText
                    : AppColors.unSelectedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
